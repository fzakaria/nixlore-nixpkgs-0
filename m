From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: kdePackages.kcoreaddons
Date: Mon, 25 Aug 2025 07:24:29 +0000
Message-ID: <436702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436702
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d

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
nix-build '<nixpkgs>' -A kdePackages.kcoreaddons && nix-build '<nixpkgs>' -A kdePackages.kcoreaddons --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#kdePackages.kcoreaddons && nix build nixpkgs#kdePackages.kcoreaddons --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A kdePackages.kcoreaddons)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#kdePackages.kcoreaddons)
```
### Diffoscope log
```console
--- /nix/store/j62zfxs622khm56ql5h0wrmyfbm1h7hx-kcoreaddons-6.17.0
+++ /nix/store/j62zfxs622khm56ql5h0wrmyfbm1h7hx-kcoreaddons-6.17.0.check/
│   --- /nix/store/j62zfxs622khm56ql5h0wrmyfbm1h7hx-kcoreaddons-6.17.0/lib
├── +++ /nix/store/j62zfxs622khm56ql5h0wrmyfbm1h7hx-kcoreaddons-6.17.0.check/lib
│ │   --- /nix/store/j62zfxs622khm56ql5h0wrmyfbm1h7hx-kcoreaddons-6.17.0/lib/libKF6CoreAddons.so.6.17.0
│ ├── +++ /nix/store/j62zfxs622khm56ql5h0wrmyfbm1h7hx-kcoreaddons-6.17.0.check/lib/libKF6CoreAddons.so.6.17.0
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
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 23154e2257e5023789e4dd34834abacb5dab878c
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 0691f131bb3de9186777b0f57ad47955d784f634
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
GitHub: https://github.com/NixOS/nixpkgs/issues/436702
