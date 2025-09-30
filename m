From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: amd-blis
Date: Tue, 30 Sep 2025 23:59:26 +0000
Message-ID: <447615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447615
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

4dd008c9febccc84d8299305121bba12580e09fd

### Introduction

Building amd-blis multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A amd-blis && nix-build '<nixpkgs>' -A amd-blis --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#amd-blis && nix build nixpkgs#amd-blis --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A amd-blis)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#amd-blis)
```
### Diffoscope log
```console
--- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1
+++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check
│   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/lib
├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/lib
│ │   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/lib/libblis-mt.so.5.1.0
│ ├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/lib/libblis-mt.so.5.1.0
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -9388,15 +9388,15 @@
│ │ │  Default NC is non-multiple of NR for one or more datatypes.
│ │ │  Maximum NC is non-multiple of NR for one or more datatypes.
│ │ │  Default KC is non-multiple of KR for one or more datatypes.
│ │ │  Maximum KC is non-multiple of KR for one or more datatypes.
│ │ │  bli_getopt(): **error**: option character '%c' missing from option string "%s"
│ │ │  bli_getopt(): **error**: option character '%c' is missing an argument (end of argv)
│ │ │  bli_getopt(): **error**: option character '%c' is missing an argument (next element of argv is option '%c')
│ │ │ +AOCL-BLAS 5.1.0 Build 20250930
│ │ │ -AOCL-BLAS 5.1.0 Build 20250831
│ │ │    block address (aligned): %p
│ │ │  rntm contents	       |   nt  jc  pc  ic  jr  ir
│ │ │  autofac, blis_mt? %1d, %1d | %4d%4d%4d%4d%4d%4d
│ │ │  bli_sba_acquire(): ** pool block_size is %d but req_size is %d.
│ │ │  frame/base/check/bli_obj_check.c
│ │ │  frame/base/check/bli_part_check.c
│ │ │   Invalid trans setting bli_diMatCopy_ct() %ld %ld %ld %ld
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -1095,15 +1095,15 @@
│ │ │    0x00b5e440 206f7074 696f6e20 63686172 61637465  option characte
│ │ │    0x00b5e450 72202725 63272069 73206d69 7373696e r '%c' is missin
│ │ │    0x00b5e460 6720616e 20617267 756d656e 7420286e g an argument (n
│ │ │    0x00b5e470 65787420 656c656d 656e7420 6f662061 ext element of a
│ │ │    0x00b5e480 72677620 6973206f 7074696f 6e202725 rgv is option '%
│ │ │    0x00b5e490 6327290a 00000000 414f434c 2d424c41 c').....AOCL-BLA
│ │ │    0x00b5e4a0 5320352e 312e3020 4275696c 64203230 S 5.1.0 Build 20
│ │ │ +  0x00b5e4b0 32353039 33300000 2020626c 6f636b20 250930..  block 
│ │ │ -  0x00b5e4b0 32353038 33310000 2020626c 6f636b20 250831..  block 
│ │ │    0x00b5e4c0 61646472 65737320 28616c69 676e6564 address (aligned
│ │ │    0x00b5e4d0 293a2025 700a0000 726e746d 20636f6e ): %p...rntm con
│ │ │    0x00b5e4e0 74656e74 73092020 20202020 207c2020 tents.       |  
│ │ │    0x00b5e4f0 206e7420 206a6320 20706320 20696320  nt  jc  pc  ic 
│ │ │    0x00b5e500 206a7220 2069720a 00000000 00000000  jr  ir.........
│ │ │    0x00b5e510 6175746f 6661632c 20626c69 735f6d74 autofac, blis_mt
│ │ │    0x00b5e520 3f202531 642c2025 3164207c 20253464 ? %1d, %1d | %4d
│   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/share
├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/share
│ │   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/share/blis
│ ├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/share/blis
│ │ │   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/share/blis/config.mk
│ │ ├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/share/blis/config.mk
│ │ │ @@ -35,15 +35,15 @@
│ │ │  
│ │ │  # Only include this block of code once
│ │ │  ifndef CONFIG_MK_INCLUDED
│ │ │  CONFIG_MK_INCLUDED := yes
│ │ │  
│ │ │  # The version string. This could be the official string or a custom
│ │ │  # string forced at configure-time.
│ │ │ -VERSION           := AOCL-BLAS 5.1.0 Build 20250831
│ │ │ +VERSION           := AOCL-BLAS 5.1.0 Build 20250930
│ │ │  
│ │ │  # The shared library .so major and minor.build version numbers.
│ │ │  SO_MAJOR          := 5
│ │ │  SO_MINORB         := 1.0
│ │ │  SO_MMB            := $(SO_MAJOR).$(SO_MINORB)
│ │ │  
│ │ │  # The name of the configuration family.
│ │   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/share/pkgconfig
│ ├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/share/pkgconfig
│ │ │   --- /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/share/pkgconfig/blis-mt.pc
│ │ ├── +++ /nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1.check/share/pkgconfig/blis-mt.pc
│ │ │ @@ -1,11 +1,11 @@
│ │ │  prefix=/nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1
│ │ │  exec_prefix=/nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1
│ │ │  libdir=/nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/lib
│ │ │  includedir=/nix/store/xnzf9cv9l7a4srmprv3880dkkbd2v87k-amd-blis-5.1/include
│ │ │  
│ │ │  Name: BLIS
│ │ │  Description: BLAS-like Library Instantiation Software Framework
│ │ │ -Version: AOCL-BLAS 5.1.0 Build 20250831
│ │ │ +Version: AOCL-BLAS 5.1.0 Build 20250930
│ │ │  Libs: -L${libdir} -lblis-mt
│ │ │  Libs.private:  -lm -lpthread  -Wl,-rpath,'/lib/amdzen' -Wl,-rpath,'/../../../../lib/amdzen' -fopenmp -lrt
│ │ │  Cflags: -I${includedir}/blis
```
### Notify maintainers

@markuskowa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447615
