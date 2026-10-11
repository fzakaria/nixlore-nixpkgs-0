From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{18,19,20,21,22}.llvm: fix broken tests
Date: Sun, 11 Oct 2026 11:08:55 +0000
Message-ID: <572768.patch.87342e3b202a@nixpkgs.nixlore.dev>
In-Reply-To: <572768@nixpkgs.nixlore.dev>
References: <572768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572768/commits/87342e3b202ae843531fe4e60e82ffa59f33274f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/567431 omitted the updated tests
from https://github.com/llvm/llvm-project/pull/203680 in the patch
backport, but patches to the tests were required. Now they are included.

https://github.com/llvm/llvm-project/pull/205044 is also cherry-picked
into this patch to avoid test failures on big-endian architectures.
---
 ...n-__linkedit-entries-to-pointer-size.patch | 655 ++++++++++++++++++
 ...n-__linkedit-entries-to-pointer-size.patch | 655 ++++++++++++++++++
 2 files changed, 1310 insertions(+)

diff --git a/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch b/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch
index 379a7b1f2541..44455c79ad89 100644
--- a/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch
+++ b/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch
@@ -289,3 +289,658 @@ index f416796496..a4924cd1ed 100644
           "Incorrect export trie size");
    memcpy(Out, O.Exports.Trie.data(), O.Exports.Trie.size());
  }
+diff --git a/lib/ObjectYAML/MachOEmitter.cpp b/lib/ObjectYAML/MachOEmitter.cpp
+index c08b389dae..f24f904ffc 100644
+--- a/lib/ObjectYAML/MachOEmitter.cpp
++++ b/lib/ObjectYAML/MachOEmitter.cpp
+@@ -597,9 +597,12 @@
+ }
+ 
+ void MachOWriter::writeDynamicSymbolTable(raw_ostream &OS) {
+-  for (auto Data : Obj.LinkEdit.IndirectSymbols)
+-    OS.write(reinterpret_cast<const char *>(&Data),
+-             sizeof(yaml::Hex32::BaseType));
++  for (auto Data : Obj.LinkEdit.IndirectSymbols) {
++    uint32_t Value = Data;
++    if (Obj.IsLittleEndian != sys::IsLittleEndianHost)
++      MachO::swapStruct(Value);
++    OS.write(reinterpret_cast<const char *>(&Value), sizeof(uint32_t));
++  }
+ }
+ 
+ void MachOWriter::writeFunctionStarts(raw_ostream &OS) {
+diff --git a/test/ObjectYAML/MachO/endianness.yaml b/test/ObjectYAML/MachO/endianness.yaml
+new file mode 100644
+index 0000000000..a0880e4642
+--- /dev/null
++++ b/test/ObjectYAML/MachO/endianness.yaml
+@@ -0,0 +1,207 @@
++# RUN: yaml2obj -DENDIAN=false %s | obj2yaml | FileCheck %s
++# RUN: yaml2obj -DENDIAN=true %s | obj2yaml | FileCheck %s
++
++## Check that yaml2obj writes all endian-sensitive Mach-O fields in object
++## endianness rather than host endianness.
++
++# CHECK: FileHeader:
++# CHECK:   magic:           0xFEEDFACF
++# CHECK:   cputype:         0x1000012
++# CHECK:   cpusubtype:      0x34
++# CHECK:   filetype:        0x1
++# CHECK:   ncmds:           5
++# CHECK:   sizeofcmds:      304
++# CHECK:   flags:           0x1020304
++
++# CHECK: LoadCommands:
++# CHECK:   - cmd:             LC_SEGMENT_64
++# CHECK:     cmdsize:         152
++# CHECK:     segname:         __TEXT
++# CHECK:     vmaddr:          2387509390608836384
++# CHECK:     vmsize:          256
++# CHECK:     fileoff:         336
++# CHECK:     filesize:        4
++# CHECK:     maxprot:         16909060
++# CHECK:     initprot:        84281096
++# CHECK:     nsects:          1
++# CHECK:     flags:           151653132
++# CHECK:     Sections:
++# CHECK:       - sectname:        __text
++# CHECK:         segname:         __TEXT
++# CHECK:         addr:            0x2122232425262728
++# CHECK:         size:            4
++# CHECK:         offset:          0x150
++# CHECK:         align:           2
++# CHECK:         reloff:          0x154
++# CHECK:         nreloc:          1
++# CHECK:         flags:           0x80000400
++# CHECK:         reserved1:       0x1020304
++# CHECK:         reserved2:       0x5060708
++# CHECK:         reserved3:       0x90A0B0C
++# CHECK:         content:         DEADBEEF
++# CHECK:         relocations:
++# CHECK:           - address:         0x1020304
++# CHECK:             symbolnum:       1
++# CHECK:             pcrel:           false
++# CHECK:             length:          3
++# CHECK:             extern:          true
++# CHECK:             type:            2
++# CHECK:             scattered:       false
++# CHECK:             value:           0
++# CHECK:   - cmd:             LC_SYMTAB
++# CHECK:     cmdsize:         24
++# CHECK:     symoff:          356
++# CHECK:     nsyms:           2
++# CHECK:     stroff:          396
++# CHECK:     strsize:         8
++# CHECK:   - cmd:             LC_DYSYMTAB
++# CHECK:     cmdsize:         80
++# CHECK:     ilocalsym:       0
++# CHECK:     nlocalsym:       1
++# CHECK:     iextdefsym:      1
++# CHECK:     nextdefsym:      0
++# CHECK:     iundefsym:       1
++# CHECK:     nundefsym:       1
++# CHECK:     indirectsymoff:  388
++# CHECK:     nindirectsyms:   2
++# CHECK:   - cmd:             LC_DATA_IN_CODE
++# CHECK:     cmdsize:         16
++# CHECK:     dataoff:         348
++# CHECK:     datasize:        8
++# CHECK:   - cmd:             LC_BUILD_VERSION
++# CHECK:     cmdsize:         32
++# CHECK:     platform:        16909060
++# CHECK:     minos:           84281096
++# CHECK:     sdk:             151653132
++# CHECK:     ntools:          1
++# CHECK:     Tools:
++# CHECK:       - tool:            219025168
++# CHECK:         version:         286397204
++
++# CHECK: LinkEditData:
++# CHECK:   NameList:
++# CHECK:     - n_strx:          1
++# CHECK:       n_type:          0x1
++# CHECK:       n_sect:          1
++# CHECK:       n_desc:          4660
++# CHECK:       n_value:         72623859790382856
++# CHECK:     - n_strx:          4
++# CHECK:       n_type:          0x1
++# CHECK:       n_sect:          0
++# CHECK:       n_desc:          22136
++# CHECK:       n_value:         1230066625199609624
++# CHECK:   StringTable:
++# CHECK:     - ''
++# CHECK:     - _a
++# CHECK:     - _b
++# CHECK:     - ''
++# CHECK:   IndirectSymbols: [ 0x1, 0x40000000 ]
++# CHECK:   DataInCode:
++# CHECK:     - Offset:          0x1020304
++# CHECK:       Length:          1286
++# CHECK:       Kind:            0x708
++
++--- !mach-o
++IsLittleEndian: [[ENDIAN]]
++FileHeader:
++  magic:           0xFEEDFACF
++  cputype:         0x01000012
++  cpusubtype:      0x00000034
++  filetype:        0x00000001
++  ncmds:           5
++  sizeofcmds:      304
++  flags:           0x01020304
++  reserved:        0x05060708
++LoadCommands:
++  - cmd:             LC_SEGMENT_64
++    cmdsize:         152
++    segname:         __TEXT
++    vmaddr:          0x2122232425262720
++    vmsize:          0x0000000000000100
++    fileoff:         336
++    filesize:        4
++    maxprot:         0x01020304
++    initprot:        0x05060708
++    nsects:          1
++    flags:           0x090A0B0C
++    Sections:
++      - sectname:        __text
++        segname:         __TEXT
++        addr:            0x2122232425262728
++        size:            4
++        offset:          336
++        align:           2
++        reloff:          340
++        nreloc:          1
++        flags:           0x80000400
++        reserved1:       0x01020304
++        reserved2:       0x05060708
++        reserved3:       0x090A0B0C
++        content:         DEADBEEF
++        relocations:
++          - address:         0x01020304
++            symbolnum:       1
++            pcrel:           false
++            length:          3
++            extern:          true
++            type:            2
++            scattered:       false
++            value:           0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          356
++    nsyms:           2
++    stroff:          396
++    strsize:         8
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       1
++    iextdefsym:      1
++    nextdefsym:      0
++    iundefsym:       1
++    nundefsym:       1
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  388
++    nindirectsyms:   2
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         348
++    datasize:        8
++  - cmd:             LC_BUILD_VERSION
++    cmdsize:         32
++    platform:        0x01020304
++    minos:           0x05060708
++    sdk:             0x090A0B0C
++    ntools:          1
++    Tools:
++      - tool:            0x0D0E0F10
++        version:         0x11121314
++LinkEditData:
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          1
++      n_desc:          0x1234
++      n_value:         0x0102030405060708
++    - n_strx:          4
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0x5678
++      n_value:         0x1112131415161718
++  StringTable: [ '', _a, _b, '' ]
++  IndirectSymbols: [ 0x1, 0x40000000 ]
++  DataInCode:
++    - Offset:          0x01020304
++      Length:          0x0506
++      Kind:            0x0708
++...
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-alignment.test b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
+new file mode 100644
+index 0000000000..86f826968c
+--- /dev/null
++++ b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
+@@ -0,0 +1,366 @@
++## This test verifies that all LINKEDIT entry offset and sizes are
++## aligned to the target word size.
++
++# RUN: yaml2obj --docnum=1 %s -o %t.arm64
++# RUN: llvm-objcopy %t.arm64 %t.arm64.copy
++# RUN: obj2yaml %t.arm64.copy > %t.arm64.yaml
++## Print the result twice: first to capture the LINKEDIT offsets and sizes,
++## then to check that the captured values are aligned.
++# RUN: cat %t.arm64.yaml %t.arm64.yaml | FileCheck %s --check-prefix=ARM64
++
++# ARM64: cmd:             LC_SEGMENT_64
++# ARM64: segname:         __LINKEDIT
++# ARM64: fileoff:         [[#ARM64_LINKEDIT_FILEOFF:]]
++# ARM64: filesize:        [[#ARM64_LINKEDIT_FILESIZE:]]
++
++# ARM64: cmd:             LC_DYLD_INFO_ONLY
++# ARM64: rebase_off:      [[#ARM64_REBASE_OFF:]]
++# ARM64: rebase_size:     [[#ARM64_REBASE_SIZE:]]
++# ARM64: bind_off:        [[#ARM64_BIND_OFF:]]
++# ARM64: bind_size:       [[#ARM64_BIND_SIZE:]]
++# ARM64: weak_bind_off:   [[#ARM64_WEAK_BIND_OFF:]]
++# ARM64: weak_bind_size:  [[#ARM64_WEAK_BIND_SIZE:]]
++# ARM64: lazy_bind_off:   [[#ARM64_LAZY_BIND_OFF:]]
++# ARM64: lazy_bind_size:  [[#ARM64_LAZY_BIND_SIZE:]]
++# ARM64: export_off:      [[#ARM64_EXPORT_OFF:]]
++# ARM64: export_size:     [[#ARM64_EXPORT_SIZE:]]
++
++# ARM64: cmd:             LC_SYMTAB
++# ARM64: symoff:          [[#ARM64_SYMOFF:]]
++# ARM64: stroff:          [[#ARM64_STROFF:]]
++# ARM64: strsize:         [[#ARM64_STRSIZE:]]
++
++# ARM64: cmd:             LC_DYSYMTAB
++# ARM64: indirectsymoff:  [[#ARM64_INDIRECTSYMOFF:]]
++
++# ARM64: cmd:             LC_FUNCTION_STARTS
++# ARM64: dataoff:         [[#ARM64_FUNCTION_STARTS_OFF:]]
++# ARM64: datasize:        [[#ARM64_FUNCTION_STARTS_SIZE:]]
++
++# ARM64: cmd:             LC_DATA_IN_CODE
++# ARM64: dataoff:         [[#ARM64_DATA_IN_CODE_OFF:]]
++# ARM64: datasize:        [[#ARM64_DATA_IN_CODE_SIZE:]]
++
++# ARM64: --- !mach-o
++
++# ARM64: cmd:             LC_SEGMENT_64
++# ARM64: segname:         __LINKEDIT
++# ARM64: fileoff:         [[#mul(div(ARM64_LINKEDIT_FILEOFF, 8), 8)]]
++# ARM64: filesize:        [[#mul(div(ARM64_LINKEDIT_FILESIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DYLD_INFO_ONLY
++# ARM64: rebase_off:      [[#mul(div(ARM64_REBASE_OFF, 8), 8)]]
++# ARM64: rebase_size:     [[#mul(div(ARM64_REBASE_SIZE, 8), 8)]]
++# ARM64: bind_off:        [[#mul(div(ARM64_BIND_OFF, 8), 8)]]
++# ARM64: bind_size:       [[#mul(div(ARM64_BIND_SIZE, 8), 8)]]
++# ARM64: weak_bind_off:   [[#mul(div(ARM64_WEAK_BIND_OFF, 8), 8)]]
++# ARM64: weak_bind_size:  [[#mul(div(ARM64_WEAK_BIND_SIZE, 8), 8)]]
++# ARM64: lazy_bind_off:   [[#mul(div(ARM64_LAZY_BIND_OFF, 8), 8)]]
++# ARM64: lazy_bind_size:  [[#mul(div(ARM64_LAZY_BIND_SIZE, 8), 8)]]
++# ARM64: export_off:      [[#mul(div(ARM64_EXPORT_OFF, 8), 8)]]
++# ARM64: export_size:     [[#mul(div(ARM64_EXPORT_SIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_SYMTAB
++# ARM64: symoff:          [[#mul(div(ARM64_SYMOFF, 8), 8)]]
++# ARM64: stroff:          [[#mul(div(ARM64_STROFF, 8), 8)]]
++# ARM64: strsize:         [[#mul(div(ARM64_STRSIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DYSYMTAB
++# ARM64: indirectsymoff:  [[#mul(div(ARM64_INDIRECTSYMOFF, 8), 8)]]
++
++# ARM64: cmd:             LC_FUNCTION_STARTS
++# ARM64: dataoff:         [[#mul(div(ARM64_FUNCTION_STARTS_OFF, 8), 8)]]
++# ARM64: datasize:        [[#mul(div(ARM64_FUNCTION_STARTS_SIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DATA_IN_CODE
++# ARM64: dataoff:         [[#mul(div(ARM64_DATA_IN_CODE_OFF, 8), 8)]]
++# ARM64: datasize:        [[#mul(div(ARM64_DATA_IN_CODE_SIZE, 8), 8)]]
++
++# RUN: yaml2obj --docnum=2 %s -o %t.armv7
++# RUN: llvm-objcopy %t.armv7 %t.armv7.copy
++# RUN: obj2yaml %t.armv7.copy > %t.armv7.yaml
++# RUN: cat %t.armv7.yaml %t.armv7.yaml | FileCheck %s --check-prefix=ARMV7
++
++# ARMV7: cmd:             LC_SEGMENT
++# ARMV7: segname:         __LINKEDIT
++# ARMV7: fileoff:         [[#ARMV7_LINKEDIT_FILEOFF:]]
++# ARMV7: filesize:        [[#ARMV7_LINKEDIT_FILESIZE:]]
++
++# ARMV7: cmd:             LC_DYLD_INFO_ONLY
++# ARMV7: rebase_off:      [[#ARMV7_REBASE_OFF:]]
++# ARMV7: rebase_size:     [[#ARMV7_REBASE_SIZE:]]
++# ARMV7: bind_off:        [[#ARMV7_BIND_OFF:]]
++# ARMV7: bind_size:       [[#ARMV7_BIND_SIZE:]]
++# ARMV7: weak_bind_off:   [[#ARMV7_WEAK_BIND_OFF:]]
++# ARMV7: weak_bind_size:  [[#ARMV7_WEAK_BIND_SIZE:]]
++# ARMV7: lazy_bind_off:   [[#ARMV7_LAZY_BIND_OFF:]]
++# ARMV7: lazy_bind_size:  [[#ARMV7_LAZY_BIND_SIZE:]]
++# ARMV7: export_off:      [[#ARMV7_EXPORT_OFF:]]
++# ARMV7: export_size:     [[#ARMV7_EXPORT_SIZE:]]
++
++# ARMV7: cmd:             LC_SYMTAB
++# ARMV7: symoff:          [[#ARMV7_SYMOFF:]]
++# ARMV7: stroff:          [[#ARMV7_STROFF:]]
++# ARMV7: strsize:         [[#ARMV7_STRSIZE:]]
++
++# ARMV7: cmd:             LC_DYSYMTAB
++# ARMV7: indirectsymoff:  [[#ARMV7_INDIRECTSYMOFF:]]
++
++# ARMV7: cmd:             LC_FUNCTION_STARTS
++# ARMV7: dataoff:         [[#ARMV7_FUNCTION_STARTS_OFF:]]
++# ARMV7: datasize:        [[#ARMV7_FUNCTION_STARTS_SIZE:]]
++
++# ARMV7: cmd:             LC_DATA_IN_CODE
++# ARMV7: dataoff:         [[#ARMV7_DATA_IN_CODE_OFF:]]
++# ARMV7: datasize:        [[#ARMV7_DATA_IN_CODE_SIZE:]]
++
++# ARMV7: --- !mach-o
++
++# ARMV7: cmd:             LC_SEGMENT
++# ARMV7: segname:         __LINKEDIT
++# ARMV7: fileoff:         [[#mul(div(ARMV7_LINKEDIT_FILEOFF, 4), 4)]]
++# ARMV7: filesize:        [[#mul(div(ARMV7_LINKEDIT_FILESIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DYLD_INFO_ONLY
++# ARMV7: rebase_off:      [[#mul(div(ARMV7_REBASE_OFF, 4), 4)]]
++# ARMV7: rebase_size:     [[#mul(div(ARMV7_REBASE_SIZE, 4), 4)]]
++# ARMV7: bind_off:        [[#mul(div(ARMV7_BIND_OFF, 4), 4)]]
++# ARMV7: bind_size:       [[#mul(div(ARMV7_BIND_SIZE, 4), 4)]]
++# ARMV7: weak_bind_off:   [[#mul(div(ARMV7_WEAK_BIND_OFF, 4), 4)]]
++# ARMV7: weak_bind_size:  [[#mul(div(ARMV7_WEAK_BIND_SIZE, 4), 4)]]
++# ARMV7: lazy_bind_off:   [[#mul(div(ARMV7_LAZY_BIND_OFF, 4), 4)]]
++# ARMV7: lazy_bind_size:  [[#mul(div(ARMV7_LAZY_BIND_SIZE, 4), 4)]]
++# ARMV7: export_off:      [[#mul(div(ARMV7_EXPORT_OFF, 4), 4)]]
++# ARMV7: export_size:     [[#mul(div(ARMV7_EXPORT_SIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_SYMTAB
++# ARMV7: symoff:          [[#mul(div(ARMV7_SYMOFF, 4), 4)]]
++# ARMV7: stroff:          [[#mul(div(ARMV7_STROFF, 4), 4)]]
++# ARMV7: strsize:         [[#mul(div(ARMV7_STRSIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DYSYMTAB
++# ARMV7: indirectsymoff:  [[#mul(div(ARMV7_INDIRECTSYMOFF, 4), 4)]]
++
++# ARMV7: cmd:             LC_FUNCTION_STARTS
++# ARMV7: dataoff:         [[#mul(div(ARMV7_FUNCTION_STARTS_OFF, 4), 4)]]
++# ARMV7: datasize:        [[#mul(div(ARMV7_FUNCTION_STARTS_SIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DATA_IN_CODE
++# ARMV7: dataoff:         [[#mul(div(ARMV7_DATA_IN_CODE_OFF, 4), 4)]]
++# ARMV7: datasize:        [[#mul(div(ARMV7_DATA_IN_CODE_SIZE, 4), 4)]]
++
++--- !mach-o
++FileHeader:
++  magic:           0xFEEDFACF
++  cputype:         0x0100000C
++  cpusubtype:      0x00000000
++  filetype:        0x00000002
++  ncmds:           6
++  sizeofcmds:      256
++  flags:           0x00000085
++  reserved:        0x00000000
++LoadCommands:
++  - cmd:             LC_SEGMENT_64
++    cmdsize:         72
++    segname:         __LINKEDIT
++    vmaddr:          288
++    vmsize:          256
++    fileoff:         288
++    filesize:        256
++    maxprot:         1
++    initprot:        1
++    nsects:          0
++    flags:           0
++  - cmd:             LC_DYLD_INFO_ONLY
++    cmdsize:         48
++    rebase_off:      288
++    rebase_size:     1
++    bind_off:        289
++    bind_size:       1
++    weak_bind_off:   290
++    weak_bind_size:  1
++    lazy_bind_off:   291
++    lazy_bind_size:  1
++    export_off:      0
++    export_size:     0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          304
++    nsyms:           2
++    stroff:          340
++    strsize:         24
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       0
++    iextdefsym:      0
++    nextdefsym:      0
++    iundefsym:       0
++    nundefsym:       2
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  336
++    nindirectsyms:   1
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_FUNCTION_STARTS
++    cmdsize:         16
++    dataoff:         292
++    datasize:        1
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         293
++    datasize:        8
++LinkEditData:
++  RebaseOpcodes:
++    - Opcode:          REBASE_OPCODE_DONE
++      Imm:             0
++  BindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  WeakBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  LazyBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++    - n_strx:          6
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++  StringTable:
++    - ''
++    - _foo
++    - _bar
++    - ''
++  IndirectSymbols: [ 0x1 ]
++  FunctionStarts:  [ 0x0 ]
++  DataInCode:
++    - Offset:          0x0
++      Length:          4
++      Kind:            0x4
++...
++
++--- !mach-o
++IsLittleEndian:  true
++FileHeader:
++  magic:           0xFEEDFACE
++  cputype:         0x0000000C
++  cpusubtype:      0x00000009
++  filetype:        0x00000002
++  ncmds:           6
++  sizeofcmds:      240
++  flags:           0x00000085
++LoadCommands:
++  - cmd:             LC_SEGMENT
++    cmdsize:         56
++    segname:         __LINKEDIT
++    vmaddr:          268
++    vmsize:          128
++    fileoff:         268
++    filesize:        128
++    maxprot:         1
++    initprot:        1
++    nsects:          0
++    flags:           0
++  - cmd:             LC_DYLD_INFO_ONLY
++    cmdsize:         48
++    rebase_off:      268
++    rebase_size:     1
++    bind_off:        269
++    bind_size:       1
++    weak_bind_off:   270
++    weak_bind_size:  1
++    lazy_bind_off:   271
++    lazy_bind_size:  1
++    export_off:      0
++    export_size:     0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          284
++    nsyms:           2
++    stroff:          312
++    strsize:         16
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       0
++    iextdefsym:      0
++    nextdefsym:      0
++    iundefsym:       0
++    nundefsym:       2
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  308
++    nindirectsyms:   1
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_FUNCTION_STARTS
++    cmdsize:         16
++    dataoff:         272
++    datasize:        4
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         276
++    datasize:        8
++LinkEditData:
++  RebaseOpcodes:
++    - Opcode:          REBASE_OPCODE_DONE
++      Imm:             0
++  BindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  WeakBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  LazyBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++    - n_strx:          6
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++  StringTable:
++    - ''
++    - _foo
++    - _bar
++    - ''
++  IndirectSymbols: [ 0x1 ]
++  FunctionStarts:  [ 0x0 ]
++  DataInCode:
++    - Offset:          0x0
++      Length:          4
++      Kind:            0x4
++...
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
+index 4915f344c1..b7ee56ed47 100644
+--- a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
++++ b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
+@@ -51,7 +51,8 @@
+ # CHECK: --- !mach-o
+ 
+ # CHECK: cmd:             LC_SYMTAB
+-# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
++## LINKEDIT entries are aligned to the target word size.
++# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
+ # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
+ 
+ # CHECK: cmd:             LC_CODE_SIGNATURE
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
+index 0c5521ece0..dfbb7277a4 100644
+--- a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
++++ b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
+@@ -50,7 +50,8 @@
+ # CHECK: --- !mach-o
+ 
+ # CHECK: cmd:             LC_SYMTAB
+-# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
++## LINKEDIT entries are aligned to the target word size.
++# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
+ # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
+ 
+ # CHECK: cmd:             LC_CODE_SIGNATURE
+diff --git a/test/tools/llvm-objcopy/MachO/symbol-table.test b/test/tools/llvm-objcopy/MachO/symbol-table.test
+index 7e0e1421c0..a95c2ac7a3 100644
+--- a/test/tools/llvm-objcopy/MachO/symbol-table.test
++++ b/test/tools/llvm-objcopy/MachO/symbol-table.test
+@@ -301,7 +301,7 @@
+     vmaddr:          4294975488
+     vmsize:          4096
+     fileoff:         8192
+-    filesize:        508
++    filesize:        512
+     maxprot:         1
+     initprot:        1
+     nsects:          0
+@@ -310,7 +310,7 @@
+     cmdsize:         24
+     symoff:          8192
+     nsyms:           18
+-    stroff:          8484
++    stroff:          8488
+     strsize:         216
+   - cmd:             LC_DYSYMTAB
+     cmdsize:         80
diff --git a/pkgs/development/compilers/llvm/22/llvm/align-__linkedit-entries-to-pointer-size.patch b/pkgs/development/compilers/llvm/22/llvm/align-__linkedit-entries-to-pointer-size.patch
index de467b61e13f..2b5b406eda14 100644
--- a/pkgs/development/compilers/llvm/22/llvm/align-__linkedit-entries-to-pointer-size.patch
+++ b/pkgs/development/compilers/llvm/22/llvm/align-__linkedit-entries-to-pointer-size.patch
@@ -289,3 +289,658 @@ index 07514dd2f8..d83a82cee7 100644
           "Incorrect export trie size");
    memcpy(Out, O.Exports.Trie.data(), O.Exports.Trie.size());
  }
+diff --git a/lib/ObjectYAML/MachOEmitter.cpp b/lib/ObjectYAML/MachOEmitter.cpp
+index a4d17dfe1e..cf7202c7da 100644
+--- a/lib/ObjectYAML/MachOEmitter.cpp
++++ b/lib/ObjectYAML/MachOEmitter.cpp
+@@ -625,9 +625,12 @@
+ }
+ 
+ void MachOWriter::writeDynamicSymbolTable(raw_ostream &OS) {
+-  for (auto Data : Obj.LinkEdit.IndirectSymbols)
+-    OS.write(reinterpret_cast<const char *>(&Data),
+-             sizeof(yaml::Hex32::BaseType));
++  for (auto Data : Obj.LinkEdit.IndirectSymbols) {
++    uint32_t Value = Data;
++    if (Obj.IsLittleEndian != sys::IsLittleEndianHost)
++      MachO::swapStruct(Value);
++    OS.write(reinterpret_cast<const char *>(&Value), sizeof(uint32_t));
++  }
+ }
+ 
+ void MachOWriter::writeFunctionStarts(raw_ostream &OS) {
+diff --git a/test/ObjectYAML/MachO/endianness.yaml b/test/ObjectYAML/MachO/endianness.yaml
+new file mode 100644
+index 0000000000..a0880e4642
+--- /dev/null
++++ b/test/ObjectYAML/MachO/endianness.yaml
+@@ -0,0 +1,207 @@
++# RUN: yaml2obj -DENDIAN=false %s | obj2yaml | FileCheck %s
++# RUN: yaml2obj -DENDIAN=true %s | obj2yaml | FileCheck %s
++
++## Check that yaml2obj writes all endian-sensitive Mach-O fields in object
++## endianness rather than host endianness.
++
++# CHECK: FileHeader:
++# CHECK:   magic:           0xFEEDFACF
++# CHECK:   cputype:         0x1000012
++# CHECK:   cpusubtype:      0x34
++# CHECK:   filetype:        0x1
++# CHECK:   ncmds:           5
++# CHECK:   sizeofcmds:      304
++# CHECK:   flags:           0x1020304
++
++# CHECK: LoadCommands:
++# CHECK:   - cmd:             LC_SEGMENT_64
++# CHECK:     cmdsize:         152
++# CHECK:     segname:         __TEXT
++# CHECK:     vmaddr:          2387509390608836384
++# CHECK:     vmsize:          256
++# CHECK:     fileoff:         336
++# CHECK:     filesize:        4
++# CHECK:     maxprot:         16909060
++# CHECK:     initprot:        84281096
++# CHECK:     nsects:          1
++# CHECK:     flags:           151653132
++# CHECK:     Sections:
++# CHECK:       - sectname:        __text
++# CHECK:         segname:         __TEXT
++# CHECK:         addr:            0x2122232425262728
++# CHECK:         size:            4
++# CHECK:         offset:          0x150
++# CHECK:         align:           2
++# CHECK:         reloff:          0x154
++# CHECK:         nreloc:          1
++# CHECK:         flags:           0x80000400
++# CHECK:         reserved1:       0x1020304
++# CHECK:         reserved2:       0x5060708
++# CHECK:         reserved3:       0x90A0B0C
++# CHECK:         content:         DEADBEEF
++# CHECK:         relocations:
++# CHECK:           - address:         0x1020304
++# CHECK:             symbolnum:       1
++# CHECK:             pcrel:           false
++# CHECK:             length:          3
++# CHECK:             extern:          true
++# CHECK:             type:            2
++# CHECK:             scattered:       false
++# CHECK:             value:           0
++# CHECK:   - cmd:             LC_SYMTAB
++# CHECK:     cmdsize:         24
++# CHECK:     symoff:          356
++# CHECK:     nsyms:           2
++# CHECK:     stroff:          396
++# CHECK:     strsize:         8
++# CHECK:   - cmd:             LC_DYSYMTAB
++# CHECK:     cmdsize:         80
++# CHECK:     ilocalsym:       0
++# CHECK:     nlocalsym:       1
++# CHECK:     iextdefsym:      1
++# CHECK:     nextdefsym:      0
++# CHECK:     iundefsym:       1
++# CHECK:     nundefsym:       1
++# CHECK:     indirectsymoff:  388
++# CHECK:     nindirectsyms:   2
++# CHECK:   - cmd:             LC_DATA_IN_CODE
++# CHECK:     cmdsize:         16
++# CHECK:     dataoff:         348
++# CHECK:     datasize:        8
++# CHECK:   - cmd:             LC_BUILD_VERSION
++# CHECK:     cmdsize:         32
++# CHECK:     platform:        16909060
++# CHECK:     minos:           84281096
++# CHECK:     sdk:             151653132
++# CHECK:     ntools:          1
++# CHECK:     Tools:
++# CHECK:       - tool:            219025168
++# CHECK:         version:         286397204
++
++# CHECK: LinkEditData:
++# CHECK:   NameList:
++# CHECK:     - n_strx:          1
++# CHECK:       n_type:          0x1
++# CHECK:       n_sect:          1
++# CHECK:       n_desc:          4660
++# CHECK:       n_value:         72623859790382856
++# CHECK:     - n_strx:          4
++# CHECK:       n_type:          0x1
++# CHECK:       n_sect:          0
++# CHECK:       n_desc:          22136
++# CHECK:       n_value:         1230066625199609624
++# CHECK:   StringTable:
++# CHECK:     - ''
++# CHECK:     - _a
++# CHECK:     - _b
++# CHECK:     - ''
++# CHECK:   IndirectSymbols: [ 0x1, 0x40000000 ]
++# CHECK:   DataInCode:
++# CHECK:     - Offset:          0x1020304
++# CHECK:       Length:          1286
++# CHECK:       Kind:            0x708
++
++--- !mach-o
++IsLittleEndian: [[ENDIAN]]
++FileHeader:
++  magic:           0xFEEDFACF
++  cputype:         0x01000012
++  cpusubtype:      0x00000034
++  filetype:        0x00000001
++  ncmds:           5
++  sizeofcmds:      304
++  flags:           0x01020304
++  reserved:        0x05060708
++LoadCommands:
++  - cmd:             LC_SEGMENT_64
++    cmdsize:         152
++    segname:         __TEXT
++    vmaddr:          0x2122232425262720
++    vmsize:          0x0000000000000100
++    fileoff:         336
++    filesize:        4
++    maxprot:         0x01020304
++    initprot:        0x05060708
++    nsects:          1
++    flags:           0x090A0B0C
++    Sections:
++      - sectname:        __text
++        segname:         __TEXT
++        addr:            0x2122232425262728
++        size:            4
++        offset:          336
++        align:           2
++        reloff:          340
++        nreloc:          1
++        flags:           0x80000400
++        reserved1:       0x01020304
++        reserved2:       0x05060708
++        reserved3:       0x090A0B0C
++        content:         DEADBEEF
++        relocations:
++          - address:         0x01020304
++            symbolnum:       1
++            pcrel:           false
++            length:          3
++            extern:          true
++            type:            2
++            scattered:       false
++            value:           0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          356
++    nsyms:           2
++    stroff:          396
++    strsize:         8
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       1
++    iextdefsym:      1
++    nextdefsym:      0
++    iundefsym:       1
++    nundefsym:       1
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  388
++    nindirectsyms:   2
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         348
++    datasize:        8
++  - cmd:             LC_BUILD_VERSION
++    cmdsize:         32
++    platform:        0x01020304
++    minos:           0x05060708
++    sdk:             0x090A0B0C
++    ntools:          1
++    Tools:
++      - tool:            0x0D0E0F10
++        version:         0x11121314
++LinkEditData:
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          1
++      n_desc:          0x1234
++      n_value:         0x0102030405060708
++    - n_strx:          4
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0x5678
++      n_value:         0x1112131415161718
++  StringTable: [ '', _a, _b, '' ]
++  IndirectSymbols: [ 0x1, 0x40000000 ]
++  DataInCode:
++    - Offset:          0x01020304
++      Length:          0x0506
++      Kind:            0x0708
++...
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-alignment.test b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
+new file mode 100644
+index 0000000000..86f826968c
+--- /dev/null
++++ b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
+@@ -0,0 +1,366 @@
++## This test verifies that all LINKEDIT entry offset and sizes are
++## aligned to the target word size.
++
++# RUN: yaml2obj --docnum=1 %s -o %t.arm64
++# RUN: llvm-objcopy %t.arm64 %t.arm64.copy
++# RUN: obj2yaml %t.arm64.copy > %t.arm64.yaml
++## Print the result twice: first to capture the LINKEDIT offsets and sizes,
++## then to check that the captured values are aligned.
++# RUN: cat %t.arm64.yaml %t.arm64.yaml | FileCheck %s --check-prefix=ARM64
++
++# ARM64: cmd:             LC_SEGMENT_64
++# ARM64: segname:         __LINKEDIT
++# ARM64: fileoff:         [[#ARM64_LINKEDIT_FILEOFF:]]
++# ARM64: filesize:        [[#ARM64_LINKEDIT_FILESIZE:]]
++
++# ARM64: cmd:             LC_DYLD_INFO_ONLY
++# ARM64: rebase_off:      [[#ARM64_REBASE_OFF:]]
++# ARM64: rebase_size:     [[#ARM64_REBASE_SIZE:]]
++# ARM64: bind_off:        [[#ARM64_BIND_OFF:]]
++# ARM64: bind_size:       [[#ARM64_BIND_SIZE:]]
++# ARM64: weak_bind_off:   [[#ARM64_WEAK_BIND_OFF:]]
++# ARM64: weak_bind_size:  [[#ARM64_WEAK_BIND_SIZE:]]
++# ARM64: lazy_bind_off:   [[#ARM64_LAZY_BIND_OFF:]]
++# ARM64: lazy_bind_size:  [[#ARM64_LAZY_BIND_SIZE:]]
++# ARM64: export_off:      [[#ARM64_EXPORT_OFF:]]
++# ARM64: export_size:     [[#ARM64_EXPORT_SIZE:]]
++
++# ARM64: cmd:             LC_SYMTAB
++# ARM64: symoff:          [[#ARM64_SYMOFF:]]
++# ARM64: stroff:          [[#ARM64_STROFF:]]
++# ARM64: strsize:         [[#ARM64_STRSIZE:]]
++
++# ARM64: cmd:             LC_DYSYMTAB
++# ARM64: indirectsymoff:  [[#ARM64_INDIRECTSYMOFF:]]
++
++# ARM64: cmd:             LC_FUNCTION_STARTS
++# ARM64: dataoff:         [[#ARM64_FUNCTION_STARTS_OFF:]]
++# ARM64: datasize:        [[#ARM64_FUNCTION_STARTS_SIZE:]]
++
++# ARM64: cmd:             LC_DATA_IN_CODE
++# ARM64: dataoff:         [[#ARM64_DATA_IN_CODE_OFF:]]
++# ARM64: datasize:        [[#ARM64_DATA_IN_CODE_SIZE:]]
++
++# ARM64: --- !mach-o
++
++# ARM64: cmd:             LC_SEGMENT_64
++# ARM64: segname:         __LINKEDIT
++# ARM64: fileoff:         [[#mul(div(ARM64_LINKEDIT_FILEOFF, 8), 8)]]
++# ARM64: filesize:        [[#mul(div(ARM64_LINKEDIT_FILESIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DYLD_INFO_ONLY
++# ARM64: rebase_off:      [[#mul(div(ARM64_REBASE_OFF, 8), 8)]]
++# ARM64: rebase_size:     [[#mul(div(ARM64_REBASE_SIZE, 8), 8)]]
++# ARM64: bind_off:        [[#mul(div(ARM64_BIND_OFF, 8), 8)]]
++# ARM64: bind_size:       [[#mul(div(ARM64_BIND_SIZE, 8), 8)]]
++# ARM64: weak_bind_off:   [[#mul(div(ARM64_WEAK_BIND_OFF, 8), 8)]]
++# ARM64: weak_bind_size:  [[#mul(div(ARM64_WEAK_BIND_SIZE, 8), 8)]]
++# ARM64: lazy_bind_off:   [[#mul(div(ARM64_LAZY_BIND_OFF, 8), 8)]]
++# ARM64: lazy_bind_size:  [[#mul(div(ARM64_LAZY_BIND_SIZE, 8), 8)]]
++# ARM64: export_off:      [[#mul(div(ARM64_EXPORT_OFF, 8), 8)]]
++# ARM64: export_size:     [[#mul(div(ARM64_EXPORT_SIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_SYMTAB
++# ARM64: symoff:          [[#mul(div(ARM64_SYMOFF, 8), 8)]]
++# ARM64: stroff:          [[#mul(div(ARM64_STROFF, 8), 8)]]
++# ARM64: strsize:         [[#mul(div(ARM64_STRSIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DYSYMTAB
++# ARM64: indirectsymoff:  [[#mul(div(ARM64_INDIRECTSYMOFF, 8), 8)]]
++
++# ARM64: cmd:             LC_FUNCTION_STARTS
++# ARM64: dataoff:         [[#mul(div(ARM64_FUNCTION_STARTS_OFF, 8), 8)]]
++# ARM64: datasize:        [[#mul(div(ARM64_FUNCTION_STARTS_SIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DATA_IN_CODE
++# ARM64: dataoff:         [[#mul(div(ARM64_DATA_IN_CODE_OFF, 8), 8)]]
++# ARM64: datasize:        [[#mul(div(ARM64_DATA_IN_CODE_SIZE, 8), 8)]]
++
++# RUN: yaml2obj --docnum=2 %s -o %t.armv7
++# RUN: llvm-objcopy %t.armv7 %t.armv7.copy
++# RUN: obj2yaml %t.armv7.copy > %t.armv7.yaml
++# RUN: cat %t.armv7.yaml %t.armv7.yaml | FileCheck %s --check-prefix=ARMV7
++
++# ARMV7: cmd:             LC_SEGMENT
++# ARMV7: segname:         __LINKEDIT
++# ARMV7: fileoff:         [[#ARMV7_LINKEDIT_FILEOFF:]]
++# ARMV7: filesize:        [[#ARMV7_LINKEDIT_FILESIZE:]]
++
++# ARMV7: cmd:             LC_DYLD_INFO_ONLY
++# ARMV7: rebase_off:      [[#ARMV7_REBASE_OFF:]]
++# ARMV7: rebase_size:     [[#ARMV7_REBASE_SIZE:]]
++# ARMV7: bind_off:        [[#ARMV7_BIND_OFF:]]
++# ARMV7: bind_size:       [[#ARMV7_BIND_SIZE:]]
++# ARMV7: weak_bind_off:   [[#ARMV7_WEAK_BIND_OFF:]]
++# ARMV7: weak_bind_size:  [[#ARMV7_WEAK_BIND_SIZE:]]
++# ARMV7: lazy_bind_off:   [[#ARMV7_LAZY_BIND_OFF:]]
++# ARMV7: lazy_bind_size:  [[#ARMV7_LAZY_BIND_SIZE:]]
++# ARMV7: export_off:      [[#ARMV7_EXPORT_OFF:]]
++# ARMV7: export_size:     [[#ARMV7_EXPORT_SIZE:]]
++
++# ARMV7: cmd:             LC_SYMTAB
++# ARMV7: symoff:          [[#ARMV7_SYMOFF:]]
++# ARMV7: stroff:          [[#ARMV7_STROFF:]]
++# ARMV7: strsize:         [[#ARMV7_STRSIZE:]]
++
++# ARMV7: cmd:             LC_DYSYMTAB
++# ARMV7: indirectsymoff:  [[#ARMV7_INDIRECTSYMOFF:]]
++
++# ARMV7: cmd:             LC_FUNCTION_STARTS
++# ARMV7: dataoff:         [[#ARMV7_FUNCTION_STARTS_OFF:]]
++# ARMV7: datasize:        [[#ARMV7_FUNCTION_STARTS_SIZE:]]
++
++# ARMV7: cmd:             LC_DATA_IN_CODE
++# ARMV7: dataoff:         [[#ARMV7_DATA_IN_CODE_OFF:]]
++# ARMV7: datasize:        [[#ARMV7_DATA_IN_CODE_SIZE:]]
++
++# ARMV7: --- !mach-o
++
++# ARMV7: cmd:             LC_SEGMENT
++# ARMV7: segname:         __LINKEDIT
++# ARMV7: fileoff:         [[#mul(div(ARMV7_LINKEDIT_FILEOFF, 4), 4)]]
++# ARMV7: filesize:        [[#mul(div(ARMV7_LINKEDIT_FILESIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DYLD_INFO_ONLY
++# ARMV7: rebase_off:      [[#mul(div(ARMV7_REBASE_OFF, 4), 4)]]
++# ARMV7: rebase_size:     [[#mul(div(ARMV7_REBASE_SIZE, 4), 4)]]
++# ARMV7: bind_off:        [[#mul(div(ARMV7_BIND_OFF, 4), 4)]]
++# ARMV7: bind_size:       [[#mul(div(ARMV7_BIND_SIZE, 4), 4)]]
++# ARMV7: weak_bind_off:   [[#mul(div(ARMV7_WEAK_BIND_OFF, 4), 4)]]
++# ARMV7: weak_bind_size:  [[#mul(div(ARMV7_WEAK_BIND_SIZE, 4), 4)]]
++# ARMV7: lazy_bind_off:   [[#mul(div(ARMV7_LAZY_BIND_OFF, 4), 4)]]
++# ARMV7: lazy_bind_size:  [[#mul(div(ARMV7_LAZY_BIND_SIZE, 4), 4)]]
++# ARMV7: export_off:      [[#mul(div(ARMV7_EXPORT_OFF, 4), 4)]]
++# ARMV7: export_size:     [[#mul(div(ARMV7_EXPORT_SIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_SYMTAB
++# ARMV7: symoff:          [[#mul(div(ARMV7_SYMOFF, 4), 4)]]
++# ARMV7: stroff:          [[#mul(div(ARMV7_STROFF, 4), 4)]]
++# ARMV7: strsize:         [[#mul(div(ARMV7_STRSIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DYSYMTAB
++# ARMV7: indirectsymoff:  [[#mul(div(ARMV7_INDIRECTSYMOFF, 4), 4)]]
++
++# ARMV7: cmd:             LC_FUNCTION_STARTS
++# ARMV7: dataoff:         [[#mul(div(ARMV7_FUNCTION_STARTS_OFF, 4), 4)]]
++# ARMV7: datasize:        [[#mul(div(ARMV7_FUNCTION_STARTS_SIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DATA_IN_CODE
++# ARMV7: dataoff:         [[#mul(div(ARMV7_DATA_IN_CODE_OFF, 4), 4)]]
++# ARMV7: datasize:        [[#mul(div(ARMV7_DATA_IN_CODE_SIZE, 4), 4)]]
++
++--- !mach-o
++FileHeader:
++  magic:           0xFEEDFACF
++  cputype:         0x0100000C
++  cpusubtype:      0x00000000
++  filetype:        0x00000002
++  ncmds:           6
++  sizeofcmds:      256
++  flags:           0x00000085
++  reserved:        0x00000000
++LoadCommands:
++  - cmd:             LC_SEGMENT_64
++    cmdsize:         72
++    segname:         __LINKEDIT
++    vmaddr:          288
++    vmsize:          256
++    fileoff:         288
++    filesize:        256
++    maxprot:         1
++    initprot:        1
++    nsects:          0
++    flags:           0
++  - cmd:             LC_DYLD_INFO_ONLY
++    cmdsize:         48
++    rebase_off:      288
++    rebase_size:     1
++    bind_off:        289
++    bind_size:       1
++    weak_bind_off:   290
++    weak_bind_size:  1
++    lazy_bind_off:   291
++    lazy_bind_size:  1
++    export_off:      0
++    export_size:     0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          304
++    nsyms:           2
++    stroff:          340
++    strsize:         24
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       0
++    iextdefsym:      0
++    nextdefsym:      0
++    iundefsym:       0
++    nundefsym:       2
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  336
++    nindirectsyms:   1
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_FUNCTION_STARTS
++    cmdsize:         16
++    dataoff:         292
++    datasize:        1
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         293
++    datasize:        8
++LinkEditData:
++  RebaseOpcodes:
++    - Opcode:          REBASE_OPCODE_DONE
++      Imm:             0
++  BindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  WeakBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  LazyBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++    - n_strx:          6
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++  StringTable:
++    - ''
++    - _foo
++    - _bar
++    - ''
++  IndirectSymbols: [ 0x1 ]
++  FunctionStarts:  [ 0x0 ]
++  DataInCode:
++    - Offset:          0x0
++      Length:          4
++      Kind:            0x4
++...
++
++--- !mach-o
++IsLittleEndian:  true
++FileHeader:
++  magic:           0xFEEDFACE
++  cputype:         0x0000000C
++  cpusubtype:      0x00000009
++  filetype:        0x00000002
++  ncmds:           6
++  sizeofcmds:      240
++  flags:           0x00000085
++LoadCommands:
++  - cmd:             LC_SEGMENT
++    cmdsize:         56
++    segname:         __LINKEDIT
++    vmaddr:          268
++    vmsize:          128
++    fileoff:         268
++    filesize:        128
++    maxprot:         1
++    initprot:        1
++    nsects:          0
++    flags:           0
++  - cmd:             LC_DYLD_INFO_ONLY
++    cmdsize:         48
++    rebase_off:      268
++    rebase_size:     1
++    bind_off:        269
++    bind_size:       1
++    weak_bind_off:   270
++    weak_bind_size:  1
++    lazy_bind_off:   271
++    lazy_bind_size:  1
++    export_off:      0
++    export_size:     0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          284
++    nsyms:           2
++    stroff:          312
++    strsize:         16
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       0
++    iextdefsym:      0
++    nextdefsym:      0
++    iundefsym:       0
++    nundefsym:       2
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  308
++    nindirectsyms:   1
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_FUNCTION_STARTS
++    cmdsize:         16
++    dataoff:         272
++    datasize:        4
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         276
++    datasize:        8
++LinkEditData:
++  RebaseOpcodes:
++    - Opcode:          REBASE_OPCODE_DONE
++      Imm:             0
++  BindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  WeakBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  LazyBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++    - n_strx:          6
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++  StringTable:
++    - ''
++    - _foo
++    - _bar
++    - ''
++  IndirectSymbols: [ 0x1 ]
++  FunctionStarts:  [ 0x0 ]
++  DataInCode:
++    - Offset:          0x0
++      Length:          4
++      Kind:            0x4
++...
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
+index 4915f344c1..b7ee56ed47 100644
+--- a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
++++ b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
+@@ -51,7 +51,8 @@
+ # CHECK: --- !mach-o
+ 
+ # CHECK: cmd:             LC_SYMTAB
+-# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
++## LINKEDIT entries are aligned to the target word size.
++# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
+ # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
+ 
+ # CHECK: cmd:             LC_CODE_SIGNATURE
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
+index 0c5521ece0..dfbb7277a4 100644
+--- a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
++++ b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
+@@ -50,7 +50,8 @@
+ # CHECK: --- !mach-o
+ 
+ # CHECK: cmd:             LC_SYMTAB
+-# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
++## LINKEDIT entries are aligned to the target word size.
++# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
+ # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
+ 
+ # CHECK: cmd:             LC_CODE_SIGNATURE
+diff --git a/test/tools/llvm-objcopy/MachO/symbol-table.test b/test/tools/llvm-objcopy/MachO/symbol-table.test
+index 7e0e1421c0..a95c2ac7a3 100644
+--- a/test/tools/llvm-objcopy/MachO/symbol-table.test
++++ b/test/tools/llvm-objcopy/MachO/symbol-table.test
+@@ -301,7 +301,7 @@
+     vmaddr:          4294975488
+     vmsize:          4096
+     fileoff:         8192
+-    filesize:        508
++    filesize:        512
+     maxprot:         1
+     initprot:        1
+     nsects:          0
+@@ -310,7 +310,7 @@
+     cmdsize:         24
+     symoff:          8192
+     nsyms:           18
+-    stroff:          8484
++    stroff:          8488
+     strsize:         216
+   - cmd:             LC_DYSYMTAB
+     cmdsize:         80
