From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: kdePackages.kate
Date: Tue, 19 Aug 2025 17:21:43 +0000
Message-ID: <435053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435053
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d8a217c3eab4e12033dc4a0f6d23c

### Introduction

Building **kate** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A kdePackages.kate && nix-build '<nixpkgs>' -A kdePackages.kate --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#kdePackages.kate && nix build nixpkgs#kdePackages.kate --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A kdePackages.kate)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#kdePackages.kate)
```
### Diffoscope log
```console
--- /nix/store/xyvifpqmlpxaqlip11ddrccf74k0q473-kate-25.04.3
+++ /nix/store/xyvifpqmlpxaqlip11ddrccf74k0q473-kate-25.04.3.check
│   --- /nix/store/xyvifpqmlpxaqlip11ddrccf74k0q473-kate-25.04.3/lib
├── +++ /nix/store/xyvifpqmlpxaqlip11ddrccf74k0q473-kate-25.04.3.check/lib
│ │   --- /nix/store/xyvifpqmlpxaqlip11ddrccf74k0q473-kate-25.04.3/lib/libkateprivate.so.25.04.3
│ ├── +++ /nix/store/xyvifpqmlpxaqlip11ddrccf74k0q473-kate-25.04.3.check/lib/libkateprivate.so.25.04.3
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.property
│ │ │    Owner                Data size 	Description
│ │ │    GNU                  0x00000020	NT_GNU_PROPERTY_TYPE_0	     Properties: x86 feature used: x86, XMM, x86 ISA used: x86-64-baseline
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: d85fffef7348aeb4f43b734da05b297cae82f329
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: e44da42f4e30eac5a818303870439e8168db27e5
```
### Notify maintainers

@NixOS/qt-kde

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435053
