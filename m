From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: kdePackages.libplasma
Date: Fri, 25 Sep 2026 14:35:03 +0000
Message-ID: <566873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566873
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

4975466d324710c576dc11ad614684e6bd8cad8e

### Introduction

Building **kdePackages.libplasma** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A kdePackages.libplasma && nix-build '<nixpkgs>' -A kdePackages.libplasma --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#kdePackages.libplasma && nix build nixpkgs#kdePackages.libplasma --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A kdePackages.libplasma)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#kdePackages.libplasma)
```
### Diffoscope log
```console
--- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5
+++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/
│   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib
├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib
│ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6
│ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6
│ │ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6/qml
│ │ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6/qml
│ │ │ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6/qml/org
│ │ │ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6/qml/org
│ │ │ │ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6/qml/org/kde
│ │ │ │ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6/qml/org/kde
│ │ │ │ │ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6/qml/org/kde/plasma
│ │ │ │ │ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6/qml/org/kde/plasma
│ │ │ │ │ │ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6/qml/org/kde/plasma/extras
│ │ │ │ │ │ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6/qml/org/kde/plasma/extras
│ │ │ │ │ │ │ │   --- /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5/lib/qt-6/qml/org/kde/plasma/extras/libplasmaextracomponentsplugin.so
│ │ │ │ │ │ │ ├── +++ /nix/store/j50hcfwlff21g8c6y3b4yzph3n4q8ma3-libplasma-6.7.5.check/lib/qt-6/qml/org/kde/plasma/extras/libplasmaextracomponentsplugin.so
│ │ │ │ │ │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ │ │ │ │ │ │ ├── readelf --wide --file-header {}
│ │ │ │ │ │ │ │ │ @@ -6,15 +6,15 @@
│ │ │ │ │ │ │ │ │    OS/ABI:                            UNIX - System V
│ │ │ │ │ │ │ │ │    ABI Version:                       0
│ │ │ │ │ │ │ │ │    Type:                              DYN (Shared object file)
│ │ │ │ │ │ │ │ │    Machine:                           Advanced Micro Devices X86-64
│ │ │ │ │ │ │ │ │    Version:                           0x1
│ │ │ │ │ │ │ │ │    Entry point address:               0x0
│ │ │ │ │ │ │ │ │    Start of program headers:          64 (bytes into file)
│ │ │ │ │ │ │ │ │ +  Start of section headers:          1368504 (bytes into file)
│ │ │ │ │ │ │ │ │ -  Start of section headers:          1347096 (bytes into file)
│ │ │ │ │ │ │ │ │    Flags:                             0x0
│ │ │ │ │ │ │ │ │    Size of this header:               64 (bytes)
│ │ │ │ │ │ │ │ │    Size of program headers:           56 (bytes)
│ │ │ │ │ │ │ │ │    Number of program headers:         12
│ │ │ │ │ │ │ │ │    Size of section headers:           64 (bytes)
│ │ │ │ │ │ │ │ │    Number of section headers:         32
│ │ │ │ │ │ │ │ │    Section header string table index: 31
│ │ │ │ │ │ │ │ ├── readelf --wide --program-header {}
│ │ │ │ │ │ │ │ │ @@ -1,26 +1,26 @@
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │  Elf file type is DYN (Shared object file)
│ │ │ │ │ │ │ │ │  Entry point 0x0
│ │ │ │ │ │ │ │ │  There are 12 program headers, starting at offset 64
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │  Program Headers:
│ │ │ │ │ │ │ │ │    Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
│ │ │ │ │ │ │ │ │ +  LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x012018 0x012018 R   0x1000
│ │ │ │ │ │ │ │ │ +  LOAD           0x013000 0x0000000000013000 0x0000000000013000 0x035791 0x035791 R E 0x1000
│ │ │ │ │ │ │ │ │ +  LOAD           0x049000 0x0000000000049000 0x0000000000049000 0x0461c0 0x0461c0 R   0x1000
│ │ │ │ │ │ │ │ │ +  LOAD           0x08f880 0x0000000000090880 0x0000000000090880 0x005fa0 0x006f58 RW  0x1000
│ │ │ │ │ │ │ │ │ +  DYNAMIC        0x0945b8 0x00000000000955b8 0x00000000000955b8 0x000310 0x000310 RW  0x8
│ │ │ │ │ │ │ │ │ -  LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x011c40 0x011c40 R   0x1000
│ │ │ │ │ │ │ │ │ -  LOAD           0x012000 0x0000000000012000 0x0000000000012000 0x034dd1 0x034dd1 R E 0x1000
│ │ │ │ │ │ │ │ │ -  LOAD           0x047000 0x0000000000047000 0x0000000000047000 0x045bb0 0x045bb0 R   0x1000
│ │ │ │ │ │ │ │ │ -  LOAD           0x08d9e0 0x000000000008d9e0 0x000000000008d9e0 0x005e40 0x006dd8 RW  0x1000
│ │ │ │ │ │ │ │ │ -  DYNAMIC        0x0925b8 0x00000000000925b8 0x00000000000925b8 0x000310 0x000310 RW  0x8
│ │ │ │ │ │ │ │ │    NOTE           0x0002e0 0x00000000000002e0 0x00000000000002e0 0x000088 0x000088 R   0x8
│ │ │ │ │ │ │ │ │    NOTE           0x000368 0x0000000000000368 0x0000000000000368 0x000024 0x000024 R   0x4
│ │ │ │ │ │ │ │ │ +  NOTE           0x08f190 0x000000000008f190 0x000000000008f190 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ │ │ +  GNU_PROPERTY   0x08f190 0x000000000008f190 0x000000000008f190 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ │ │ +  GNU_EH_FRAME   0x084698 0x0000000000084698 0x0000000000084698 0x002574 0x002574 R   0x4
│ │ │ │ │ │ │ │ │ -  NOTE           0x08cb80 0x000000000008cb80 0x000000000008cb80 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ │ │ -  GNU_PROPERTY   0x08cb80 0x000000000008cb80 0x000000000008cb80 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ │ │ -  GNU_EH_FRAME   0x082338 0x0000000000082338 0x0000000000082338 0x0024d4 0x0024d4 R   0x4
│ │ │ │ │ │ │ │ │    GNU_STACK      0x000000 0x0000000000000000 0x0000000000000000 0x000000 0x000000 RW  0x10
│ │ │ │ │ │ │ │ │ +  GNU_RELRO      0x08f880 0x0000000000090880 0x0000000000090880 0x005780 0x005780 R   0x1
│ │ │ │ │ │ │ │ │ -  GNU_RELRO      0x08d9e0 0x000000000008d9e0 0x000000000008d9e0 0x005620 0x005620 R   0x1
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │   Section to Segment mapping:
│ │ │ │ │ │ │ │ │    Segment Sections...
│ │ │ │ │ │ │ │ │     00     .note.qt.metadata .note.gnu.build-id .hash .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rela.dyn .rela.plt 
│ │ │ │ │ │ │ │ │     01     .init .plt .plt.got .text .fini 
│ │ │ │ │ │ │ │ │     02     .rodata .eh_frame_hdr .eh_frame .note.gnu.property 
│ │ │ │ │ │ │ │ │     03     .init_array .fini_array .data.rel.ro .dynamic .got .data .qtversion .bss
│ │ │ │ │ │ │ │ ├── readelf --wide --sections {}
│ │ │ │ │ │ │ │ │ @@ -1,41 +1,41 @@
│ │ │ │ │ │ │ │ │ +There are 32 section headers, starting at offset 0x14e1b8:
│ │ │ │ │ │ │ │ │ -There are 32 section headers, starting at offset 0x148e18:
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │  Section Headers:
│ │ │ │ │ │ │ │ │    [Nr] Name              Type            Address          Off    Size   ES Flg Lk Inf Al
│ │ │ │ │ │ │ │ │    [ 0]                   NULL            0000000000000000 000000 000000 00      0   0  0
│ │ │ │ │ │ │ │ │    [ 1] .note.qt.metadata NOTE            00000000000002e0 0002e0 000088 00   A  0   0  8
│ │ │ │ │ │ │ │ │    [ 2] .note.gnu.build-id NOTE            0000000000000368 000368 000024 00   A  0   0  4
│ │ │ │ │ │ │ │ │ +  [ 3] .hash             HASH            0000000000000390 000390 0006e8 04   A  5   0  8
│ │ │ │ │ │ │ │ │ -  [ 3] .hash             HASH            0000000000000390 000390 0006e4 04   A  5   0  8
│ │ │ │ │ │ │ │ │    [ 4] .gnu.hash         GNU_HASH        0000000000000a78 000a78 000030 00   A  5   0  8
│ │ │ │ │ │ │ │ │ +  [ 5] .dynsym           DYNSYM          0000000000000aa8 000aa8 0016c8 18   A  6   1  8
│ │ │ │ │ │ │ │ │ +  [ 6] .dynstr           STRTAB          0000000000002170 002170 002893 00   A  0   0  1
│ │ │ │ │ │ │ │ │ +  [ 7] .gnu.version      VERSYM          0000000000004a04 004a04 0001e6 02   A  5   0  2
│ │ │ │ │ │ │ │ │ +  [ 8] .gnu.version_r    VERNEED         0000000000004bf0 004bf0 000150 00   A  6   7  8
│ │ │ │ │ │ │ │ │ +  [ 9] .rela.dyn         RELA            0000000000004d40 004d40 00c0a8 18   A  5   0  8
│ │ │ │ │ │ │ │ │ +  [10] .rela.plt         RELA            0000000000010de8 010de8 001230 18  AI  5  24  8
│ │ │ │ │ │ │ │ │ +  [11] .init             PROGBITS        0000000000013000 013000 00001b 00  AX  0   0  4
│ │ │ │ │ │ │ │ │ +  [12] .plt              PROGBITS        0000000000013020 013020 000c30 10  AX  0   0 16
│ │ │ │ │ │ │ │ │ +  [13] .plt.got          PROGBITS        0000000000013c50 013c50 000008 08  AX  0   0  8
│ │ │ │ │ │ │ │ │ +  [14] .text             PROGBITS        0000000000013c60 013c60 034b22 00  AX  0   0 32
│ │ │ │ │ │ │ │ │ +  [15] .fini             PROGBITS        0000000000048784 048784 00000d 00  AX  0   0  4
│ │ │ │ │ │ │ │ │ +  [16] .rodata           PROGBITS        0000000000049000 049000 03b698 00   A  0   0 32
│ │ │ │ │ │ │ │ │ +  [17] .eh_frame_hdr     PROGBITS        0000000000084698 084698 002574 00   A  0   0  4
│ │ │ │ │ │ │ │ │ +  [18] .eh_frame         PROGBITS        0000000000086c10 086c10 008580 00   A  0   0  8
│ │ │ │ │ │ │ │ │ +  [19] .note.gnu.property NOTE            000000000008f190 08f190 000030 00   A  0   0  8
│ │ │ │ │ │ │ │ │ +  [20] .init_array       INIT_ARRAY      0000000000090880 08f880 000038 08  WA  0   0  8
│ │ │ │ │ │ │ │ │ +  [21] .fini_array       FINI_ARRAY      00000000000908b8 08f8b8 000008 08  WA  0   0  8
│ │ │ │ │ │ │ │ │ +  [22] .data.rel.ro      PROGBITS        00000000000908c0 08f8c0 004cf8 00  WA  0   0 32
│ │ │ │ │ │ │ │ │ +  [23] .dynamic          DYNAMIC         00000000000955b8 0945b8 000310 10  WA  6   0  8
│ │ │ │ │ │ │ │ │ +  [24] .got              PROGBITS        00000000000958c8 0948c8 000738 08  WA  0   0  8
│ │ │ │ │ │ │ │ │ +  [25] .data             PROGBITS        0000000000096000 095000 000810 00  WA  0   0 32
│ │ │ │ │ │ │ │ │ +  [26] .qtversion        PROGBITS        0000000000096810 095810 000010 00  WA  0   0 16
│ │ │ │ │ │ │ │ │ +  [27] .bss              NOBITS          0000000000096820 095820 000fb8 00  WA  0   0 16
│ │ │ │ │ │ │ │ │ +  [28] .comment          PROGBITS        0000000000000000 095820 000012 01  MS  0   0  1
│ │ │ │ │ │ │ │ │ +  [29] .symtab           SYMTAB          0000000000000000 095838 018ed0 18     30 4012  8
│ │ │ │ │ │ │ │ │ +  [30] .strtab           STRTAB          0000000000000000 0ae708 09f987 00      0   0  1
│ │ │ │ │ │ │ │ │ +  [31] .shstrtab         STRTAB          0000000000000000 14e08f 000125 00      0   0  1
│ │ │ │ │ │ │ │ │ -  [ 5] .dynsym           DYNSYM          0000000000000aa8 000aa8 0016b0 18   A  6   1  8
│ │ │ │ │ │ │ │ │ -  [ 6] .dynstr           STRTAB          0000000000002158 002158 00284e 00   A  0   0  1
│ │ │ │ │ │ │ │ │ -  [ 7] .gnu.version      VERSYM          00000000000049a6 0049a6 0001e4 02   A  5   0  2
│ │ │ │ │ │ │ │ │ -  [ 8] .gnu.version_r    VERNEED         0000000000004b90 004b90 000150 00   A  6   7  8
│ │ │ │ │ │ │ │ │ -  [ 9] .rela.dyn         RELA            0000000000004ce0 004ce0 00bd48 18   A  5   0  8
│ │ │ │ │ │ │ │ │ -  [10] .rela.plt         RELA            0000000000010a28 010a28 001218 18  AI  5  24  8
│ │ │ │ │ │ │ │ │ -  [11] .init             PROGBITS        0000000000012000 012000 00001b 00  AX  0   0  4
│ │ │ │ │ │ │ │ │ -  [12] .plt              PROGBITS        0000000000012020 012020 000c20 10  AX  0   0 16
│ │ │ │ │ │ │ │ │ -  [13] .plt.got          PROGBITS        0000000000012c40 012c40 000008 08  AX  0   0  8
│ │ │ │ │ │ │ │ │ -  [14] .text             PROGBITS        0000000000012c60 012c60 034162 00  AX  0   0 32
│ │ │ │ │ │ │ │ │ -  [15] .fini             PROGBITS        0000000000046dc4 046dc4 00000d 00  AX  0   0  4
│ │ │ │ │ │ │ │ │ -  [16] .rodata           PROGBITS        0000000000047000 047000 03b338 00   A  0   0 32
│ │ │ │ │ │ │ │ │ -  [17] .eh_frame_hdr     PROGBITS        0000000000082338 082338 0024d4 00   A  0   0  4
│ │ │ │ │ │ │ │ │ -  [18] .eh_frame         PROGBITS        0000000000084810 084810 008370 00   A  0   0  8
│ │ │ │ │ │ │ │ │ -  [19] .note.gnu.property NOTE            000000000008cb80 08cb80 000030 00   A  0   0  8
│ │ │ │ │ │ │ │ │ -  [20] .init_array       INIT_ARRAY      000000000008d9e0 08d9e0 000038 08  WA  0   0  8
│ │ │ │ │ │ │ │ │ -  [21] .fini_array       FINI_ARRAY      000000000008da18 08da18 000008 08  WA  0   0  8
│ │ │ │ │ │ │ │ │ -  [22] .data.rel.ro      PROGBITS        000000000008da20 08da20 004b98 00  WA  0   0 32
│ │ │ │ │ │ │ │ │ -  [23] .dynamic          DYNAMIC         00000000000925b8 0925b8 000310 10  WA  6   0  8
│ │ │ │ │ │ │ │ │ -  [24] .got              PROGBITS        00000000000928c8 0928c8 000730 08  WA  0   0  8
│ │ │ │ │ │ │ │ │ -  [25] .data             PROGBITS        0000000000093000 093000 000810 00  WA  0   0 32
│ │ │ │ │ │ │ │ │ -  [26] .qtversion        PROGBITS        0000000000093810 093810 000010 00  WA  0   0 16
│ │ │ │ │ │ │ │ │ -  [27] .bss              NOBITS          0000000000093820 093820 000f98 00  WA  0   0 16
│ │ │ │ │ │ │ │ │ -  [28] .comment          PROGBITS        0000000000000000 093820 000012 01  MS  0   0  1
│ │ │ │ │ │ │ │ │ -  [29] .symtab           SYMTAB          0000000000000000 093838 018888 18     30 3946  8
│ │ │ │ │ │ │ │ │ -  [30] .strtab           STRTAB          0000000000000000 0ac0c0 09cc31 00      0   0  1
│ │ │ │ │ │ │ │ │ -  [31] .shstrtab         STRTAB          0000000000000000 148cf1 000125 00      0   0  1
│ │ │ │ │ │ │ │ │  Key to Flags:
│ │ │ │ │ │ │ │ │    W (write), A (alloc), X (execute), M (merge), S (strings), I (info),
│ │ │ │ │ │ │ │ │    L (link order), O (extra OS processing required), G (group), T (TLS),
│ │ │ │ │ │ │ │ │    C (compressed), x (unknown), o (OS specific), E (exclude),
│ │ │ │ │ │ │ │ │    D (mbind), l (large), p (processor specific)
│ │ │ │ │ │ │ │ ├── readelf --wide --symbols {}
│ │ │ │ │ │ │ │ │ @@ -1,9 +1,9 @@
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ +Symbol table '.dynsym' contains 243 entries:
│ │ │ │ │ │ │ │ │ -Symbol table '.dynsym' contains 242 entries:
│ │ │ │ │ │ │ │ │     Num:    Value          Size Type    Bind   Vis      Ndx Name
│ │ │ │ │ │ │ │ │       0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND 
│ │ │ │ │ │ │ │ │       1: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate11qmlregisterENS_16RegistrationTypeEPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │       2: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext23initLoadContextIdLookupEj@Qt_6 (2)
│ │ │ │ │ │ │ │ │       3: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QObjectData17dynamicMetaObjectEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │       4: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZdaPvm@CXXABI_1.3.9 (4)
│ │ │ │ │ │ │ │ │       5: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QString17toIntegral_helperE11QStringViewPbi@Qt_6 (3)
│ │ │ │ │ │ │ │ │ @@ -82,4354 +82,4422 @@
│ │ │ │ │ │ │ │ │      78: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK9QMetaType9constructEPvPKv@Qt_6 (3)
│ │ │ │ │ │ │ │ │      79: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z10qmlContextPK7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │      80: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QIconD1Ev@Qt_6 (5)
│ │ │ │ │ │ │ │ │      81: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN17QJSPrimitiveValue8toStringEd@Qt_6 (2)
│ │ │ │ │ │ │ │ │      82: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QString6numberEii@Qt_6 (3)
│ │ │ │ │ │ │ │ │      83: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN15QGuiApplication15layoutDirectionEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │      84: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPluginC2EP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +    85: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext15storeNameSloppyEjPv9QMetaType@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +    86: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext22initLoadAttachedLookupEjjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +    87: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate18AOTCompiledContext4markEP7QObjectPN3QV49MarkStackE@Qt_6_PRIVATE_API (13)
│ │ │ │ │ │ │ │ │ +    88: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QVariant13moveConstructE9QMetaTypePv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    89: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QMetaObject9classNameEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    90: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext19initGetObjectLookupEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +    91: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QByteArray6appendEc@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    92: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK8QVariant6toBoolEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    93: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK9QMetaType8destructEPv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    94: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QString10startsWithE5QCharN2Qt15CaseSensitivityE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    95: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __cxa_atexit@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ +    96: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK4QUrl4pathE6QFlagsINS_25ComponentFormattingOptionEE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    97: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate13qmlunregisterENS_16RegistrationTypeEy@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +    98: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QArrayData10deallocateEPS_xx@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +    99: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine13convertStringERK7QString9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   100: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QIcon9fromThemeERK7QString@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   101: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject13doSetPropertyEPKcRK8QVariantPS2_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   102: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZThn16_N25QQmlEngineExtensionPlugin16initializeEngineEP10QQmlEnginePKc@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   103: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QString6insertEx5QChar@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   104: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QMetaObject16invokeMethodImplEP7QObjectPN9QtPrivate15QSlotObjectBaseEN2Qt14ConnectionTypeExPKPKvPKPKcPKPKNS2_18QMetaTypeInterfaceE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   105: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QJSValueC1ENS_12SpecialValueE@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   106: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext24callObjectPropertyLookupEjP7QObjectPPvi@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   107: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject13connectNotifyERK11QMetaMethod@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   108: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZlsR11QDataStreamRK5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   109: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu10addSectionERK7QString@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   110: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND qt_resourceFeatureZstd@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   111: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext33initLoadScopeObjectPropertyLookupEj@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   112: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext19loadSingletonLookupEjPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   113: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QByteArray11reallocDataExN10QArrayData16AllocationOptionE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   114: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QJSValueC1ERKS_@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   115: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Zls6QDebugRK5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   116: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZTI25QQmlEngineExtensionPlugin@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   117: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject11connectImplEPKS_PPvS1_S3_PN9QtPrivate15QSlotObjectBaseEN2Qt14ConnectionTypeEPKiPK11QMetaObject@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   118: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu5clearEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   119: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext18loadAttachedLookupEjP7QObjectPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   120: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPlugin11qt_metacallEN11QMetaObject4CallEiPPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   121: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND _ITM_registerTMCloneTable
│ │ │ │ │ │ │ │ │ +   122: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZrsR11QDataStreamR8QJSValue@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   123: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN19KAcceleratorManager6manageEP7QWidgetb
│ │ │ │ │ │ │ │ │ +   124: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND memcmp@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ +   125: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject10childEventEP11QChildEvent@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   126: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK9QJSEngine8hasErrorEv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   127: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext19initSetObjectLookupEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   128: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction10setEnabledEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   129: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction10setCheckedEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   130: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QDataStreamlsEi@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   131: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QMetaType10canConvertES_S_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   132: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QWidget12windowHandleEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   133: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction12setSeparatorEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   134: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZrsR11QDataStreamR5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   135: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext17initGetEnumLookupEjPK11QMetaObjectPKcS5_@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   136: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN15QJSManagedValueD1Ev@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   137: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject11qt_metacallEN11QMetaObject4CallEiPPv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   138: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZlsR11QDataStreamRK8QJSValue@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   139: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN9QtPrivate25QMetaTypeInterfaceWrapperI5QListI8QVariantEE8metaTypeE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   140: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND memcpy@GLIBC_2.14 (14)
│ │ │ │ │ │ │ │ │ +   141: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QIconC1ERKS_@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   142: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext23initLoadSingletonLookupEjj@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   143: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Znwm@GLIBCXX_3.4 (10)
│ │ │ │ │ │ │ │ │ +   144: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK10QQuickItem10mapToSceneERK7QPointF@Qt_6 (8)
│ │ │ │ │ │ │ │ │ +   145: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND qt_version_tag@Qt_6.11 (15)
│ │ │ │ │ │ │ │ │ +   146: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND _ITM_deregisterTMCloneTable
│ │ │ │ │ │ │ │ │ +   147: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QAction9isEnabledEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   148: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext15getObjectLookupEjP7QObjectPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   149: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN6QDebugD1Ev@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   150: 0000000000000000     0 FUNC    WEAK   DEFAULT  UND __cxa_finalize@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ +   151: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QQuickItem11ungrabMouseEv@Qt_6 (8)
│ │ │ │ │ │ │ │ │ +   152: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenuC1EP7QWidget@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   153: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPlugin16initializeEngineEP10QQmlEnginePKc@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   154: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QAction10menuObjectEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   155: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z30qt_QMetaEnum_flagDebugOperatorR6QDebugyPK11QMetaObjectPKc@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   156: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN2Qt16staticMetaObjectE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   157: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z23qUnregisterResourceDataiPKhS0_S0_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   158: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine14convertVariantERK8QVariant9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   159: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK4QUrl6schemeEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   160: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QtPrivate14compareStringsE11QStringViewS0_N2Qt15CaseSensitivityE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   161: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __cxa_guard_acquire@CXXABI_1.3 (11)
│ │ │ │ │ │ │ │ │ +   162: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext18initGetValueLookupEjPK11QMetaObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   163: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObjectD2Ev@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   164: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext29setObjectImplicitDestructibleEP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   165: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu11aboutToHideEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   166: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QWidget5winIdEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   167: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND __gmon_start__
│ │ │ │ │ │ │ │ │ +   168: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine15createPrimitiveE9QMetaTypePKv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   169: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Znam@GLIBCXX_3.4 (10)
│ │ │ │ │ │ │ │ │ +   170: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QVariantC1ERKS_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   171: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext29loadScopeObjectPropertyLookupEjPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   172: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK8QJSValue9toVariantEv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   173: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext20lookupResultMetaTypeEj@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   174: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction12setCheckableEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   175: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction7setIconERK5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   176: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine14convertManagedERK15QJSManagedValue9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   177: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __cxa_guard_release@CXXABI_1.3 (11)
│ │ │ │ │ │ │ │ │ +   178: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z5qHash11QStringViewm@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   179: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget4hideEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   180: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject10disconnectEPKS_PKcS1_S3_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   181: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject5eventEP6QEvent@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   182: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget15setMinimumWidthEi@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   183: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN12QQmlPropertyC1EP7QObjectRK7QStringP11QQmlContext@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   184: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z21qRegisterResourceDataiPKhS0_S0_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   185: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QHashSeed10globalSeedEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   186: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN7QAction16staticMetaObjectE@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   187: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext21setInstructionPointerEi@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   188: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK8QVariant8toStringEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   189: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QScreen8geometryEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   190: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject11eventFilterEPS_P6QEvent@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   191: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate30qdeclarativeelement_destructorEP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   192: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject16disconnectNotifyERK11QMetaMethod@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   193: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QMetaObject14normalizedTypeEPKc@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   194: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK10QQuickItem5widthEv@Qt_6 (8)
│ │ │ │ │ │ │ │ │ +   195: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN9QtPrivate25QMetaTypeInterfaceWrapperIbE8metaTypeE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   196: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget12setAttributeEN2Qt15WidgetAttributeEb@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   197: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND strcmp@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ +   198: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext28initSetObjectLookupAsVariantEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   199: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine9convertV2ERK8QJSValue9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   200: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN4QDir9cleanPathERK7QString@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   201: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN22QQmlModuleRegistrationD1Ev@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   202: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZTVN10__cxxabiv120__si_class_type_infoE@CXXABI_1.3 (11)
│ │ │ │ │ │ │ │ │ +   203: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN4QUrlC1Ev@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   204: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext13getEnumLookupEjPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   205: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction13setMenuObjectEP7QObject@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   206: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction7setTextERK7QString@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   207: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPlugin11qt_metacastEPKc@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   208: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN12QQmlPropertyD1Ev@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   209: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN22QQmlModuleRegistrationC1EPKcPFvvE@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   210: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate18AOTCompiledContext4markERK8QVariantPN3QV49MarkStackE@Qt_6_PRIVATE_API (13)
│ │ │ │ │ │ │ │ │ +   211: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QByteArrayC1EPKcx@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   212: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext28initGetObjectLookupAsVariantEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   213: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext32initCallQmlContextPropertyLookupEji@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   214: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QAction11isSeparatorEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   215: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QVariantC1E9QMetaTypePKv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   216: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPlugin16staticMetaObjectE@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   217: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QVariant4dataEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   218: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN9QtPrivate25QMetaTypeInterfaceWrapperIP7QObjectE8metaTypeE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   219: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __memset_chk@GLIBC_2.3.4 (12)
│ │ │ │ │ │ │ │ │ +   220: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QWidget11maximumSizeEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   221: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPluginD2Ev@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   222: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK12QQuickWindow16mouseGrabberItemEv@Qt_6 (8)
│ │ │ │ │ │ │ │ │ +   223: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction7changedEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   224: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN7QObject16staticMetaObjectE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   225: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject11qt_metacastEPKc@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   226: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QActionC1EP7QObject@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   227: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QMetaType8fromNameE14QByteArrayView@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   228: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu9triggeredEP7QAction@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   229: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget12removeActionEP7QAction@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   230: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN9QtPrivate25QMetaTypeInterfaceWrapperI8QVariantE8metaTypeE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   231: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext37initCallObjectPropertyLookupAsVariantEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   232: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QJSValueD1Ev@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   233: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QWindow6screenEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   234: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z17qmlRegisterModulePKcii@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   235: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction10setVisibleEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ +   236: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QMetaType25registerNormalizedTypedefERK10QByteArrayS_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   237: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QStringaSERKS_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ +   238: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget10adjustSizeEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ +   239: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext28callQmlContextPropertyLookupEjPPvi@Qt_6 (2)
│ │ │ │ │ │ │ │ │ +   240: 0000000000014220   531 FUNC    GLOBAL DEFAULT   14 _Z40qml_register_types_org_kde_plasma_extrasv
│ │ │ │ │ │ │ │ │ +   241: 0000000000013f20   295 FUNC    GLOBAL DEFAULT   14 qt_plugin_instance
│ │ │ │ │ │ │ │ │ +   242: 0000000000013f10    13 FUNC    GLOBAL DEFAULT   14 qt_plugin_query_metadata_v2
│ │ │ │ │ │ │ │ │ -    85: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext22initLoadAttachedLookupEjjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -    86: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate18AOTCompiledContext4markEP7QObjectPN3QV49MarkStackE@Qt_6_PRIVATE_API (13)
│ │ │ │ │ │ │ │ │ -    87: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QVariant13moveConstructE9QMetaTypePv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    88: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QMetaObject9classNameEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    89: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext19initGetObjectLookupEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -    90: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QByteArray6appendEc@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    91: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK8QVariant6toBoolEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    92: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK9QMetaType8destructEPv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    93: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QString10startsWithE5QCharN2Qt15CaseSensitivityE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    94: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __cxa_atexit@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ -    95: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK4QUrl4pathE6QFlagsINS_25ComponentFormattingOptionEE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    96: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QQmlPrivate13qmlunregisterENS_16RegistrationTypeEy@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -    97: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QArrayData10deallocateEPS_xx@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -    98: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine13convertStringERK7QString9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -    99: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QIcon9fromThemeERK7QString@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   100: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject13doSetPropertyEPKcRK8QVariantPS2_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   101: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZThn16_N25QQmlEngineExtensionPlugin16initializeEngineEP10QQmlEnginePKc@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   102: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QString6insertEx5QChar@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   103: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QMetaObject16invokeMethodImplEP7QObjectPN9QtPrivate15QSlotObjectBaseEN2Qt14ConnectionTypeExPKPKvPKPKcPKPKNS2_18QMetaTypeInterfaceE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   104: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QJSValueC1ENS_12SpecialValueE@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   105: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext24callObjectPropertyLookupEjP7QObjectPPvi@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   106: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject13connectNotifyERK11QMetaMethod@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   107: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZlsR11QDataStreamRK5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   108: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu10addSectionERK7QString@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   109: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND qt_resourceFeatureZstd@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   110: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext33initLoadScopeObjectPropertyLookupEj@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   111: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext19loadSingletonLookupEjPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   112: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QByteArray11reallocDataExN10QArrayData16AllocationOptionE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   113: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QJSValueC1ERKS_@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   114: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Zls6QDebugRK5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   115: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZTI25QQmlEngineExtensionPlugin@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   116: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject11connectImplEPKS_PPvS1_S3_PN9QtPrivate15QSlotObjectBaseEN2Qt14ConnectionTypeEPKiPK11QMetaObject@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   117: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu5clearEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   118: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext18loadAttachedLookupEjP7QObjectPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   119: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPlugin11qt_metacallEN11QMetaObject4CallEiPPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   120: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND _ITM_registerTMCloneTable
│ │ │ │ │ │ │ │ │ -   121: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZrsR11QDataStreamR8QJSValue@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   122: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN19KAcceleratorManager6manageEP7QWidgetb
│ │ │ │ │ │ │ │ │ -   123: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND memcmp@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ -   124: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject10childEventEP11QChildEvent@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   125: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK9QJSEngine8hasErrorEv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   126: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext19initSetObjectLookupEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   127: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction10setEnabledEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   128: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction10setCheckedEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   129: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN11QDataStreamlsEi@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   130: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QMetaType10canConvertES_S_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   131: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QWidget12windowHandleEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   132: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction12setSeparatorEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   133: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZrsR11QDataStreamR5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   134: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext17initGetEnumLookupEjPK11QMetaObjectPKcS5_@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   135: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN15QJSManagedValueD1Ev@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   136: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject11qt_metacallEN11QMetaObject4CallEiPPv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   137: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZlsR11QDataStreamRK8QJSValue@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   138: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN9QtPrivate25QMetaTypeInterfaceWrapperI5QListI8QVariantEE8metaTypeE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   139: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND memcpy@GLIBC_2.14 (14)
│ │ │ │ │ │ │ │ │ -   140: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QIconC1ERKS_@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   141: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext23initLoadSingletonLookupEjj@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   142: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Znwm@GLIBCXX_3.4 (10)
│ │ │ │ │ │ │ │ │ -   143: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK10QQuickItem10mapToSceneERK7QPointF@Qt_6 (8)
│ │ │ │ │ │ │ │ │ -   144: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND qt_version_tag@Qt_6.11 (15)
│ │ │ │ │ │ │ │ │ -   145: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND _ITM_deregisterTMCloneTable
│ │ │ │ │ │ │ │ │ -   146: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QAction9isEnabledEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   147: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext15getObjectLookupEjP7QObjectPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   148: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN6QDebugD1Ev@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   149: 0000000000000000     0 FUNC    WEAK   DEFAULT  UND __cxa_finalize@GLIBC_2.2.5 (7)
│ │ │ │ │ │ │ │ │ -   150: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN10QQuickItem11ungrabMouseEv@Qt_6 (8)
│ │ │ │ │ │ │ │ │ -   151: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenuC1EP7QWidget@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   152: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN25QQmlEngineExtensionPlugin16initializeEngineEP10QQmlEnginePKc@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   153: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QAction10menuObjectEv@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   154: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z30qt_QMetaEnum_flagDebugOperatorR6QDebugyPK11QMetaObjectPKc@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   155: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN2Qt16staticMetaObjectE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   156: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z23qUnregisterResourceDataiPKhS0_S0_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   157: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine14convertVariantERK8QVariant9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   158: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK4QUrl6schemeEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   159: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QtPrivate14compareStringsE11QStringViewS0_N2Qt15CaseSensitivityE@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   160: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __cxa_guard_acquire@CXXABI_1.3 (11)
│ │ │ │ │ │ │ │ │ -   161: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext18initGetValueLookupEjPK11QMetaObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   162: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObjectD2Ev@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   163: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext29setObjectImplicitDestructibleEP7QObject@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   164: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN5QMenu11aboutToHideEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   165: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK7QWidget5winIdEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   166: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND __gmon_start__
│ │ │ │ │ │ │ │ │ -   167: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine15createPrimitiveE9QMetaTypePKv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   168: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Znam@GLIBCXX_3.4 (10)
│ │ │ │ │ │ │ │ │ -   169: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN8QVariantC1ERKS_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   170: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext29loadScopeObjectPropertyLookupEjPv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   171: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK8QJSValue9toVariantEv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   172: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext20lookupResultMetaTypeEj@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   173: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction12setCheckableEb@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   174: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QAction7setIconERK5QIcon@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   175: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QJSEngine14convertManagedERK15QJSManagedValue9QMetaTypePv@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   176: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __cxa_guard_release@CXXABI_1.3 (11)
│ │ │ │ │ │ │ │ │ -   177: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z5qHash11QStringViewm@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   178: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget4hideEv@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   179: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject10disconnectEPKS_PKcS1_S3_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   180: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QObject5eventEP6QEvent@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   181: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QWidget15setMinimumWidthEi@Qt_6 (6)
│ │ │ │ │ │ │ │ │ -   182: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN12QQmlPropertyC1EP7QObjectRK7QStringP11QQmlContext@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   183: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z21qRegisterResourceDataiPKhS0_S0_@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   184: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QHashSeed10globalSeedEv@Qt_6 (3)
│ │ │ │ │ │ │ │ │ -   185: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZN7QAction16staticMetaObjectE@Qt_6 (5)
│ │ │ │ │ │ │ │ │ -   186: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext21setInstructionPointerEi@Qt_6 (2)
│ │ │ │ │ │ │ │ │ -   187: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK8QVariant8toStringEv@Qt_6 (3)
```
### Notify maintainers

@NixOS/qt-kde

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566873
