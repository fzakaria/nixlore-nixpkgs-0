From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: hdf5-cpp
Date: Wed, 21 Jan 2026 14:48:31 +0000
Message-ID: <482304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482304
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e4bae1bd10c9

### Introduction

Building **PACKAGENAME** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A hdf5-cpp && nix-build '<nixpkgs>' -A hdf5-cpp --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#hdf5-cpp && nix build nixpkgs#hdf5-cpp --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A hdf5-cpp)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#hdf5-cpp)
```
### Diffoscope log
```console
--- /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6
+++ /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6.check
│   --- /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6/lib
├── +++ /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6.check/lib
│ │   --- /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6/lib/libhdf5.settings
│ ├── +++ /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6.check/lib/libhdf5.settings
│ │ @@ -2,15 +2,15 @@
│ │          =================================
│ │  
│ │  General Information:
│ │  -------------------
│ │                     HDF5 Version: 1.14.6
│ │                    Configured on: 1980-01-01
│ │                    Configured by: Unix Makefiles
│ │ +                    Host system: Linux-6.18.5
│ │ -                    Host system: Linux-6.12.60
│ │                Uname information: Linux
│ │                         Byte sex: little-endian
│ │               Installation point: /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6
│ │  
│ │  Compiling Options:
│ │  ------------------
│ │                       Build Mode: Release
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 6229      	Blocks: 16         IO Block: 4096   regular file
│ │ │ -  Size: 6230      	Blocks: 16         IO Block: 4096   regular file
│ │ │  Device: 0,30	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │   --- /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6/lib/libhdf5.so.310.5.1
│ ├── +++ /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6.check/lib/libhdf5.so.310.5.1
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -3633,15 +3633,15 @@
│ │ │    3629: 00000000001042c0   742 FUNC    GLOBAL DEFAULT   12 H5E__append_stack
│ │ │    3630: 00000000001b0700   421 FUNC    GLOBAL DEFAULT   12 H5Iget_type_ref
│ │ │    3631: 0000000000174ec0    24 FUNC    GLOBAL DEFAULT   12 H5G_map_obj_type
│ │ │    3632: 00000000001f5330  1785 FUNC    GLOBAL DEFAULT   12 H5O_apply_ohdr
│ │ │    3633: 0000000000453c40   104 OBJECT  GLOBAL DEFAULT   20 H5AC_PREFETCHED_ENTRY
│ │ │    3634: 00000000002f6fe0  2230 FUNC    GLOBAL DEFAULT   12 H5T__conv_long_ushort
│ │ │    3635: 00000000000f82d0   120 FUNC    GLOBAL DEFAULT   12 H5D__virtual_copy
│ │ │ +  3636: 00000000003f75a0  4848 OBJECT  GLOBAL DEFAULT   14 H5build_settings
│ │ │ -  3636: 00000000003f75a0  4849 OBJECT  GLOBAL DEFAULT   14 H5build_settings
│ │ │    3637: 00000000001af5e0   330 FUNC    GLOBAL DEFAULT   12 H5Iclear_type
│ │ │    3638: 0000000000466e00    40 OBJECT  GLOBAL DEFAULT   23 H5_H5O_cont_t_reg_free_list
│ │ │    3639: 00000000000b02b0    20 FUNC    GLOBAL DEFAULT   12 H5C_get_tag
│ │ │    3640: 000000000024ae90   362 FUNC    GLOBAL DEFAULT   12 H5Ropen_region
│ │ │    3641: 00000000001c1ee0   199 FUNC    GLOBAL DEFAULT   12 H5MF_alloc_tmp
│ │ │    3642: 00000000004651d0     8 OBJECT  GLOBAL DEFAULT   23 H5E_PATH_g
│ │ │    3643: 00000000001c7f80   172 FUNC    GLOBAL DEFAULT   12 H5MM_strndup
│ │ │ @@ -12030,15 +12030,15 @@
│ │ │    8088: 00000000001f8760    10 FUNC    GLOBAL DEFAULT   12 H5O_get_oh_version
│ │ │    8089: 0000000000189bb0  2663 FUNC    GLOBAL DEFAULT   12 H5G__traverse_special
│ │ │    8090: 0000000000466800   136 OBJECT  GLOBAL DEFAULT   23 H5HF_FSPACE_SECT_CLS_INDIRECT
│ │ │    8091: 00000000003321a0  2295 FUNC    GLOBAL DEFAULT   12 H5T__conv__Float16_int
│ │ │    8092: 000000000012e700   877 FUNC    GLOBAL DEFAULT   12 H5F__super_ext_remove_msg
│ │ │    8093: 00000000000c5530    34 FUNC    GLOBAL DEFAULT   12 H5D__chunk_mem_realloc
│ │ │    8094: 000000000036cd10   139 FUNC    GLOBAL DEFAULT   12 H5VL_free_wrap_ctx
│ │ │ +  8095: 00000000003f75a0  4848 OBJECT  GLOBAL DEFAULT   14 H5build_settings
│ │ │ -  8095: 00000000003f75a0  4849 OBJECT  GLOBAL DEFAULT   14 H5build_settings
│ │ │    8096: 0000000000385ee0   105 FUNC    GLOBAL DEFAULT   12 H5VL__native_datatype_close
│ │ │    8097: 00000000002b24d0    27 FUNC    GLOBAL DEFAULT   12 H5T_get_actual_type
│ │ │    8098: 000000000023e0c0   589 FUNC    GLOBAL DEFAULT   12 H5Pmodify_filter
│ │ │    8099: 0000000000124d90   127 FUNC    GLOBAL DEFAULT   12 H5F__post_open
│ │ │    8100: 000000000010e960   458 FUNC    GLOBAL DEFAULT   12 H5EA__hdr_dest
│ │ │    8101: 000000000007dd10    13 FUNC    GLOBAL DEFAULT   12 H5AC_cache_image_pending
│ │ │    8102: 0000000000455c20   104 OBJECT  GLOBAL DEFAULT   20 H5AC_EARRAY_HDR
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -14837,15 +14837,15 @@
│ │ │         SUMMARY OF THE HDF5 CONFIGURATION
│ │ │         =================================
│ │ │  General Information:
│ │ │  -------------------
│ │ │                     HDF5 Version: 1.14.6
│ │ │                    Configured on: 1980-01-01
│ │ │                    Configured by: Unix Makefiles
│ │ │ +                    Host system: Linux-6.18.5
│ │ │ -                    Host system: Linux-6.12.60
│ │ │                Uname information: Linux
│ │ │                         Byte sex: 
│ │ │               Installation point: /nix/store/vrz634fxkqla5afcynsrpz6grppv5agm-hdf5-cpp-1.14.6
│ │ │  Compiling Options:
│ │ │  ------------------
│ │ │                       Build Mode: Release
│ │ │                Debugging Symbols: OFF
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -1732,15 +1732,15 @@
│ │ │  	mov    %r8d,%edx
│ │ │  	sub    %r8d,%eax
│ │ │  	rol    $0x4,%edx
│ │ │  	xor    %eax,%edx
│ │ │  	lea    (%r8,%rdi,1),%eax
│ │ │  	cmp    $0xc,%rsi
│ │ │  	ja     60b10 <H5_checksum_lookup3+0x20>
│ │ │ +	lea    0x397c97(%rip),%r8        
│ │ │ -	lea    0x397c9b(%rip),%r8        
│ │ │  	movslq (%r8,%rsi,4),%rsi
│ │ │  	add    %r8,%rsi
│ │ │  	jmp    *%rsi
│ │ │  	movzbl 0xb(%rcx),%esi
│ │ │  	shl    $0x18,%esi
│ │ │  	add    %esi,%edx
│ │ │  	movzbl 0xa(%rcx),%esi
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -18280,303 +18280,303 @@
│ │ │    0x003f7650 20202020 2020436f 6e666967 75726564       Configured
│ │ │    0x003f7660 206f6e3a 20313938 302d3031 2d30310a  on: 1980-01-01.
│ │ │    0x003f7670 20202020 20202020 20202020 20202020                 
│ │ │    0x003f7680 2020436f 6e666967 75726564 2062793a   Configured by:
│ │ │    0x003f7690 20556e69 78204d61 6b656669 6c65730a  Unix Makefiles.
│ │ │    0x003f76a0 20202020 20202020 20202020 20202020                 
│ │ │    0x003f76b0 20202020 486f7374 20737973 74656d3a     Host system:
│ │ │ +  0x003f76c0 204c696e 75782d36 2e31382e 350a2020  Linux-6.18.5.  
│ │ │ +  0x003f76d0 20202020 20202020 20202020 556e616d             Unam
│ │ │ +  0x003f76e0 6520696e 666f726d 6174696f 6e3a204c e information: L
│ │ │ +  0x003f76f0 696e7578 0a202020 20202020 20202020 inux.           
│ │ │ +  0x003f7700 20202020 20202020 20202020 42797465             Byte
│ │ │ +  0x003f7710 20736578 3a200a20 20202020 20202020  sex: .         
│ │ │ +  0x003f7720 20202020 496e7374 616c6c61 74696f6e     Installation
│ │ │ +  0x003f7730 20706f69 6e743a20 2f6e6978 2f73746f  point: /nix/sto
│ │ │ +  0x003f7740 72652f76 727a3633 3466786b 716c6135 re/vrz634fxkqla5
│ │ │ +  0x003f7750 61666379 6e737270 7a366772 70707635 afcynsrpz6grppv5
│ │ │ +  0x003f7760 61676d2d 68646635 2d637070 2d312e31 agm-hdf5-cpp-1.1
│ │ │ +  0x003f7770 342e360a 0a436f6d 70696c69 6e67204f 4.6..Compiling O
│ │ │ +  0x003f7780 7074696f 6e733a0a 2d2d2d2d 2d2d2d2d ptions:.--------
│ │ │ +  0x003f7790 2d2d2d2d 2d2d2d2d 2d2d0a20 20202020 ----------.     
│ │ │ -  0x003f76c0 204c696e 75782d36 2e31322e 36300a20  Linux-6.12.60. 
│ │ │ -  0x003f76d0 20202020 20202020 20202020 20556e61              Una
│ │ │ -  0x003f76e0 6d652069 6e666f72 6d617469 6f6e3a20 me information: 
│ │ │ -  0x003f76f0 4c696e75 780a2020 20202020 20202020 Linux.          
│ │ │ -  0x003f7700 20202020 20202020 20202020 20427974              Byt
│ │ │ -  0x003f7710 65207365 783a200a 20202020 20202020 e sex: .        
│ │ │ -  0x003f7720 20202020 20496e73 74616c6c 6174696f      Installatio
│ │ │ -  0x003f7730 6e20706f 696e743a 202f6e69 782f7374 n point: /nix/st
│ │ │ -  0x003f7740 6f72652f 76727a36 33346678 6b716c61 ore/vrz634fxkqla
│ │ │ -  0x003f7750 35616663 796e7372 707a3667 72707076 5afcynsrpz6grppv
│ │ │ -  0x003f7760 3561676d 2d686466 352d6370 702d312e 5agm-hdf5-cpp-1.
│ │ │ -  0x003f7770 31342e36 0a0a436f 6d70696c 696e6720 14.6..Compiling 
│ │ │ -  0x003f7780 4f707469 6f6e733a 0a2d2d2d 2d2d2d2d Options:.-------
│ │ │ -  0x003f7790 2d2d2d2d 2d2d2d2d 2d2d2d0a 20202020 -----------.    
│ │ │    0x003f77a0 20202020 20202020 20202020 20202020
```
### Notify maintainers

@markuskowa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482304
