From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: spandsp: timestamps in .tif files
Date: Thu, 15 Jan 2026 08:42:44 +0000
Message-ID: <480293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480293
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fb7944c166a3

### Introduction

Building **spandsp** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A spandsp && nix-build '<nixpkgs>' -A spandsp --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#spandsp && nix build nixpkgs#spandsp --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A spandsp)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#spandsp)
```
### Diffoscope log
```console
--- /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6
+++ /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6.check
│   --- /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6/share
├── +++ /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6.check/share
│ │   --- /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6/share/R1200_1200_A3.tif
│ ├── +++ /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6.check/share/R1200_1200_A3.tif
│ │ @@ -4440,9 +4440,9 @@
│ │  00011570: 0100 3201 0200 1400 0000 e815 0100 3c01  ..2...........<.
│ │  00011580: 0200 0a00 0000 b215 0100 4701 0300 0100  ..........G.....
│ │  00011590: 0000 0000 0000 0000 0000 b004 0000 0100  ................
│ │  000115a0: 0000 b004 0000 0100 0000 7370 616e 6473  ..........spands
│ │  000115b0: 7000 6c6f 6361 6c68 6f73 7400 426c 616e  p.localhost.Blan
│ │  000115c0: 6b20 7465 7374 2069 6d61 6765 0000 736f  k test image..so
│ │  000115d0: 6674 2d73 7769 7463 682e 6f72 6700 7465  ft-switch.org.te
│ │ +000115e0: 7374 2064 6174 6100 3230 3236 2f30 312f  st data.2026/01/
│ │ +000115f0: 3135 2030 383a 3337 3a31 3600            15 08:37:16.
│ │ -000115e0: 7374 2064 6174 6100 3230 3235 2f31 322f  st data.2025/12/
│ │ -000115f0: 3137 2031 313a 3436 3a35 3800            17 11:46:58.
│ │   --- /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6/share/R1200_1200_A4.tif
│ ├── +++ /nix/store/f2ml4mx1k69byijv3h8lrv793fb78vg1-spandsp-0.0.6.check/share/R1200_1200_A4.tif
│ │ @@ -2526,9 +2526,9 @@
│ │  00009dd0: 3201 0200 1400 0000 469e 0000 3c01 0200  2.......F...<...
│ │  00009de0: 0a00 0000 109e 0000 4701 0300 0100 0000  ........G.......
│ │  00009df0: 0000 0000 0000 0000 b004 0000 0100 0000  ................
│ │  00009e00: b004 0000 0100 0000 7370 616e 6473 7000  ........spandsp.
│ │  00009e10: 6c6f 6361 6c68 6f73 7400 426c 616e 6b20  localhost.Blank 
│ │  00009e20: 7465 7374 2069 6d61 6765 0000 736f 6674  test image..soft
│ │  00009e30: 2d73 7769 7463 682e 6f72 6700 7465 7374  -switch.org.test
│ │ +00009e40: 2064 6174 6100 3230 3236 2f30 312f 3135   data.2026/01/15
│ │ +00009e50: 2030 383a 3337 3a31 3600                  08:37:16.
│ │ -00009e40: 2064 6174 6100 3230 3235 2f31 322f 3137   data.2025/12/17
│ │ -00009e50: 2031 313a 3436 3a35 3800                  11:46:58.

(etc)
```
### Notify maintainers

@misuzu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480293
