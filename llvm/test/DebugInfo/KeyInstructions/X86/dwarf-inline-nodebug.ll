; RUN: llc -mtriple=x86_64-unknown-linux-gnu -filetype=asm -o - %s | FileCheck %s

; Check that Key Instructions are still computed when a non-Key-Instructions
; function inlines a Key-Instructions subprogram from a NoDebug compile unit
; (whose abstract scope is omitted by LexicalScopes).

; CHECK: .loc {{[0-9]+}} 11 5{{[[:space:]]+}}#
; CHECK: .loc {{[0-9]+}} 11 7 is_stmt 0

@g = global i32 0

define void @f(i32 %a) !dbg !10 {
entry:
  store volatile i32 1, ptr @g, align 4, !dbg !13
  %x = add i32 %a, 1, !dbg !20
  %y = mul i32 %x, 3, !dbg !21
  store volatile i32 %y, ptr @g, align 4, !dbg !22
  store volatile i32 2, ptr @g, align 4, !dbg !13
  ret void, !dbg !13
}

!llvm.dbg.cu = !{!0, !2}
!llvm.module.flags = !{!5, !6}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang", isOptimized: true, emissionKind: FullDebug)
!1 = !DIFile(filename: "a.c", directory: "/")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang", isOptimized: true, emissionKind: NoDebug)
!3 = !DIFile(filename: "b.c", directory: "/")
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{i32 7, !"Dwarf Version", i32 5}
!9 = !DISubroutineType(types: !{})
!10 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 1, type: !9, scopeLine: 1, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: false)
!13 = !DILocation(line: 2, column: 1, scope: !10)
!14 = distinct !DISubprogram(name: "g", scope: !3, file: !3, line: 10, type: !9, scopeLine: 10, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!15 = distinct !DILocation(line: 3, column: 1, scope: !10)
!20 = !DILocation(line: 11, column: 3, scope: !14, inlinedAt: !15, atomGroup: 1, atomRank: 2)
!21 = !DILocation(line: 11, column: 5, scope: !14, inlinedAt: !15, atomGroup: 1, atomRank: 2)
!22 = !DILocation(line: 11, column: 7, scope: !14, inlinedAt: !15, atomGroup: 1, atomRank: 1)
