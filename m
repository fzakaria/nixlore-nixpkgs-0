From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: kdePackages.plasma-pa
Date: Fri, 25 Sep 2026 14:27:58 +0000
Message-ID: <566869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566869
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

4975466d324710c576dc11ad614684e6bd8cad8e

### Introduction

Building **kdePackages.plasma-pa** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A kdePackages.plasma-pa && nix-build '<nixpkgs>' -A kdePackages.plasma-pa --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#kdePackages.plasma-pa && nix build nixpkgs#kdePackages.plasma-pa --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A kdePackages.plasma-pa)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#kdePackages.plasma-pa)
```
### Diffoscope log
```console
--- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5
+++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/
│   --- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5/lib
├── +++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/lib
│ │   --- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5/lib/qt-6
│ ├── +++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/lib/qt-6
│ │ │   --- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5/lib/qt-6/plugins
│ │ ├── +++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/lib/qt-6/plugins
│ │ │ │   --- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5/lib/qt-6/plugins/plasma
│ │ │ ├── +++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/lib/qt-6/plugins/plasma
│ │ │ │ │   --- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5/lib/qt-6/plugins/plasma/applets
│ │ │ │ ├── +++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/lib/qt-6/plugins/plasma/applets
│ │ │ │ │ │   --- /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5/lib/qt-6/plugins/plasma/applets/org.kde.plasma.volume.so
│ │ │ │ │ ├── +++ /nix/store/apwnjrgi5x1r3xpmsl6cmay31j4ahis9-plasma-pa-6.7.5.check/lib/qt-6/plugins/plasma/applets/org.kde.plasma.volume.so
│ │ │ │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ │ │ │ │ ├── readelf --wide --file-header {}
│ │ │ │ │ │ │ @@ -6,15 +6,15 @@
│ │ │ │ │ │ │    OS/ABI:                            UNIX - System V
│ │ │ │ │ │ │    ABI Version:                       0
│ │ │ │ │ │ │    Type:                              DYN (Shared object file)
│ │ │ │ │ │ │    Machine:                           Advanced Micro Devices X86-64
│ │ │ │ │ │ │    Version:                           0x1
│ │ │ │ │ │ │    Entry point address:               0x0
│ │ │ │ │ │ │    Start of program headers:          64 (bytes into file)
│ │ │ │ │ │ │ +  Start of section headers:          721888 (bytes into file)
│ │ │ │ │ │ │ -  Start of section headers:          724880 (bytes into file)
│ │ │ │ │ │ │    Flags:                             0x0
│ │ │ │ │ │ │    Size of this header:               64 (bytes)
│ │ │ │ │ │ │    Size of program headers:           56 (bytes)
│ │ │ │ │ │ │    Number of program headers:         12
│ │ │ │ │ │ │    Size of section headers:           64 (bytes)
│ │ │ │ │ │ │    Number of section headers:         32
│ │ │ │ │ │ │    Section header string table index: 31
│ │ │ │ │ │ ├── readelf --wide --program-header {}
│ │ │ │ │ │ │ @@ -1,26 +1,26 @@
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  Elf file type is DYN (Shared object file)
│ │ │ │ │ │ │  Entry point 0x0
│ │ │ │ │ │ │  There are 12 program headers, starting at offset 64
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  Program Headers:
│ │ │ │ │ │ │    Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
│ │ │ │ │ │ │ +  LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x009b90 0x009b90 R   0x1000
│ │ │ │ │ │ │ +  LOAD           0x00a000 0x000000000000a000 0x000000000000a000 0x00f0f5 0x00f0f5 R E 0x1000
│ │ │ │ │ │ │ +  LOAD           0x01a000 0x000000000001a000 0x000000000001a000 0x03b2d0 0x03b2d0 R   0x1000
│ │ │ │ │ │ │ +  LOAD           0x0558a8 0x00000000000568a8 0x00000000000568a8 0x002878 0x003118 RW  0x1000
│ │ │ │ │ │ │ -  LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x009c68 0x009c68 R   0x1000
│ │ │ │ │ │ │ -  LOAD           0x00a000 0x000000000000a000 0x000000000000a000 0x00f215 0x00f215 R E 0x1000
│ │ │ │ │ │ │ -  LOAD           0x01a000 0x000000000001a000 0x000000000001a000 0x03b410 0x03b410 R   0x1000
│ │ │ │ │ │ │ -  LOAD           0x055828 0x0000000000056828 0x0000000000056828 0x0028f8 0x003198 RW  0x1000
│ │ │ │ │ │ │    DYNAMIC        0x057a38 0x0000000000058a38 0x0000000000058a38 0x000300 0x000300 RW  0x8
│ │ │ │ │ │ │    NOTE           0x0002e0 0x00000000000002e0 0x00000000000002e0 0x001a60 0x001a60 R   0x8
│ │ │ │ │ │ │    NOTE           0x001d40 0x0000000000001d40 0x0000000000001d40 0x000024 0x000024 R   0x4
│ │ │ │ │ │ │ +  NOTE           0x0552a0 0x00000000000552a0 0x00000000000552a0 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ +  GNU_PROPERTY   0x0552a0 0x00000000000552a0 0x00000000000552a0 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ +  GNU_EH_FRAME   0x0510d0 0x00000000000510d0 0x00000000000510d0 0x000efc 0x000efc R   0x4
│ │ │ │ │ │ │ -  NOTE           0x0553e0 0x00000000000553e0 0x00000000000553e0 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ -  GNU_PROPERTY   0x0553e0 0x00000000000553e0 0x00000000000553e0 0x000030 0x000030 R   0x8
│ │ │ │ │ │ │ -  GNU_EH_FRAME   0x051170 0x0000000000051170 0x0000000000051170 0x000f24 0x000f24 R   0x4
│ │ │ │ │ │ │    GNU_STACK      0x000000 0x0000000000000000 0x0000000000000000 0x000000 0x000000 RW  0x10
│ │ │ │ │ │ │ +  GNU_RELRO      0x0558a8 0x00000000000568a8 0x00000000000568a8 0x002758 0x002758 R   0x1
│ │ │ │ │ │ │ -  GNU_RELRO      0x055828 0x0000000000056828 0x0000000000056828 0x0027d8 0x0027d8 R   0x1
│ │ │ │ │ │ │  
│ │ │ │ │ │ │   Section to Segment mapping:
│ │ │ │ │ │ │    Segment Sections...
│ │ │ │ │ │ │     00     .note.qt.metadata .note.gnu.build-id .hash .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rela.dyn .rela.plt 
│ │ │ │ │ │ │     01     .init .plt .plt.got .text .fini 
│ │ │ │ │ │ │     02     .rodata .eh_frame_hdr .eh_frame .note.gnu.property 
│ │ │ │ │ │ │     03     .init_array .fini_array .data.rel.ro .dynamic .got .data .qtversion .bss
│ │ │ │ │ │ ├── readelf --wide --sections {}
│ │ │ │ │ │ │ @@ -1,41 +1,41 @@
│ │ │ │ │ │ │ +There are 32 section headers, starting at offset 0xb03e0:
│ │ │ │ │ │ │ -There are 32 section headers, starting at offset 0xb0f90:
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  Section Headers:
│ │ │ │ │ │ │    [Nr] Name              Type            Address          Off    Size   ES Flg Lk Inf Al
│ │ │ │ │ │ │    [ 0]                   NULL            0000000000000000 000000 000000 00      0   0  0
│ │ │ │ │ │ │    [ 1] .note.qt.metadata NOTE            00000000000002e0 0002e0 001a60 00   A  0   0  8
│ │ │ │ │ │ │    [ 2] .note.gnu.build-id NOTE            0000000000001d40 001d40 000024 00   A  0   0  4
│ │ │ │ │ │ │    [ 3] .hash             HASH            0000000000001d68 001d68 00034c 04   A  5   0  8
│ │ │ │ │ │ │    [ 4] .gnu.hash         GNU_HASH        00000000000020b8 0020b8 000030 00   A  5   0  8
│ │ │ │ │ │ │    [ 5] .dynsym           DYNSYM          00000000000020e8 0020e8 000a80 18   A  6   1  8
│ │ │ │ │ │ │    [ 6] .dynstr           STRTAB          0000000000002b68 002b68 0016a8 00   A  0   0  1
│ │ │ │ │ │ │    [ 7] .gnu.version      VERSYM          0000000000004210 004210 0000e0 02   A  5   0  2
│ │ │ │ │ │ │    [ 8] .gnu.version_r    VERNEED         00000000000042f0 0042f0 0000e0 00   A  6   4  8
│ │ │ │ │ │ │ +  [ 9] .rela.dyn         RELA            00000000000043d0 0043d0 0050e8 18   A  5   0  8
│ │ │ │ │ │ │ +  [10] .rela.plt         RELA            00000000000094b8 0094b8 0006d8 18  AI  5  24  8
│ │ │ │ │ │ │ -  [ 9] .rela.dyn         RELA            00000000000043d0 0043d0 0051c0 18   A  5   0  8
│ │ │ │ │ │ │ -  [10] .rela.plt         RELA            0000000000009590 009590 0006d8 18  AI  5  24  8
│ │ │ │ │ │ │    [11] .init             PROGBITS        000000000000a000 00a000 00001b 00  AX  0   0  4
│ │ │ │ │ │ │    [12] .plt              PROGBITS        000000000000a020 00a020 0004a0 10  AX  0   0 16
│ │ │ │ │ │ │    [13] .plt.got          PROGBITS        000000000000a4c0 00a4c0 000008 08  AX  0   0  8
│ │ │ │ │ │ │ +  [14] .text             PROGBITS        000000000000a4e0 00a4e0 00ec05 00  AX  0   0 32
│ │ │ │ │ │ │ +  [15] .fini             PROGBITS        00000000000190e8 0190e8 00000d 00  AX  0   0  4
│ │ │ │ │ │ │ +  [16] .rodata           PROGBITS        000000000001a000 01a000 0370cd 00   A  0   0 32
│ │ │ │ │ │ │ +  [17] .eh_frame_hdr     PROGBITS        00000000000510d0 0510d0 000efc 00   A  0   0  4
│ │ │ │ │ │ │ +  [18] .eh_frame         PROGBITS        0000000000051fd0 051fd0 0032cc 00   A  0   0  8
│ │ │ │ │ │ │ +  [19] .note.gnu.property NOTE            00000000000552a0 0552a0 000030 00   A  0   0  8
│ │ │ │ │ │ │ +  [20] .init_array       INIT_ARRAY      00000000000568a8 0558a8 000030 08  WA  0   0  8
│ │ │ │ │ │ │ +  [21] .fini_array       FINI_ARRAY      00000000000568d8 0558d8 000008 08  WA  0   0  8
│ │ │ │ │ │ │ +  [22] .data.rel.ro      PROGBITS        00000000000568e0 0558e0 002158 00  WA  0   0 32
│ │ │ │ │ │ │ -  [14] .text             PROGBITS        000000000000a4e0 00a4e0 00ed25 00  AX  0   0 32
│ │ │ │ │ │ │ -  [15] .fini             PROGBITS        0000000000019208 019208 00000d 00  AX  0   0  4
│ │ │ │ │ │ │ -  [16] .rodata           PROGBITS        000000000001a000 01a000 03716d 00   A  0   0 32
│ │ │ │ │ │ │ -  [17] .eh_frame_hdr     PROGBITS        0000000000051170 051170 000f24 00   A  0   0  4
│ │ │ │ │ │ │ -  [18] .eh_frame         PROGBITS        0000000000052098 052098 003344 00   A  0   0  8
│ │ │ │ │ │ │ -  [19] .note.gnu.property NOTE            00000000000553e0 0553e0 000030 00   A  0   0  8
│ │ │ │ │ │ │ -  [20] .init_array       INIT_ARRAY      0000000000056828 055828 000030 08  WA  0   0  8
│ │ │ │ │ │ │ -  [21] .fini_array       FINI_ARRAY      0000000000056858 055858 000008 08  WA  0   0  8
│ │ │ │ │ │ │ -  [22] .data.rel.ro      PROGBITS        0000000000056860 055860 0021d8 00  WA  0   0 32
│ │ │ │ │ │ │    [23] .dynamic          DYNAMIC         0000000000058a38 057a38 000300 10  WA  6   0  8
│ │ │ │ │ │ │    [24] .got              PROGBITS        0000000000058d38 057d38 0002c8 08  WA  0   0  8
│ │ │ │ │ │ │    [25] .data             PROGBITS        0000000000059000 058000 000110 00  WA  0   0 32
│ │ │ │ │ │ │    [26] .qtversion        PROGBITS        0000000000059110 058110 000010 00  WA  0   0 16
│ │ │ │ │ │ │    [27] .bss              NOBITS          0000000000059120 058120 0008a0 00  WA  0   0 16
│ │ │ │ │ │ │    [28] .comment          PROGBITS        0000000000000000 058120 000012 01  MS  0   0  1
│ │ │ │ │ │ │ +  [29] .symtab           SYMTAB          0000000000000000 058138 00b3b8 18     30 1806  8
│ │ │ │ │ │ │ +  [30] .strtab           STRTAB          0000000000000000 0634f0 04cdc5 00      0   0  1
│ │ │ │ │ │ │ +  [31] .shstrtab         STRTAB          0000000000000000 0b02b5 000125 00      0   0  1
│ │ │ │ │ │ │ -  [29] .symtab           SYMTAB          0000000000000000 058138 00b520 18     30 1821  8
│ │ │ │ │ │ │ -  [30] .strtab           STRTAB          0000000000000000 063658 04d810 00      0   0  1
│ │ │ │ │ │ │ -  [31] .shstrtab         STRTAB          0000000000000000 0b0e68 000125 00      0   0  1
│ │ │ │ │ │ │  Key to Flags:
│ │ │ │ │ │ │    W (write), A (alloc), X (execute), M (merge), S (strings), I (info),
│ │ │ │ │ │ │    L (link order), O (extra OS processing required), G (group), T (TLS),
│ │ │ │ │ │ │    C (compressed), x (unknown), o (OS specific), E (exclude),
│ │ │ │ │ │ │    D (mbind), l (large), p (processor specific)
│ │ │ │ │ │ ├── readelf --wide --symbols {}
│ │ │ │ │ │ │ @@ -107,105 +107,105 @@
│ │ │ │ │ │ │     103: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN9QMetaType8fromNameE14QByteArrayView@Qt_6 (3)
│ │ │ │ │ │ │     104: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  UND _ZTI14KPluginFactory
│ │ │ │ │ │ │     105: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext37initCallObjectPropertyLookupAsVariantEjP7QObject@Qt_6 (2)
│ │ │ │ │ │ │     106: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _Z17qmlRegisterModulePKcii@Qt_6 (2)
│ │ │ │ │ │ │     107: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZN7QStringaSERKS_@Qt_6 (3)
│ │ │ │ │ │ │     108: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _ZNK11QQmlPrivate18AOTCompiledContext28callQmlContextPropertyLookupEjPPvi@Qt_6 (2)
│ │ │ │ │ │ │     109: 000000000000a720    46 FUNC    GLOBAL DEFAULT   14 _Z54qml_register_types_plasma_applet_org_kde_plasma_volumev
│ │ │ │ │ │ │ +   110: 0000000000018d00   295 FUNC    GLOBAL DEFAULT   14 qt_plugin_instance
│ │ │ │ │ │ │ +   111: 0000000000018cf0    13 FUNC    GLOBAL DEFAULT   14 qt_plugin_query_metadata_v2
│ │ │ │ │ │ │ -   110: 0000000000018e20   295 FUNC    GLOBAL DEFAULT   14 qt_plugin_instance
│ │ │ │ │ │ │ -   111: 0000000000018e10    13 FUNC    GLOBAL DEFAULT   14 qt_plugin_query_metadata_v2
│ │ │ │ │ │ │  
│ │ │ │ │ │ │ +Symbol table '.symtab' contains 1917 entries:
│ │ │ │ │ │ │ -Symbol table '.symtab' contains 1932 entries:
│ │ │ │ │ │ │     Num:    Value          Size Type    Bind   Vis      Ndx Name
│ │ │ │ │ │ │       0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND 
│ │ │ │ │ │ │       1: 00000000000002e0  6752 OBJECT  LOCAL  DEFAULT    1 _ZZ27qt_plugin_query_metadata_v2E2md
│ │ │ │ │ │ │       2: 00000000000599a0     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZ18qt_plugin_instanceE9_instance
│ │ │ │ │ │ │       3: 00000000000599b0    16 OBJECT  LOCAL  DEFAULT   27 _ZZ18qt_plugin_instanceE9_instance
│ │ │ │ │ │ │ +     4: 0000000000051000   100 OBJECT  LOCAL  DEFAULT   16 _ZN28org_kde_plasma_volume_Plugin32qt_staticMetaObjectStaticContentIN12_GLOBAL__N_147qt_meta_tag_ZN28org_kde_plasma_volume_PluginE_tEEE
│ │ │ │ │ │ │ +     5: 0000000000050f80   104 OBJECT  LOCAL  DEFAULT   16 _ZN35org_kde_plasma_volume_PluginFactory32qt_staticMetaObjectStaticContentIN12_GLOBAL__N_154qt_meta_tag_ZN35org_kde_plasma_volume_PluginFactoryE_tEEE
│ │ │ │ │ │ │ +     6: 0000000000057f50     8 OBJECT  LOCAL  DEFAULT   22 _ZN35org_kde_plasma_volume_PluginFactory36qt_staticMetaObjectRelocatingContentIN12_GLOBAL__N_154qt_meta_tag_ZN35org_kde_plasma_volume_PluginFactoryE_tEEE
│ │ │ │ │ │ │ +     7: 0000000000057f58     8 OBJECT  LOCAL  DEFAULT   22 _ZN28org_kde_plasma_volume_Plugin36qt_staticMetaObjectRelocatingContentIN12_GLOBAL__N_147qt_meta_tag_ZN28org_kde_plasma_volume_PluginE_tEEE
│ │ │ │ │ │ │ -     4: 00000000000510a0   100 OBJECT  LOCAL  DEFAULT   16 _ZN28org_kde_plasma_volume_Plugin32qt_staticMetaObjectStaticContentIN12_GLOBAL__N_147qt_meta_tag_ZN28org_kde_plasma_volume_PluginE_tEEE
│ │ │ │ │ │ │ -     5: 0000000000051020   104 OBJECT  LOCAL  DEFAULT   16 _ZN35org_kde_plasma_volume_PluginFactory32qt_staticMetaObjectStaticContentIN12_GLOBAL__N_154qt_meta_tag_ZN35org_kde_plasma_volume_PluginFactoryE_tEEE
│ │ │ │ │ │ │ -     6: 0000000000057f30     8 OBJECT  LOCAL  DEFAULT   22 _ZN35org_kde_plasma_volume_PluginFactory36qt_staticMetaObjectRelocatingContentIN12_GLOBAL__N_154qt_meta_tag_ZN35org_kde_plasma_volume_PluginFactoryE_tEEE
│ │ │ │ │ │ │ -     7: 0000000000057f38     8 OBJECT  LOCAL  DEFAULT   22 _ZN28org_kde_plasma_volume_Plugin36qt_staticMetaObjectRelocatingContentIN12_GLOBAL__N_147qt_meta_tag_ZN28org_kde_plasma_volume_PluginE_tEEE
│ │ │ │ │ │ │       8: 000000000000a800   319 FUNC    LOCAL  DEFAULT   14 _ZN14QtGlobalStatic6HolderIN12_GLOBAL__N_112_GLOBAL__N_118Q_QGS_unitRegistryEED2Ev
│ │ │ │ │ │ │       9: 000000000000ba50   981 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_18Registry16lookupCachedUnitERK4QUrl
│ │ │ │ │ │ │      10: 0000000000059138     1 OBJECT  LOCAL  DEFAULT   27 _ZN14QtGlobalStatic6HolderIN12_GLOBAL__N_112_GLOBAL__N_118Q_QGS_unitRegistryEE5guardE
│ │ │ │ │ │ │      11: 000000000000a800   319 FUNC    LOCAL  DEFAULT   14 _ZN14QtGlobalStatic6HolderIN12_GLOBAL__N_112_GLOBAL__N_118Q_QGS_unitRegistryEED1Ev
│ │ │ │ │ │ │      12: 000000000000a950  1249 FUNC    LOCAL  DEFAULT   14 _ZN5QHashI7QStringPKN11QQmlPrivate13CachedQmlUnitEE14emplace_helperIJS4_EEENS5_8iteratorEOS0_DpOT_.isra.0
│ │ │ │ │ │ │      13: 000000000000ae40  1774 FUNC    LOCAL  DEFAULT   14 _ZN5QHashI7QStringPKN11QQmlPrivate13CachedQmlUnitEE7emplaceIJS4_EEENS5_8iteratorEOS0_DpOT_.isra.0
│ │ │ │ │ │ │      14: 000000000000b530  1161 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_18RegistryC2Ev.constprop.0
│ │ │ │ │ │ │      15: 0000000000059148     8 OBJECT  LOCAL  DEFAULT   27 _ZZN13QGlobalStaticIN14QtGlobalStatic6HolderIN12_GLOBAL__N_112_GLOBAL__N_118Q_QGS_unitRegistryEEEE8instanceEvE6holder
│ │ │ │ │ │ │ +    16: 0000000000058060    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_DeviceListItem_qmlL4unitE
│ │ │ │ │ │ │ +    17: 0000000000058040    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qmlL4unitE
│ │ │ │ │ │ │ +    18: 0000000000058020    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode63_qt_qml_plasma_applet_org_kde_plasma_volume_SmallToolButton_qmlL4unitE
│ │ │ │ │ │ │ +    19: 0000000000058000    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_StreamListItem_qmlL4unitE
│ │ │ │ │ │ │ +    20: 0000000000057fe0    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qmlL4unitE
│ │ │ │ │ │ │ +    21: 0000000000057fc0    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qmlL4unitE
│ │ │ │ │ │ │ +    22: 0000000000057fa0    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qmlL4unitE
│ │ │ │ │ │ │ +    23: 0000000000057f80    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qmlL4unitE
│ │ │ │ │ │ │ +    24: 0000000000057f60    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode57_qt_qml_plasma_applet_org_kde_plasma_volume_KDEDProxy_qmlL4unitE
│ │ │ │ │ │ │ -    16: 0000000000058040    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_DeviceListItem_qmlL4unitE
│ │ │ │ │ │ │ -    17: 0000000000058020    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qmlL4unitE
│ │ │ │ │ │ │ -    18: 0000000000058000    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode63_qt_qml_plasma_applet_org_kde_plasma_volume_SmallToolButton_qmlL4unitE
│ │ │ │ │ │ │ -    19: 0000000000057fe0    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_StreamListItem_qmlL4unitE
│ │ │ │ │ │ │ -    20: 0000000000057fc0    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qmlL4unitE
│ │ │ │ │ │ │ -    21: 0000000000057fa0    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qmlL4unitE
│ │ │ │ │ │ │ -    22: 0000000000057f80    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qmlL4unitE
│ │ │ │ │ │ │ -    23: 0000000000057f60    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qmlL4unitE
│ │ │ │ │ │ │ -    24: 0000000000057f40    24 OBJECT  LOCAL  DEFAULT   22 _ZN21QmlCacheGeneratedCode57_qt_qml_plasma_applet_org_kde_plasma_volume_KDEDProxy_qmlL4unitE
│ │ │ │ │ │ │      25: 0000000000059140     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZN13QGlobalStaticIN14QtGlobalStatic6HolderIN12_GLOBAL__N_112_GLOBAL__N_118Q_QGS_unitRegistryEEEE8instanceEvE6holder
│ │ │ │ │ │ │      26: 000000000000a4e0    10 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_18Registry16lookupCachedUnitERK4QUrl.cold
│ │ │ │ │ │ │      27: 000000000000a570   112 FUNC    LOCAL  DEFAULT   14 _GLOBAL__sub_I_org.kde.plasma.volume_qmlcache_loader.cpp
│ │ │ │ │ │ │      28: 000000000000a4f0    57 FUNC    LOCAL  DEFAULT   14 _GLOBAL__sub_I_org.kde.plasma.volume_qmltyperegistrations.cpp
│ │ │ │ │ │ │      29: 0000000000059128     8 OBJECT  LOCAL  DEFAULT   27 _ZL42plasmaappletorgkdeplasmavolumeRegistration
│ │ │ │ │ │ │      30: 000000000000a750    31 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD2Ev
│ │ │ │ │ │ │      31: 000000000001a1a0   463 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_data
│ │ │ │ │ │ │      32: 000000000001a120   118 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_name
│ │ │ │ │ │ │      33: 000000000001a040   220 OBJECT  LOCAL  DEFAULT   16 _ZL18qt_resource_struct
│ │ │ │ │ │ │      34: 000000000000a750    31 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD1Ev
│ │ │ │ │ │ │      35: 000000000000a530    62 FUNC    LOCAL  DEFAULT   14 _GLOBAL__sub_I_qrc_qmake_plasma_applet_org_kde_plasma_volume.cpp
│ │ │ │ │ │ │      36: 0000000000059130     1 OBJECT  LOCAL  DEFAULT   27 _ZN12_GLOBAL__N_1L5dummyE
│ │ │ │ │ │ │ +    37: 0000000000018b30    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD2Ev
│ │ │ │ │ │ │ +    38: 000000000004aa40 24918 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_data
│ │ │ │ │ │ │ +    39: 000000000004a860   460 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_name
│ │ │ │ │ │ │ +    40: 000000000004a6c0   396 OBJECT  LOCAL  DEFAULT   16 _ZL18qt_resource_struct
│ │ │ │ │ │ │ +    41: 0000000000018b30    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD1Ev
│ │ │ │ │ │ │ -    37: 0000000000018c50    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD2Ev
│ │ │ │ │ │ │ -    38: 000000000004aae0 24918 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_data
│ │ │ │ │ │ │ -    39: 000000000004a900   460 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_name
│ │ │ │ │ │ │ -    40: 000000000004a760   396 OBJECT  LOCAL  DEFAULT   16 _ZL18qt_resource_struct
│ │ │ │ │ │ │ -    41: 0000000000018c50    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD1Ev
│ │ │ │ │ │ │      42: 000000000000a5e0    62 FUNC    LOCAL  DEFAULT   14 _GLOBAL__sub_I_qrc_org_kde_plasma_volume_raw_qml_0.cpp
│ │ │ │ │ │ │      43: 0000000000059990     1 OBJECT  LOCAL  DEFAULT   27 _ZN12_GLOBAL__N_1L5dummyE
│ │ │ │ │ │ │ +    44: 0000000000018be0    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD2Ev
│ │ │ │ │ │ │ +    45: 0000000000050d00   524 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_data
│ │ │ │ │ │ │ +    46: 0000000000050c80   122 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_name
│ │ │ │ │ │ │ +    47: 0000000000050ba0   220 OBJECT  LOCAL  DEFAULT   16 _ZL18qt_resource_struct
│ │ │ │ │ │ │ +    48: 0000000000018be0    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD1Ev
│ │ │ │ │ │ │ -    44: 0000000000018d00    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD2Ev
│ │ │ │ │ │ │ -    45: 0000000000050da0   524 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_data
│ │ │ │ │ │ │ -    46: 0000000000050d20   122 OBJECT  LOCAL  DEFAULT   16 _ZL16qt_resource_name
│ │ │ │ │ │ │ -    47: 0000000000050c40   220 OBJECT  LOCAL  DEFAULT   16 _ZL18qt_resource_struct
│ │ │ │ │ │ │ -    48: 0000000000018d00    39 FUNC    LOCAL  DEFAULT   14 _ZN12_GLOBAL__N_111initializerD1Ev
│ │ │ │ │ │ │      49: 000000000000a620    62 FUNC    LOCAL  DEFAULT   14 _GLOBAL__sub_I_qrc_org_kde_plasma_volume_raw_res_1.cpp
│ │ │ │ │ │ │      50: 0000000000059991     1 OBJECT  LOCAL  DEFAULT   27 _ZN12_GLOBAL__N_1L5dummyE
│ │ │ │ │ │ │      51: 000000000000a660     0 FUNC    LOCAL  DEFAULT   14 deregister_tm_clones
│ │ │ │ │ │ │      52: 000000000000a690     0 FUNC    LOCAL  DEFAULT   14 register_tm_clones
│ │ │ │ │ │ │      53: 000000000000a6d0     0 FUNC    LOCAL  DEFAULT   14 __do_global_dtors_aux
│ │ │ │ │ │ │      54: 0000000000059120     1 OBJECT  LOCAL  DEFAULT   27 completed.0
│ │ │ │ │ │ │ +    55: 00000000000568d8     0 OBJECT  LOCAL  DEFAULT   21 __do_global_dtors_aux_fini_array_entry
│ │ │ │ │ │ │ -    55: 0000000000056858     0 OBJECT  LOCAL  DEFAULT   21 __do_global_dtors_aux_fini_array_entry
│ │ │ │ │ │ │      56: 000000000000a710     0 FUNC    LOCAL  DEFAULT   14 frame_dummy
│ │ │ │ │ │ │ +    57: 00000000000568a8     0 OBJECT  LOCAL  DEFAULT   20 __frame_dummy_init_array_entry
│ │ │ │ │ │ │ -    57: 0000000000056828     0 OBJECT  LOCAL  DEFAULT   20 __frame_dummy_init_array_entry
│ │ │ │ │ │ │      58: 0000000000015700   470 FUNC    LOCAL  DEFAULT   14 _ZNK17QJSPrimitiveValue8toDoubleEv.part.0
│ │ │ │ │ │ │ +    59: 0000000000055298     0 OBJECT  LOCAL  DEFAULT   18 __FRAME_END__
│ │ │ │ │ │ │ -    59: 00000000000553d8     0 OBJECT  LOCAL  DEFAULT   18 __FRAME_END__
│ │ │ │ │ │ │      60: 0000000000059488     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE43_clES3_S5_ENKUlvE_clEvE1t
│ │ │ │ │ │ │      61: 0000000000059210     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE10_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │      62: 0000000000016d10     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE22_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │      63: 0000000000010af0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE46_clES4_S6_EN7StorageD0Ev
│ │ │ │ │ │ │      64: 0000000000010340     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE52_clES4_S6_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │ +    65: 0000000000057350    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE20_clES5_S7_E7Storage
│ │ │ │ │ │ │ -    65: 00000000000572d0    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE20_clES5_S7_E7Storage
│ │ │ │ │ │ │      66: 0000000000059298     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_StreamListItem_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE0_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │      67: 0000000000010190    15 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE25_4_FUNES3_S5_
│ │ │ │ │ │ │      68: 0000000000059788     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES4_S6_ENKUlvE2_clEvE1t
│ │ │ │ │ │ │      69: 0000000000010090     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE10_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │      70: 00000000000100f0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE14_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │      71: 00000000000179e0   834 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE11_4_FUNES5_S7_
│ │ │ │ │ │ │      72: 0000000000011f60   223 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE14_4_FUNES5_S7_
│ │ │ │ │ │ │      73: 000000000000cc00   148 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE13_4_FUNES4_S6_
│ │ │ │ │ │ │      74: 00000000000595d0     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE9_clES5_S7_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │      75: 0000000000010300     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE23_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │      76: 00000000000592f8     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE7_clES3_S5_ENKUlvE_clEvE1t
│ │ │ │ │ │ │      77: 0000000000059198     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE28_clES4_S6_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │      78: 0000000000059740     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_ENKUlvE1_clEvE1t
│ │ │ │ │ │ │      79: 00000000000103e0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE30_clES5_S7_EN7StorageD2Ev
│ │ │ │ │ │ │ +    80: 0000000000057210    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE12_clES5_S7_E7Storage
│ │ │ │ │ │ │ -    80: 0000000000057190    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE12_clES5_S7_E7Storage
│ │ │ │ │ │ │      81: 0000000000059518     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE7_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +    82: 0000000000018c10    50 FUNC    LOCAL  DEFAULT   14 _Z46qInitResources_org_kde_plasma_volume_raw_res_1v
│ │ │ │ │ │ │ -    82: 0000000000018d30    50 FUNC    LOCAL  DEFAULT   14 _Z46qInitResources_org_kde_plasma_volume_raw_res_1v
│ │ │ │ │ │ │      83: 0000000000013ac0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE22_clES4_S6_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │      84: 000000000000c9e0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE12_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │ +    85: 00000000000587a8    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES5_S7_E7Storage
│ │ │ │ │ │ │ -    85: 0000000000058788    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES5_S7_E7Storage
│ │ │ │ │ │ │      86: 00000000000100a0    15 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE5_4_FUNES4_S6_
│ │ │ │ │ │ │      87: 0000000000014160   165 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE3_4_FUNES4_S6_
│ │ │ │ │ │ │      88: 0000000000059150     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_DeviceListItem_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE0_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │      89: 0000000000013110   166 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE8_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │      90: 0000000000059920     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │      91: 0000000000010320     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE24_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │      92: 0000000000059930     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ @@ -214,15 +214,15 @@
│ │ │ │ │ │ │      95: 000000000000c890     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │      96: 0000000000014590   510 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE22_4_FUNES4_S6_
│ │ │ │ │ │ │      97: 00000000000102e0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE22_clES5_S7_EN7StorageD2Ev
│ │ │ │ │ │ │      98: 0000000000016c10     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │      99: 0000000000010e70   165 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE27_4_FUNES4_S6_
│ │ │ │ │ │ │     100: 0000000000010280     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE40_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │     101: 0000000000059880     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE7_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   102: 0000000000057328    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE19_clES5_S7_E7Storage
│ │ │ │ │ │ │ -   102: 00000000000572a8    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE19_clES5_S7_E7Storage
│ │ │ │ │ │ │     103: 0000000000059458     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE50_clES4_S6_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     104: 0000000000010120     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE20_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │     105: 0000000000015430   349 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │     106: 000000000000c8e0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE7_clES5_S7_EN7StorageD2Ev
│ │ │ │ │ │ │     107: 0000000000016c80    15 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE6_4_FUNES4_S6_
│ │ │ │ │ │ │     108: 00000000000594b8     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE41_clES3_S5_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     109: 0000000000010070     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE8_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │ @@ -253,1798 +253,1783 @@
│ │ │ │ │ │ │     134: 0000000000059358     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES4_S6_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     135: 0000000000059808     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE24_clES4_S6_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     136: 0000000000059240     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE6_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     137: 00000000000140b0   165 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE4_4_FUNES4_S6_
│ │ │ │ │ │ │     138: 0000000000059020   112 OBJECT  LOCAL  DEFAULT   25 _ZN9QtPrivate25QMetaTypeInterfaceWrapperI35org_kde_plasma_volume_PluginFactoryE8metaTypeE
│ │ │ │ │ │ │     139: 0000000000059548     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE5_clES3_S5_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     140: 00000000000100c0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE5_clES5_S7_EN7StorageD2Ev
│ │ │ │ │ │ │ +   141: 0000000000058760    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   142: 0000000000057198    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE9_clES5_S7_E7Storage
│ │ │ │ │ │ │ -   141: 0000000000058740    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_E7Storage
│ │ │ │ │ │ │ -   142: 0000000000057118    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE9_clES5_S7_E7Storage
│ │ │ │ │ │ │     143: 00000000000377a0   172 OBJECT  LOCAL  DEFAULT   16 _ZTSZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE9_clES5_S7_E7Storage
│ │ │ │ │ │ │     144: 0000000000059550     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_ENKUlvE2_clEvE1t
│ │ │ │ │ │ │     145: 0000000000016db0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │     146: 00000000000593b0     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE_clES5_S7_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     147: 0000000000059180     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE14_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     148: 0000000000010130     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE10_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │     149: 000000000000a7b0    50 FUNC    LOCAL  DEFAULT   14 _Z59qCleanupResources_qmake_plasma_applet_org_kde_plasma_volumev
│ │ │ │ │ │ │ +   150: 00000000000190e8     0 FUNC    LOCAL  DEFAULT   15 _fini
│ │ │ │ │ │ │ +   151: 0000000000057d98    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE10_clES5_S7_E7Storage
│ │ │ │ │ │ │ -   150: 0000000000019208     0 FUNC    LOCAL  DEFAULT   15 _fini
│ │ │ │ │ │ │ -   151: 0000000000057d18    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE10_clES5_S7_E7Storage
│ │ │ │ │ │ │     152: 0000000000010330     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE24_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │     153: 000000000000ee00     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │     154: 000000000001abf0  2564 OBJECT  LOCAL  DEFAULT   16 _ZN21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_DeviceListItem_qml7qmlDataE
│ │ │ │ │ │ │     155: 00000000000592a8     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE9_clES3_S5_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     156: 0000000000059680     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE3_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     157: 00000000000595e0     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE9_clES5_S7_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     158: 0000000000059308     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES5_S7_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     159: 0000000000013d10    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE16_clES4_S6_EN7StorageD0Ev
│ │ │ │ │ │ │     160: 000000000000c5b0   199 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_DeviceListItem_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_4_FUNES4_S6_
│ │ │ │ │ │ │     161: 00000000000594d8     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE29_clES3_S5_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     162: 0000000000059898     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE10_clES4_S6_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     163: 0000000000016cf0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE20_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │ +   164: 00000000000584c0    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE18_clES5_S7_E7Storage
│ │ │ │ │ │ │ -   164: 00000000000584a0    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE18_clES5_S7_E7Storage
│ │ │ │ │ │ │     165: 0000000000016ca0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE7_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │     166: 0000000000059370     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE1_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │     167: 000000000000c830    15 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE0_4_FUNES4_S6_
│ │ │ │ │ │ │     168: 000000000001bc00   179 OBJECT  LOCAL  DEFAULT   16 _ZTSZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE7_clES5_S7_E7Storage
│ │ │ │ │ │ │     169: 0000000000011130   165 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE21_4_FUNES3_S5_
│ │ │ │ │ │ │     170: 0000000000059308     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES4_S6_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │     171: 0000000000014d90   834 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_4_FUNES4_S6_
│ │ │ │ │ │ │     172: 000000000000c930     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE22_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │     173: 00000000000139d0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │     174: 0000000000010140     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE22_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │ +   175: 0000000000056a00    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES5_S7_E7Storage
│ │ │ │ │ │ │ -   175: 0000000000056980    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES5_S7_E7Storage
│ │ │ │ │ │ │     176: 0000000000059850     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE8_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   177: 0000000000016dd0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │ +   178: 0000000000058268    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   179: 0000000000016db0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE10_clES4_S6_EN7StorageD0Ev
│ │ │ │ │ │ │ +   180: 0000000000016bd0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │ +   181: 00000000000109d0     9 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │ +   182: 000000000000f680   510 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_4_FUNES5_S7_
│ │ │ │ │ │ │ +   183: 0000000000059410     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE28_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   184: 0000000000013a50    15 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE15_4_FUNES3_S5_
│ │ │ │ │ │ │ +   185: 0000000000059398     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   186: 0000000000010bd0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE7_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │ +   187: 0000000000018930   510 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE3_4_FUNES5_S7_
│ │ │ │ │ │ │ +   188: 00000000000598a0     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES5_S7_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   189: 0000000000059780     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_clES5_S7_ENKUlvE2_clEvE1t
│ │ │ │ │ │ │ +   190: 0000000000050f40    38 OBJECT  LOCAL  DEFAULT   16 _ZTS35org_kde_plasma_volume_PluginFactory
│ │ │ │ │ │ │ +   191: 000000000000c850     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE2_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │ +   192: 00000000000596c8     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   193: 0000000000016df0    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │ +   194: 0000000000057910    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE3_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   195: 0000000000010300     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE48_clES4_S6_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │ +   196: 0000000000058160    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   197: 000000000000ee60     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE3_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │ +   198: 000000000000da20   822 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE26_4_FUNES4_S6_
│ │ │ │ │ │ │ +   199: 00000000000592f8     8 OBJECT  LOCAL  DEFAULT   27 _ZZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE3_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   200: 0000000000059820     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE11_clES4_S6_ENKUlvE_clEvE1t
│ │ │ │ │ │ │ +   201: 000000000000c560     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode62_qt_qml_plasma_applet_org_kde_plasma_volume_DeviceListItem_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │ +   202: 0000000000013a10     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │ +   203: 00000000000238a0   165 OBJECT  LOCAL  DEFAULT   16 _ZTSZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE12_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   204: 0000000000057d70    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE9_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   205: 00000000000103e0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE30_clES5_S7_EN7StorageD1Ev
│ │ │ │ │ │ │ +   206: 0000000000059380     8 OBJECT  LOCAL  DEFAULT   27 _ZGVZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_VolumeSlider_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_clES5_S7_ENKUlvE0_clEvE1t
│ │ │ │ │ │ │ +   207: 00000000000101f0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE32_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │ +   208: 0000000000010020     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_ENK7Storage11markObjectsEPN3QV49MarkStackE
│ │ │ │ │ │ │ +   209: 0000000000016bf0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │ +   210: 0000000000016e00    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │ +   211: 00000000000586b8    24 OBJECT  LOCAL  DEFAULT   22 _ZTIZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   212: 000000000000c990     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE28_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │ +   213: 00000000000371a0   172 OBJECT  LOCAL  DEFAULT   16 _ZTSZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE1_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   214: 0000000000010b90    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE12_clES5_S7_EN7StorageD0Ev
│ │ │ │ │ │ │ +   215: 000000000000c9b0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE14_clES5_S7_EN7StorageD2Ev
│ │ │ │ │ │ │ +   216: 0000000000010150    30 FUNC    LOCAL  DEFAULT   14 _ZN21QmlCacheGeneratedCode52_qt_qml_plasma_applet_org_kde_plasma_volume_main_qml17aotBuiltFunctionsMUlPN3QV425ExecutableCompilationUnitEP9QMetaTypeE23_4_FUNES3_S5_
│ │ │ │ │ │ │ +   217: 000000000000c8e0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE16_clES4_S6_EN7StorageD2Ev
│ │ │ │ │ │ │ +   218: 0000000000057ca8    40 OBJECT  LOCAL  DEFAULT   22 _ZTVZNK21QmlCacheGeneratedCode66_qt_qml_plasma_applet_org_kde_plasma_volume_MicrophoneTestView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE4_clES5_S7_E7Storage
│ │ │ │ │ │ │ +   219: 000000000000c8f0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE18_clES4_S6_EN7StorageD1Ev
│ │ │ │ │ │ │ +   220: 000000000000c8d0     1 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode67_qt_qml_plasma_applet_org_kde_plasma_volume_HorizontalStackView_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE6_clES5_S7_EN7StorageD2Ev
│ │ │ │ │ │ │ +   221: 0000000000013d80    10 FUNC    LOCAL  DEFAULT   14 _ZZNK21QmlCacheGeneratedCode60_qt_qml_plasma_applet_org_kde_plasma_volume_ListItemBase_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE0_clES4_S6_EN7StorageD0Ev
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
GitHub: https://github.com/NixOS/nixpkgs/issues/566869
