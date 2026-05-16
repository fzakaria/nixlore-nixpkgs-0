From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: kicadAddons.kikit, kicadAddons.kikit-library
Date: Sat, 16 May 2026 19:13:36 +0000
Message-ID: <521061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521061
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

612b5c80d334443d2dedea9de9c8fe2236b415a6

### Introduction

Building **kicadAddons.kikit** as well as **kicadAddons.kikit-library** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A PACKAGENAME && nix-build '<nixpkgs>' -A PACKAGENAME --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#PACKAGENAME && nix build nixpkgs#PACKAGENAME --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A PACKAGENAME)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#PACKAGENAME)
```
### Diffoscope log
```console
Checking derivation /nix/store/jbqn7jgwj5nj3nifa98lg9dsvc63rns0-kicadaddon-kikit-1.8.0.drv
--- /nix/store/1n8ri0h3ga2w040gm3dc3jgjn9vyaww4-kicadaddon-kikit-1.8.0
+++ /nix/store/1n8ri0h3ga2w040gm3dc3jgjn9vyaww4-kicadaddon-kikit-1.8.0.check
│   --- /nix/store/1n8ri0h3ga2w040gm3dc3jgjn9vyaww4-kicadaddon-kikit-1.8.0/addon.zip
├── +++ /nix/store/1n8ri0h3ga2w040gm3dc3jgjn9vyaww4-kicadaddon-kikit-1.8.0.check/addon.zip
│ ├── zipinfo {}
│ │ @@ -1,7 +1,7 @@
│ │  Zip file size: 9365 bytes, number of entries: 5
│ │ --rw-r--r--  3.0 unx     1373 tx defN 26-May-13 23:55 metadata.json
│ │ -drwxr-xr-x  3.0 unx        0 bx stor 26-May-13 23:55 plugins/
│ │ --rw-r--r--  3.0 unx     2017 tx defN 26-May-13 23:55 plugins/__init__.py
│ │ -drwxr-xr-x  3.0 unx        0 bx stor 26-May-13 23:55 resources/
│ │ --rw-r--r--  3.0 unx     7249 bx defN 26-May-13 23:55 resources/icon.png
│ │ +-rw-r--r--  3.0 unx     1373 tx defN 26-May-16 19:13 metadata.json
│ │ +drwxr-xr-x  3.0 unx        0 bx stor 26-May-16 19:13 plugins/
│ │ +-rw-r--r--  3.0 unx     2017 tx defN 26-May-16 19:13 plugins/__init__.py
│ │ +drwxr-xr-x  3.0 unx        0 bx stor 26-May-16 19:13 resources/
│ │ +-rw-r--r--  3.0 unx     7249 bx defN 26-May-16 19:13 resources/icon.png
│ │  5 files, 10639 bytes uncompressed, 8567 bytes compressed:  19.5%


Checking derivation /nix/store/g06hhi8068hyxxhl8wvqc9d5zvknknn9-kicadaddon-kikit-library-1.8.0.drv
--- /nix/store/l7inhz0ayzyg3b2ybjr9v1z6jgcz6cd3-kicadaddon-kikit-library-1.8.0
+++ /nix/store/l7inhz0ayzyg3b2ybjr9v1z6jgcz6cd3-kicadaddon-kikit-library-1.8.0.check
│   --- /nix/store/l7inhz0ayzyg3b2ybjr9v1z6jgcz6cd3-kicadaddon-kikit-library-1.8.0/addon.zip
├── +++ /nix/store/l7inhz0ayzyg3b2ybjr9v1z6jgcz6cd3-kicadaddon-kikit-library-1.8.0.check/addon.zip
│ ├── zipinfo {}
│ │ @@ -1,14 +1,14 @@
│ │  Zip file size: 12725 bytes, number of entries: 12
│ │ -drwxr-xr-x  3.0 unx        0 bx stor 26-May-14 19:06 footprints/
│ │ -drwxr-xr-x  3.0 unx        0 bx stor 26-May-14 19:06 footprints/kikit.pretty/
│ │ --rw-r--r--  3.0 unx     1287 tx defN 26-May-14 19:06 footprints/kikit.pretty/Tab.kicad_mod
│ │ --rw-r--r--  3.0 unx      351 tx defN 26-May-14 19:06 footprints/kikit.pretty/NPTH.kicad_mod
│ │ --rw-r--r--  3.0 unx      950 tx defN 26-May-14 19:06 footprints/kikit.pretty/Fiducial.kicad_mod
│ │ --rw-r--r--  3.0 unx     1291 tx defN 26-May-14 19:06 footprints/kikit.pretty/Error.kicad_mod
│ │ --rw-r--r--  3.0 unx     1118 tx defN 26-May-14 19:06 footprints/kikit.pretty/Board.kicad_mod
│ │ --rw-r--r--  3.0 unx     1129 tx defN 26-May-14 19:06 metadata.json
│ │ -drwxr-xr-x  3.0 unx        0 bx stor 26-May-14 19:06 resources/
│ │ --rw-r--r--  3.0 unx     7249 bx defN 26-May-14 19:06 resources/icon.png
│ │ -drwxr-xr-x  3.0 unx        0 bx stor 26-May-14 19:06 symbols/
│ │ --rw-r--r--  3.0 unx     4440 tx defN 26-May-14 19:06 symbols/kikit.kicad_sym
│ │ +drwxr-xr-x  3.0 unx        0 bx stor 26-May-16 19:12 footprints/
│ │ +drwxr-xr-x  3.0 unx        0 bx stor 26-May-16 19:12 footprints/kikit.pretty/
│ │ +-rw-r--r--  3.0 unx     1118 tx defN 26-May-16 19:12 footprints/kikit.pretty/Board.kicad_mod
│ │ +-rw-r--r--  3.0 unx     1291 tx defN 26-May-16 19:12 footprints/kikit.pretty/Error.kicad_mod
│ │ +-rw-r--r--  3.0 unx      950 tx defN 26-May-16 19:12 footprints/kikit.pretty/Fiducial.kicad_mod
│ │ +-rw-r--r--  3.0 unx      351 tx defN 26-May-16 19:12 footprints/kikit.pretty/NPTH.kicad_mod
│ │ +-rw-r--r--  3.0 unx     1287 tx defN 26-May-16 19:12 footprints/kikit.pretty/Tab.kicad_mod
│ │ +-rw-r--r--  3.0 unx     1129 tx defN 26-May-16 19:12 metadata.json
│ │ +drwxr-xr-x  3.0 unx        0 bx stor 26-May-16 19:12 resources/
│ │ +-rw-r--r--  3.0 unx     7249 bx defN 26-May-16 19:12 resources/icon.png
│ │ +drwxr-xr-x  3.0 unx        0 bx stor 26-May-16 19:12 symbols/
│ │ +-rw-r--r--  3.0 unx     4440 tx defN 26-May-16 19:12 symbols/kikit.kicad_sym
│ │  12 files, 17815 bytes uncompressed, 10563 bytes compressed:  40.7%
│ ├── zipnote {}
│ │ @@ -1,26 +1,26 @@
│ │  Filename: footprints/
│ │  Comment: 
│ │  
│ │  Filename: footprints/kikit.pretty/
│ │  Comment: 
│ │  
│ │ -Filename: footprints/kikit.pretty/Tab.kicad_mod
│ │ +Filename: footprints/kikit.pretty/Board.kicad_mod
│ │  Comment: 
│ │  
│ │ -Filename: footprints/kikit.pretty/NPTH.kicad_mod
│ │ +Filename: footprints/kikit.pretty/Error.kicad_mod
│ │  Comment: 
│ │  
│ │  Filename: footprints/kikit.pretty/Fiducial.kicad_mod
│ │  Comment: 
│ │  
│ │ -Filename: footprints/kikit.pretty/Error.kicad_mod
│ │ +Filename: footprints/kikit.pretty/NPTH.kicad_mod
│ │  Comment: 
│ │  
│ │ -Filename: footprints/kikit.pretty/Board.kicad_mod
│ │ +Filename: footprints/kikit.pretty/Tab.kicad_mod
│ │  Comment: 
│ │  
│ │  Filename: metadata.json
│ │  Comment: 
│ │  
│ │  Filename: resources/
│ │  Comment:
```
### Notify maintainers

@jfly, @matusf, @eljamm, @ethancedwards8, @phanirithvij, @Prince213, @wegank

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521061
