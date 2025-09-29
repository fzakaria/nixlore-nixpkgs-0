From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: aerospike
Date: Mon, 29 Sep 2025 20:49:14 +0000
Message-ID: <447299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447299
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e0ee9c6b2fe83e25384ee1e7850f4b9fc4389849

### Introduction

Building `aerospike` multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A aerospike && nix-build '<nixpkgs>' -A aerospike --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#aerospike && nix build nixpkgs#aerospike --rebuild --keep-failed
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
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10 /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10.check
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A aerospike)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#aerospike)
```
### Diffoscope log
```console
--- /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10
+++ /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10.check
│   --- /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10/bin
├── +++ /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10.check/bin
│ │   --- /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10/bin/asd
│ ├── +++ /nix/store/m77ysy6nj0gsiz2pnbmav5ys8a3b5zmg-aerospike-server-8.0.0.10.check/bin/asd
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -16972,15 +16972,15 @@
│ │ │  generation=
│ │ │  N12S2ShapeIndex12IteratorBaseE
│ │ │  N19MutableS2ShapeIndex8IteratorE
│ │ │  N7GeoJSON15GeometryHandlerE
│ │ │  18PointRegionHandler
│ │ │  result value type unexpected
│ │ │  Aerospike Community Edition
│ │ │ +Mon Sep 29 18:46:01 UTC 2025
│ │ │ -Sat Sep 27 20:36:09 UTC 2025
│ │ │  8.0.0.10 --abbrev=7
│ │ │  0123456789ABCDEF
│ │ │  ?456789:;<=
│ │ │   !"#$%&'()*+,-./0123
│ │ │  ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/
│ │ │  cache_remove_file
│ │ │  cache_add_file
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -18051,16 +18051,16 @@
│ │ │    0x0079f800 da2cdfff 0b27dfff 0b27dfff 0b27dfff .,...'...'...'..
│ │ │    0x0079f810 0b27dfff da2cdfff 392ddfff 0b27dfff .'...,..9-...'..
│ │ │    0x0079f820 da2cdfff ff2cdfff 00000000 00000000 .,...,..........
│ │ │    0x0079f830 00000000 00000000 756e6b6e 6f776e00 ........unknown.
│ │ │    0x0079f840 7838365f 36340000 00000000 00000000 x86_64..........
│ │ │    0x0079f850 4165726f 7370696b 6520436f 6d6d756e Aerospike Commun
│ │ │    0x0079f860 69747920 45646974 696f6e00 00000000 ity Edition.....
│ │ │ +  0x0079f870 4d6f6e20 53657020 32392031 383a3436 Mon Sep 29 18:46
│ │ │ +  0x0079f880 3a303120 55544320 32303235 00000000 :01 UTC 2025....
│ │ │ -  0x0079f870 53617420 53657020 32372032 303a3336 Sat Sep 27 20:36
│ │ │ -  0x0079f880 3a303920 55544320 32303235 00000000 :09 UTC 2025....
│ │ │    0x0079f890 382e302e 302e3130 202d2d61 62627265 8.0.0.10 --abbre
│ │ │    0x0079f8a0 763d3700 7f90dfff 6090dfff 6090dfff v=7.....`...`...
│ │ │    0x0079f8b0 6090dfff 5890dfff 6090dfff 8990dfff `...X...`.......
│ │ │    0x0079f8c0 6090dfff 6090dfff 9390dfff 6090dfff `...`.......`...
│ │ │    0x0079f8d0 6090dfff 6090dfff 7590dfff 6090dfff `...`...u...`...
│ │ │    0x0079f8e0 6090dfff 6090dfff 6090dfff 6090dfff `...`...`...`...
│ │ │    0x0079f8f0 6090dfff 6090dfff 6090dfff 6090dfff `...`...`...`...
```
### Notify maintainers

@kalbasit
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
GitHub: https://github.com/NixOS/nixpkgs/issues/447299
