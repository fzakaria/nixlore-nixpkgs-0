From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: n2
Date: Tue, 16 Jun 2026 00:08:54 +0000
Message-ID: <532138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532138
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

c93b6b6a17f47955738d79684637d1f334752227

### Introduction

Building **n2** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A n2 && nix-build '<nixpkgs>' -A n2 --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#n2 && nix build nixpkgs#n2 --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A n2)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#n2)
```
### Diffoscope log
```console
--- /nix/store/ksffbvbmshf47fy453n4hfyics4k5s02-n2-0-unstable-2025-11-10
+++ /nix/store/ksffbvbmshf47fy453n4hfyics4k5s02-n2-0-unstable-2025-11-10.check
│   --- /nix/store/ksffbvbmshf47fy453n4hfyics4k5s02-n2-0-unstable-2025-11-10/bin
├── +++ /nix/store/ksffbvbmshf47fy453n4hfyics4k5s02-n2-0-unstable-2025-11-10.check/bin
│ │   --- /nix/store/ksffbvbmshf47fy453n4hfyics4k5s02-n2-0-unstable-2025-11-10/bin/n2
│ ├── +++ /nix/store/ksffbvbmshf47fy453n4hfyics4k5s02-n2-0-unstable-2025-11-10.check/bin/n2
│ │ ├── readelf --wide --file-header {}
│ │ │ @@ -6,15 +6,15 @@
│ │ │    OS/ABI:                            UNIX - System V
│ │ │    ABI Version:                       0
│ │ │    Type:                              DYN (Position-Independent Executable file)
│ │ │    Machine:                           Advanced Micro Devices X86-64
│ │ │    Version:                           0x1
│ │ │    Entry point address:               0x229b0
│ │ │    Start of program headers:          64 (bytes into file)
│ │ │ +  Start of section headers:          1504240 (bytes into file)
│ │ │ -  Start of section headers:          1508384 (bytes into file)
│ │ │    Flags:                             0x0
│ │ │    Size of this header:               64 (bytes)
│ │ │    Size of program headers:           56 (bytes)
│ │ │    Number of program headers:         14
│ │ │    Size of section headers:           64 (bytes)
│ │ │    Number of section headers:         36
│ │ │    Section header string table index: 35
│ │ ├── readelf --wide --program-header {}
│ │ │ @@ -5,25 +5,25 @@
│ │ │  
│ │ │  Program Headers:
│ │ │    Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
│ │ │    PHDR           0x000040 0x0000000000000040 0x0000000000000040 0x000310 0x000310 R   0x8
│ │ │    INTERP         0x000350 0x0000000000000350 0x0000000000000350 0x000053 0x000053 R   0x1
│ │ │        [Requesting program interpreter: /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/ld-linux-x86-64.so.2]
│ │ │    LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x00cf28 0x00cf28 R   0x1000
│ │ │ +  LOAD           0x00d000 0x000000000000d000 0x000000000000d000 0x0fee8d 0x0fee8d R E 0x1000
│ │ │ +  LOAD           0x10c000 0x000000000010c000 0x000000000010c000 0x0255d0 0x0255d0 R   0x1000
│ │ │ +  LOAD           0x131dd0 0x0000000000132dd0 0x0000000000132dd0 0x009f69 0x213f10 RW  0x1000
│ │ │ +  DYNAMIC        0x13a980 0x000000000013b980 0x000000000013b980 0x000220 0x000220 RW  0x8
│ │ │ +  NOTE           0x131590 0x0000000000131590 0x0000000000131590 0x000020 0x000020 R   0x8
│ │ │ +  NOTE           0x1315b0 0x00000000001315b0 0x00000000001315b0 0x000020 0x000020 R   0x4
│ │ │ +  TLS            0x131dd0 0x0000000000132dd0 0x0000000000132dd0 0x000a70 0x000ac8 R   0x8
│ │ │ +  GNU_PROPERTY   0x131590 0x0000000000131590 0x0000000000131590 0x000020 0x000020 R   0x8
│ │ │ +  GNU_EH_FRAME   0x1173c4 0x00000000001173c4 0x00000000001173c4 0x003ba4 0x003ba4 R   0x4
│ │ │ -  LOAD           0x00d000 0x000000000000d000 0x000000000000d000 0x0ff10d 0x0ff10d R E 0x1000
│ │ │ -  LOAD           0x10d000 0x000000000010d000 0x000000000010d000 0x0255f8 0x0255f8 R   0x1000
│ │ │ -  LOAD           0x132dd0 0x0000000000133dd0 0x0000000000133dd0 0x009f69 0x053f10 RW  0x1000
│ │ │ -  DYNAMIC        0x13b980 0x000000000013c980 0x000000000013c980 0x000220 0x000220 RW  0x8
│ │ │ -  NOTE           0x1325b8 0x00000000001325b8 0x00000000001325b8 0x000020 0x000020 R   0x8
│ │ │ -  NOTE           0x1325d8 0x00000000001325d8 0x00000000001325d8 0x000020 0x000020 R   0x4
│ │ │ -  TLS            0x132dd0 0x0000000000133dd0 0x0000000000133dd0 0x000a70 0x000ac8 R   0x8
│ │ │ -  GNU_PROPERTY   0x1325b8 0x00000000001325b8 0x00000000001325b8 0x000020 0x000020 R   0x8
│ │ │ -  GNU_EH_FRAME   0x1183c4 0x00000000001183c4 0x00000000001183c4 0x003bac 0x003bac R   0x4
│ │ │    GNU_STACK      0x000000 0x0000000000000000 0x0000000000000000 0x000000 0x000000 RW  0x10
│ │ │ +  GNU_RELRO      0x131dd0 0x0000000000132dd0 0x0000000000132dd0 0x009230 0x009230 R   0x1
│ │ │ -  GNU_RELRO      0x132dd0 0x0000000000133dd0 0x0000000000133dd0 0x009230 0x009230 R   0x1
│ │ │  
│ │ │   Section to Segment mapping:
│ │ │    Segment Sections...
│ │ │     00     
│ │ │     01     .interp 
│ │ │     02     .interp .hash .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rela.dyn .rela.plt 
│ │ │     03     .init .plt .plt.got .text .fini
│ │ ├── readelf --wide --sections {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │ +There are 36 section headers, starting at offset 0x16f3f0:
│ │ │ -There are 36 section headers, starting at offset 0x170420:
│ │ │  
│ │ │  Section Headers:
│ │ │    [Nr] Name              Type            Address          Off    Size   ES Flg Lk Inf Al
│ │ │    [ 0]                   NULL            0000000000000000 000000 000000 00      0   0  0
│ │ │    [ 1] .interp           PROGBITS        0000000000000350 000350 000053 00   A  0   0  1
│ │ │    [ 2] .hash             HASH            00000000000003a8 0003a8 0005c4 04   A  4   0  8
│ │ │    [ 3] .gnu.hash         GNU_HASH        0000000000000970 000970 0000f8 00   A  4   0  8
│ │ │ @@ -11,35 +11,35 @@
│ │ │    [ 6] .gnu.version      VERSYM          0000000000001f00 001f00 000100 02   A  4   0  2
│ │ │    [ 7] .gnu.version_r    VERNEED         0000000000002000 002000 000170 00   A  5   2  8
│ │ │    [ 8] .rela.dyn         RELA            0000000000002170 002170 00aad0 18   A  4   0  8
│ │ │    [ 9] .rela.plt         RELA            000000000000cc40 00cc40 0002e8 18  AI  4  28  8
│ │ │    [10] .init             PROGBITS        000000000000d000 00d000 00001b 00  AX  0   0  4
│ │ │    [11] .plt              PROGBITS        000000000000d020 00d020 000200 10  AX  0   0 16
│ │ │    [12] .plt.got          PROGBITS        000000000000d220 00d220 0000a8 08  AX  0   0  8
│ │ │ +  [13] .text             PROGBITS        000000000000d300 00d300 0feb80 00  AX  0   0 64
│ │ │ +  [14] .fini             PROGBITS        000000000010be80 10be80 00000d 00  AX  0   0  4
│ │ │ +  [15] .rodata           PROGBITS        000000000010c000 10c000 00b3a0 00   A  0   0 32
│ │ │ +  [16] .debug_gdb_scripts PROGBITS        00000000001173a0 1173a0 000022 01 AMS  0   0  1
│ │ │ +  [17] .eh_frame_hdr     PROGBITS        00000000001173c4 1173c4 003ba4 00   A  0   0  4
│ │ │ +  [18] .eh_frame         PROGBITS        000000000011af68 11af68 013578 00   A  0   0  8
│ │ │ +  [19] .gcc_except_table PROGBITS        000000000012e4e0 12e4e0 0030ac 00   A  0   0  4
│ │ │ +  [20] .note.gnu.property NOTE            0000000000131590 131590 000020 00   A  0   0  8
│ │ │ +  [21] .note.ABI-tag     NOTE            00000000001315b0 1315b0 000020 00   A  0   0  4
│ │ │ +  [22] .tdata            PROGBITS        0000000000132dd0 131dd0 000a70 00 WAT  0   0  8
│ │ │ +  [23] .tbss             NOBITS          0000000000133840 132840 000058 00 WAT  0   0  8
│ │ │ +  [24] .init_array       INIT_ARRAY      0000000000133840 132840 000018 08 WAo  0   0  8
│ │ │ +  [25] .fini_array       FINI_ARRAY      0000000000133858 132858 000008 08  WA  0   0  8
│ │ │ +  [26] .data.rel.ro      PROGBITS        0000000000133860 132860 008120 00  WA  0   0 32
│ │ │ +  [27] .dynamic          DYNAMIC         000000000013b980 13a980 000220 10  WA  5   0  8
│ │ │ +  [28] .got              PROGBITS        000000000013bba0 13aba0 000458 08  WA  0   0  8
│ │ │ +  [29] .data             PROGBITS        000000000013c000 13b000 000d39 00  WA  0   0 32
│ │ │ +  [30] .bss              NOBITS          000000000013cd40 13bd39 209fa0 00  WA  0   0 64
│ │ │ +  [31] .comment          PROGBITS        0000000000000000 13bd39 00005c 01  MS  0   0  1
│ │ │ +  [32] .dep-v0           PROGBITS        0000000000000000 13bd95 0000f4 00      0   0  1
│ │ │ +  [33] .symtab           SYMTAB          0000000000000000 13be90 00f498 18     34 2346  8
│ │ │ +  [34] .strtab           STRTAB          0000000000000000 14b328 023f81 00      0   0  1
│ │ │ +  [35] .shstrtab         STRTAB          0000000000000000 16f2a9 000145 00      0   0  1
│ │ │ -  [13] .text             PROGBITS        000000000000d300 00d300 0fee00 00  AX  0   0 64
│ │ │ -  [14] .fini             PROGBITS        000000000010c100 10c100 00000d 00  AX  0   0  4
│ │ │ -  [15] .rodata           PROGBITS        000000000010d000 10d000 00b3a0 00   A  0   0 32
│ │ │ -  [16] .debug_gdb_scripts PROGBITS        00000000001183a0 1183a0 000022 01 AMS  0   0  1
│ │ │ -  [17] .eh_frame_hdr     PROGBITS        00000000001183c4 1183c4 003bac 00   A  0   0  4
│ │ │ -  [18] .eh_frame         PROGBITS        000000000011bf70 11bf70 013598 00   A  0   0  8
│ │ │ -  [19] .gcc_except_table PROGBITS        000000000012f508 12f508 0030ac 00   A  0   0  4
│ │ │ -  [20] .note.gnu.property NOTE            00000000001325b8 1325b8 000020 00   A  0   0  8
│ │ │ -  [21] .note.ABI-tag     NOTE            00000000001325d8 1325d8 000020 00   A  0   0  4
│ │ │ -  [22] .tdata            PROGBITS        0000000000133dd0 132dd0 000a70 00 WAT  0   0  8
│ │ │ -  [23] .tbss             NOBITS          0000000000134840 133840 000058 00 WAT  0   0  8
│ │ │ -  [24] .init_array       INIT_ARRAY      0000000000134840 133840 000018 08 WAo  0   0  8
│ │ │ -  [25] .fini_array       FINI_ARRAY      0000000000134858 133858 000008 08  WA  0   0  8
│ │ │ -  [26] .data.rel.ro      PROGBITS        0000000000134860 133860 008120 00  WA  0   0 32
│ │ │ -  [27] .dynamic          DYNAMIC         000000000013c980 13b980 000220 10  WA  5   0  8
│ │ │ -  [28] .got              PROGBITS        000000000013cba0 13bba0 000458 08  WA  0   0  8
│ │ │ -  [29] .data             PROGBITS        000000000013d000 13c000 000d39 00  WA  0   0 32
│ │ │ -  [30] .bss              NOBITS          000000000013dd40 13cd39 049fa0 00  WA  0   0 64
│ │ │ -  [31] .comment          PROGBITS        0000000000000000 13cd39 00005c 01  MS  0   0  1
│ │ │ -  [32] .dep-v0           PROGBITS        0000000000000000 13cd95 0000f4 00      0   0  1
│ │ │ -  [33] .symtab           SYMTAB          0000000000000000 13ce90 00f4b0 18     34 2347  8
│ │ │ -  [34] .strtab           STRTAB          0000000000000000 14c340 023f98 00      0   0  1
│ │ │ -  [35] .shstrtab         STRTAB          0000000000000000 1702d8 000145 00      0   0  1
│ │ │  Key to Flags:
│ │ │    W (write), A (alloc), X (execute), M (merge), S (strings), I (info),
│ │ │    L (link order), O (extra OS processing required), G (group), T (TLS),
│ │ │    C (compressed), x (unknown), o (OS specific), E (exclude),
│ │ │    D (mbind), l (large), p (processor specific)
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -126,82 +126,82 @@
│ │ │     122: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND pthread_join@GLIBC_2.34 (4)
│ │ │     123: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND sysconf@GLIBC_2.2.5 (2)
│ │ │     124: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND pthread_key_create@GLIBC_2.34 (4)
│ │ │     125: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND syscall@GLIBC_2.2.5 (2)
│ │ │     126: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND memmove@GLIBC_2.2.5 (2)
│ │ │     127: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __errno_location@GLIBC_2.2.5 (2)
│ │ │  
│ │ │ +Symbol table '.symtab' contains 2609 entries:
│ │ │ -Symbol table '.symtab' contains 2610 entries:
│ │ │     Num:    Value          Size Type    Bind   Vis      Ndx Name
│ │ │       0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND
```
truncated, but it seems like `jemalloc` stuff is the culprit here.

### Notify maintainers

@fgaz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532138
