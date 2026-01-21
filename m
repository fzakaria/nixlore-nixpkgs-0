From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: python3Packages.fonttools: builder.py.sketch in otlLib
Date: Wed, 21 Jan 2026 14:20:42 +0000
Message-ID: <482288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482288
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e4bae1bd10c9

### Introduction

Building **python3Packages.fonttools** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A python3Packages.fonttools && nix-build '<nixpkgs>' -A python3Packages.fonttools --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#python3Packages.fonttools && nix build nixpkgs#python3Packages.fonttools --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A python3Packages.fonttools)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#python3Packages.fonttools)
```
### Diffoscope log
```console
--- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1
+++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check
│   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib
├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib
│ │   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib/python3.13
│ ├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib/python3.13
│ │ │   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib/python3.13/site-packages
│ │ ├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib/python3.13/site-packages
│ │ │ │   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib/python3.13/site-packages/fontTools
│ │ │ ├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib/python3.13/site-packages/fontTools
│ │ │ │ │   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib/python3.13/site-packages/fontTools/otlLib
│ │ │ │ ├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib/python3.13/site-packages/fontTools/otlLib
│ │ │ │ │ ├── file list
│ │ │ │ │ │ @@ -1,7 +1,6 @@
│ │ │ │ │ │  __init__.py
│ │ │ │ │ │  __pycache__
│ │ │ │ │ │  builder.py
│ │ │ │ │ │ -builder.py.sketch
│ │ │ │ │ │  error.py
│ │ │ │ │ │  maxContextCalc.py
│ │ │ │ │ │  optimize
│ │ │ │   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib/python3.13/site-packages/fonttools-4.60.1.dist-info
│ │ │ ├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib/python3.13/site-packages/fonttools-4.60.1.dist-info
│ │ │ │ │   --- /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1/lib/python3.13/site-packages/fonttools-4.60.1.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/ccg8pzzn25anak9fxsr46v1l3zrk1rb0-python3.13-fonttools-4.60.1.check/lib/python3.13/site-packages/fonttools-4.60.1.dist-info/RECORD
│ │ │ │ │ @@ -110,15 +110,14 @@
│ │ │ │ │  fontTools/misc/filesystem/_zipfs.py,sha256=i3qolbkDRntB_oL3v79KuEgfVlVojecPBnBA0X04PWc,6301
│ │ │ │ │  fontTools/misc/plistlib/__init__.py,sha256=1HfhHPt3As6u2eRSlFfl6XdnXv_ypQImeQdWIw6wK7Y,21113
│ │ │ │ │  fontTools/misc/plistlib/py.typed,sha256=47DEQpj8HBSa-_TImW-5JCeuQeRkm5NMpJWZG3hSuFU,0
│ │ │ │ │  fontTools/mtiLib/__init__.py,sha256=EzYwNaENLf906h1THBeq6nSRHUKpOAYxuzO9x9PHzh8,46602
│ │ │ │ │  fontTools/mtiLib/__main__.py,sha256=gd8X89jnZOe-752k7uaR1lWoiju-2zIT5Yx35Kl0Xek,94
│ │ │ │ │  fontTools/otlLib/__init__.py,sha256=D2leUW-3gsUTOFcJYGC18edBYjIJ804ut4qitJYWsaQ,45
│ │ │ │ │  fontTools/otlLib/builder.py,sha256=MHuQKul3Nl3vzXmY7Wb6x54ZNbJGUzRUD7-VKpOG7lE,128727
│ │ │ │ │ -fontTools/otlLib/builder.py.sketch,sha256=oQaHg3ls1U3Y5qxFoQ1JRpjhp9q54bDIO8sHwqamno0,2385
│ │ │ │ │  fontTools/otlLib/error.py,sha256=cthuhBuOwZYpkTLi5gFPupUxkXkCHe-L_YgkE7N1wCI,335
│ │ │ │ │  fontTools/otlLib/maxContextCalc.py,sha256=3es4Kt84TaZ49sA2ev1zrlwPJikJCAECx5KavwhyB-I,3175
│ │ │ │ │  fontTools/otlLib/optimize/__init__.py,sha256=UUQRpNkHU2RczCRt-Gz7sEiYE9AQq9BHLXZEOyvsnX4,1530
│ │ │ │ │  fontTools/otlLib/optimize/__main__.py,sha256=BvP472kA9KxBb9RMyyehPNevAfpmgW9MfdazkUiAO3M,104
│ │ │ │ │  fontTools/otlLib/optimize/gpos.py,sha256=htOgSP743DZDUKF3eWAeJ-kdqNYOnpGXdlV-rbEXJ1A,17668
│ │ │ │ │  fontTools/pens/__init__.py,sha256=DJBWmoX_Haau7qlgmvWyfbhSzrX2qL636Rns7CG01pk,75
│ │ │ │ │  fontTools/pens/areaPen.py,sha256=Y1WkmqzcC4z_bpGAR0IZUKrtHFtxKUQBmr5-64_zCOk,1472
│ │ │ │ │ ├── stat {}
│ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │  
│ │ │ │ │ │ -  Size: 30208     	Blocks: 64         IO Block: 4096   regular file
│ │ │ │ │ │ +  Size: 30117     	Blocks: 64         IO Block: 4096   regular file
│ │ │ │ │ │  Device: 254,0	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │  
│ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482288
