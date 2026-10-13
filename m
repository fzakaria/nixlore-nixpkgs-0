From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: mdbook
Date: Tue, 13 Oct 2026 23:59:40 +0000
Message-ID: <573826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573826
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

1e184914bcdaa260539f7482dd82057fce5141c7

### Introduction

Building **mdbook** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A mdbook && nix-build '<nixpkgs>' -A mdbook --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#mdbook && nix build nixpkgs#mdbook --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A mdbook)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#mdbook)
```
### Diffoscope log
```console
--- /nix/store/9n8n27hbvaw1zfwxc6bhcgv5cf9iln18-mdbook-0.5.4
+++ /nix/store/9n8n27hbvaw1zfwxc6bhcgv5cf9iln18-mdbook-0.5.4.check
│   --- /nix/store/9n8n27hbvaw1zfwxc6bhcgv5cf9iln18-mdbook-0.5.4/bin
├── +++ /nix/store/9n8n27hbvaw1zfwxc6bhcgv5cf9iln18-mdbook-0.5.4.check/bin
│ │   --- /nix/store/9n8n27hbvaw1zfwxc6bhcgv5cf9iln18-mdbook-0.5.4/bin/mdbook
│ ├── +++ /nix/store/9n8n27hbvaw1zfwxc6bhcgv5cf9iln18-mdbook-0.5.4.check/bin/mdbook
│ │ ├── readelf --wide --program-header {}
│ │ │ @@ -6,21 +6,21 @@
│ │ │  Program Headers:
│ │ │    Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
│ │ │    PHDR           0x000040 0x0000000000000040 0x0000000000000040 0x000310 0x000310 R   0x8
│ │ │    INTERP         0x000350 0x0000000000000350 0x0000000000000350 0x000053 0x000053 R   0x1
│ │ │        [Requesting program interpreter: /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/ld-linux-x86-64.so.2]
│ │ │    LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x0f64f8 0x0f64f8 R   0x1000
│ │ │    LOAD           0x0f7000 0x00000000000f7000 0x00000000000f7000 0x58efe5 0x58efe5 R E 0x1000
│ │ │ +  LOAD           0x686000 0x0000000000686000 0x0000000000686000 0x4a5190 0x4a5190 R   0x1000
│ │ │ -  LOAD           0x686000 0x0000000000686000 0x0000000000686000 0x4a5188 0x4a5188 R   0x1000
│ │ │    LOAD           0xb2b2a0 0x0000000000b2c2a0 0x0000000000b2c2a0 0x0c6d98 0x0c6f40 RW  0x1000
│ │ │    DYNAMIC        0xbebce8 0x0000000000becce8 0x0000000000becce8 0x000240 0x000240 RW  0x8
│ │ │ +  NOTE           0xb2b150 0x0000000000b2b150 0x0000000000b2b150 0x000020 0x000020 R   0x8
│ │ │ +  NOTE           0xb2b170 0x0000000000b2b170 0x0000000000b2b170 0x000020 0x000020 R   0x4
│ │ │ -  NOTE           0xb2b148 0x0000000000b2b148 0x0000000000b2b148 0x000020 0x000020 R   0x8
│ │ │ -  NOTE           0xb2b168 0x0000000000b2b168 0x0000000000b2b168 0x000020 0x000020 R   0x4
│ │ │    TLS            0xb2b2a0 0x0000000000b2c2a0 0x0000000000b2c2a0 0x000118 0x000260 R   0x8
│ │ │ +  GNU_PROPERTY   0xb2b150 0x0000000000b2b150 0x0000000000b2b150 0x000020 0x000020 R   0x8
│ │ │ -  GNU_PROPERTY   0xb2b148 0x0000000000b2b148 0x0000000000b2b148 0x000020 0x000020 R   0x8
│ │ │    GNU_EH_FRAME   0xa47840 0x0000000000a47840 0x0000000000a47840 0x018aa4 0x018aa4 R   0x4
│ │ │    GNU_STACK      0x000000 0x0000000000000000 0x0000000000000000 0x000000 0x000000 RW  0x10
│ │ │    GNU_RELRO      0xb2b2a0 0x0000000000b2c2a0 0x0000000000b2c2a0 0x0c4d60 0x0c4d60 R   0x1
│ │ │
│ │ │   Section to Segment mapping:
│ │ │    Segment Sections...
│ │ │     00
│ │ ├── readelf --wide --sections {}
│ │ │ @@ -15,18 +15,18 @@
│ │ │    [10] .init             PROGBITS        00000000000f7000 0f7000 00001b 00  AX  0   0  4
│ │ │    [11] .plt              PROGBITS        00000000000f7020 0f7020 000030 10  AX  0   0 16
│ │ │    [12] .plt.got          PROGBITS        00000000000f7050 0f7050 000008 08  AX  0   0  8
│ │ │    [13] .text             PROGBITS        00000000000f7060 0f7060 58ef75 00  AX  0   0 16
│ │ │    [14] .fini             PROGBITS        0000000000685fd8 685fd8 00000d 00  AX  0   0  4
│ │ │    [15] .rodata           PROGBITS        0000000000686000 686000 3c1840 00   A  0   0 64
│ │ │    [16] .eh_frame_hdr     PROGBITS        0000000000a47840 a47840 018aa4 00   A  0   0  4
│ │ │ +  [17] .eh_frame         PROGBITS        0000000000a602e8 a602e8 08f0ac 00   A  0   0  8
│ │ │ +  [18] .gcc_except_table PROGBITS        0000000000aef394 aef394 03bdb8 00   A  0   0  4
│ │ │ +  [19] .note.gnu.property NOTE            0000000000b2b150 b2b150 000020 00   A  0   0  8
│ │ │ +  [20] .note.ABI-tag     NOTE            0000000000b2b170 b2b170 000020 00   A  0   0  4
│ │ │ -  [17] .eh_frame         PROGBITS        0000000000a602e8 a602e8 08f0a4 00   A  0   0  8
│ │ │ -  [18] .gcc_except_table PROGBITS        0000000000aef38c aef38c 03bdb8 00   A  0   0  4
│ │ │ -  [19] .note.gnu.property NOTE            0000000000b2b148 b2b148 000020 00   A  0   0  8
│ │ │ -  [20] .note.ABI-tag     NOTE            0000000000b2b168 b2b168 000020 00   A  0   0  4
│ │ │    [21] .tdata            PROGBITS        0000000000b2c2a0 b2b2a0 000118 00 WAT  0   0  8
│ │ │    [22] .tbss             NOBITS          0000000000b2c3b8 b2b3b8 000148 00 WAT  0   0  8
│ │ │    [23] .init_array       INIT_ARRAY      0000000000b2c3b8 b2b3b8 000010 08 WAo  0   0  8
│ │ │    [24] .fini_array       FINI_ARRAY      0000000000b2c3c8 b2b3c8 000008 08  WA  0   0  8
│ │ │    [25] .data.rel.ro      PROGBITS        0000000000b2c3d0 b2b3d0 0c0918 00  WA  0   0  8
│ │ │    [26] .dynamic          DYNAMIC         0000000000becce8 bebce8 000240 10  WA  5   0  8
│ │ │    [27] .got              PROGBITS        0000000000becf28 bebf28 0040d8 08  WA  0   0  8
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -161,139 +161,139 @@
│ │ │     157: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND clock_nanosleep@GLIBC_2.17 (21)
│ │ │     158: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND close@GLIBC_2.2.5 (2)
│ │ │     159: 0000000000000000     0 FUNC    WEAK   DEFAULT  UND __cxa_finalize@GLIBC_2.2.5 (2)
│ │ │
│ │ │  Symbol table '.symtab' contains 24032 entries:
│ │ │     Num:    Value          Size Type    Bind   Vis      Ndx Name
│ │ │       0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND
│ │ │ +     1: 0000000000b2b170    32 OBJECT  LOCAL  DEFAULT   20 __abi_tag
│ │ │ -     1: 0000000000b2b168    32 OBJECT  LOCAL  DEFAULT   20 __abi_tag
│ │ │       2: 0000000000129e20   208 FUNC    LOCAL  DEFAULT   13 _RINvNtCs6Xa2QwhY5JM_4core3ptr9drop_glueINtNtNtNtCs4rF8NZFkgbc_3std4sync4mpmc7counter7CounterINtNtBG_4list7ChannelNtCsgUK5P1N927I_21notify_debouncer_mini10InnerEventEEECs2MnWJjfXlXb_6mdbook
│ │ │ +     3: 0000000000aef394     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table0
│ │ │ +     4: 0000000000aef40c     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table7
│ │ │ +     5: 0000000000aef418     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table9
│ │ │ +     6: 0000000000aef434     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table10
│ │ │ +     7: 0000000000aef450     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table11
│ │ │ +     8: 0000000000aef46c     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table12
│ │ │ +     9: 0000000000aef488     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table13
│ │ │ +    10: 0000000000aef4a4     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table14
│ │ │ +    11: 0000000000aef4c0     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table15
│ │ │ +    12: 0000000000aef4dc     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table16
│ │ │ +    13: 0000000000aef500     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table17
│ │ │ +    14: 0000000000aef51c     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table18
│ │ │ +    15: 0000000000aef538     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table23
│ │ │ +    16: 0000000000aef568     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table24
│ │ │ +    17: 0000000000aef598     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table26
│ │ │ -     3: 0000000000aef38c     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table0
│ │ │ -     4: 0000000000aef404     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table7
│ │ │ -     5: 0000000000aef410     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table9
│ │ │ -     6: 0000000000aef42c     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table10
│ │ │ -     7: 0000000000aef448     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table11
│ │ │ -     8: 0000000000aef464     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table12
│ │ │ -     9: 0000000000aef480     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table13
│ │ │ -    10: 0000000000aef49c     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table14
│ │ │ -    11: 0000000000aef4b8     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table15
│ │ │ -    12: 0000000000aef4d4     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table16
│ │ │ -    13: 0000000000aef4f8     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table17
│ │ │ -    14: 0000000000aef514     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table18
│ │ │ -    15: 0000000000aef530     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table23
│ │ │ -    16: 0000000000aef560     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table24
│ │ │ -    17: 0000000000aef590     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table26
│ │ │      18: 0000000000128d10    27 FUNC    LOCAL  DEFAULT   13 _RINvNtCs6Xa2QwhY5JM_4core3ptr9drop_glueINtNtB4_6option6OptionINtNtCsfVYBsOggKhj_5alloc4sync3ArceEEECs2MnWJjfXlXb_6mdbook
│ │ │      19: 0000000000128d30    86 FUNC    LOCAL  DEFAULT   13 _RINvNtCs6Xa2QwhY5JM_4core3ptr9drop_glueINtNtB4_6option6OptionNCNvMs1_NtNtNtCs4rF8NZFkgbc_3std4sync4mpmc4zeroINtB15_7ChannelINtNtB4_6result6ResultINtNtCsfVYBsOggKhj_5alloc3vec3VecNtNtCsdf77gw725zM_12notify_types14debouncer_mini14DebouncedEventENtNtCs9SrA260bRVX_6notify5error5ErrorEE4recvs_0EECs2MnWJjfXlXb_6mdbook
│ │ │      20: 0000000000128d90   123 FUNC    LOCAL  DEFAULT   13 _RINvNtCs6Xa2QwhY5JM_4core3ptr9drop_glueINtNtB4_6option6OptionNCNvMs1_NtNtNtCs4rF8NZFkgbc_3std4sync4mpmc4zeroINtB15_7ChannelNtCsgUK5P1N927I_21notify_debouncer_mini10InnerEventE4send0EECs2MnWJjfXlXb_6mdbook
│ │ │      21: 0000000000129ef0    76 FUNC    LOCAL  DEFAULT   13 _RINvNtCs6Xa2QwhY5JM_4core3ptr9drop_glueINtNtNtNtCs4rF8NZFkgbc_3std4sync6poison5mutex10MutexGuardNtNtNtBI_4mpmc4zero5InnerEECs2MnWJjfXlXb_6mdbook
│ │ │ +    22: 0000000000aef5c0     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table32
│ │ │ -    22: 0000000000aef5b8     0 NOTYPE  LOCAL  DEFAULT   18 GCC_except_table32
│ │ │      23: 0000000000128e10   175 FUNC    LOCAL  DEFAULT   13 _RINvNtCs6Xa2QwhY5JM_4core3ptr9drop_glueINtNtB4_6result6ResultIBC_INtNtCsfVYBsOggKhj_5alloc3vec3VecNtNtCsdf77gw725zM_12notify_types14debouncer_mini14DebouncedEventENtNtCs9S

[...]

│ │ │    DW_CFA_def_cfa: r7 (rsp) ofs 8
│ │ │    DW_CFA_nop
│ │ │ +  DW_CFA_nop
│ │ │
│ │ │ +0005489c 000000000000001c 000548a0 FDE cie=00000000 pc=0000000000421130..0000000000421166
│ │ │ -00054898 000000000000001c 0005489c FDE cie=00000000 pc=0000000000421130..0000000000421166
│ │ │    DW_CFA_advance_loc: 1 to 0000000000421131
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r6 (rbp) at cfa-16
│ │ │    DW_CFA_advance_loc: 3 to 0000000000421134
│ │ │    DW_CFA_def_cfa_register: r6 (rbp)
│ │ │    DW_CFA_advance_loc: 49 to 0000000000421165
│ │ │    DW_CFA_def_cfa: r7 (rsp) ofs 8
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │
│ │ │ +000548bc 000000000000001c 000548c0 FDE cie=00000000 pc=0000000000421170..000000000042118e
│ │ │ -000548b8 000000000000001c 000548bc FDE cie=00000000 pc=0000000000421170..000000000042118e
│ │ │    DW_CFA_advance_loc: 1 to 0000000000421171
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r6 (rbp) at cfa-16
│ │ │    DW_CFA_advance_loc: 3 to 0000000000421174
│ │ │    DW_CFA_def_cfa_register: r6 (rbp)
│ │ │    DW_CFA_advance_loc: 24 to 000000000042118c
│ │ │    DW_CFA_def_cfa: r7 (rsp) ofs 8
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │
│ │ │ +000548dc 0000000000000020 000548e0 FDE cie=00000000 pc=0000000000421190..00000000004211ba
│ │ │ -000548d8 000000000000001c 000548dc FDE cie=00000000 pc=0000000000421190..00000000004211ba
│ │ │    DW_CFA_advance_loc: 1 to 0000000000421191
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r6 (rbp) at cfa-16
│ │ │    DW_CFA_advance_loc: 3 to 0000000000421194
│ │ │    DW_CFA_def_cfa_register: r6 (rbp)
│ │ │    DW_CFA_advance_loc: 32 to 00000000004211b4
│ │ │    DW_CFA_def_cfa: r7 (rsp) ofs 8
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │ +  DW_CFA_nop
│ │ │ +  DW_CFA_nop
│ │ │ +  DW_CFA_nop
│ │ │ +  DW_CFA_nop
│ │ │
│ │ │ +00054900 0000000000000024 00054904 FDE cie=00000000 pc=00000000004211c0..0000000000421204
│ │ │ -000548f8 0000000000000024 000548fc FDE cie=00000000 pc=00000000004211c0..0000000000421204
│ │ │    DW_CFA_advance_loc: 1 to 00000000004211c1
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r6 (rbp) at cfa-16

[...]

│ │ ├── readelf --wide --decompress --hex-dump=.eh_frame {}
│ │ │ @@ -224,273 +224,273 @@
│ │ │    0x00a610b8 064e0c07 08000000 1c000000 dc0d0000 .N..............
│ │ │    0x00a610c8 082c6dff 13000000 00410e10 8602430d .,m......A....C.
│ │ │    0x00a610d8 064e0c07 08000000 1c000000 fc0d0000 .N..............
│ │ │    0x00a610e8 082c6dff 13000000 00410e10 8602430d .,m......A....C.
│ │ │    0x00a610f8 064e0c07 08000000 1c000000 00000000 .N..............
│ │ │    0x00a61108 017a504c 52000178 10079bf5 fe18001b .zPLR..x........
│ │ │    0x00a61118 1b0c0708 90010000 30000000 24000000 ........0...$...
│ │ │ +  0x00a61128 c8726cff d1040000 0463e208 00410e10 .rl......c...A..
│ │ │ -  0x00a61128 c8726cff d1040000 045be208 00410e10 .rl......[...A..
│ │ │    0x00a61138 8602430d 06548307 8c068d05 8e048f03 ..C..T..........
│ │ │    0x00a61148 03c9030c 0708410c 06100000 2c000000 ......A.....,...
│ │ │ +  0x00a61158 58000000 045f69ff 71000000 04a7e208 X...._i.q.......
│ │ │ -  0x00a61158 58000000 045f69ff 71000000 049fe208 X...._i.q.......
│ │ │    0x00a61168 00410e10 8602430d 06498305 8e048f03 .A....C..I......
│ │ │    0x00a61178 02420c07 08410c06 10000000 28000000 .B...A......(...
│ │ │ +  0x00a61188 88000000 945f69ff b7000000 0483e208 ....._i.........
│ │ │ -  0x00a61188 88000000 945f69ff b7000000 047be208 ....._i......{..
│ │ │    0x00a61198 00410e10 8602430d 06458303 02810c07 .A....C..E......
│ │ │    0x00a611a8 08410c06 10000000 28000000 b4000000 .A......(.......
│ │ │ +  0x00a611b8 286069ff b7000000 0473e208 00410e10 (`i......s...A..
│ │ │ -  0x00a611b8 286069ff b7000000 046be208 00410e10 (`i......k...A..
│ │ │    0x00a611c8 8602430d 06458303 02810c07 08410c06 ..C..E.......A..
│ │ │    0x00a611d8 10000000 28000000 e0000000 bc6069ff ....(........`i.
│ │ │ +  0x00a611e8 af000000 0463e208 00410e10 8602430d .....c...A....C.
│ │ │ -  0x00a611e8 af000000 045be208 00410e10 8602430d .....[...A....C.
│ │ │    0x00a611f8 06458303 02790c07 08410c06 10000000 .E...y...A......
│ │ │    0x00a61208 28000000 0c010000 406169ff bf000000 (.......@ai.....
│ │ │ +  0x00a61218 0453e208 00410e10 8602430d 06458303 .S...A....C..E..
│ │ │ -  0x00a61218 044be208 00410e10 8602430d 06458303 .K...A....C..E..
│ │ │    0x00a61228 02890c07 08410c06 10000000 28000000 .....A......(...
│ │ │ +  0x00a61238 38010000 d46169ff af000000 0443e208 8....ai......C..
│ │ │ -  0x00a61238 38010000 d46169ff af000000 043be208 8....ai......;..
│ │ │    0x00a61248 00410e10 8602430d 06458303 02790c07 .A....C..E...y..
│ │ │    0x00a61258 08410c06 10000000 28000000 64010000 .A......(...d...
│ │ │ +  0x00a61268 586269ff af000000 0433e208 00410e10 Xbi......3...A..
│ │ │ -  0x00a61268 586269ff af000000 042be208 00410e10 Xbi......+...A..
│ │ │    0x00a61278 8602430d 06458303 02790c07 08410c06 ..C..E...y...A..
│ │ │    0x00a61288 10000000 28000000 90010000 dc6269ff ....(........bi.
│ │ │ +  0x00a61298 ba000000 0423e208 00410e10 8602430d .....#...A....C.
│ │ │ -  0x00a61298 ba000000 041be208 00410e10 8602430d .........A....C.
│ │ │    0x00a612a8 06458303 02720c07 08410c06 10000000 .E...r...A......
```
### Notify maintainers

@Frostman @matthiasbeyer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573826
