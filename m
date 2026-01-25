From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: qt6.qttools
Date: Sun, 25 Jan 2026 10:53:06 +0000
Message-ID: <483607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483607
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

88d3861acdd3d2f0e361767018218e51810df8a1

### Introduction

Building **qt6.qttools** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A qt6.qttools && nix-build '<nixpkgs>' -A qt6.qttools --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#qt6.qttools && nix build nixpkgs#qt6.qttools --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A qt6.qttools)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#qt6.qttools)
```
### Diffoscope log
```console
--- /nix/store/iwyrf453wca1jxfnd9wmsfq06p2p2h71-qttools-6.10.1
+++ /nix/store/iwyrf453wca1jxfnd9wmsfq06p2p2h71-qttools-6.10.1.check/
│   --- /nix/store/iwyrf453wca1jxfnd9wmsfq06p2p2h71-qttools-6.10.1/lib
├── +++ /nix/store/iwyrf453wca1jxfnd9wmsfq06p2p2h71-qttools-6.10.1.check/lib
│ │   --- /nix/store/iwyrf453wca1jxfnd9wmsfq06p2p2h71-qttools-6.10.1/lib/libQt6UiTools.so.6.10.1
│ ├── +++ /nix/store/iwyrf453wca1jxfnd9wmsfq06p2p2h71-qttools-6.10.1.check/lib/libQt6UiTools.so.6.10.1
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,4 +1,4 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: d547b24af29a9f14b89f1732657d5eb6e32c7092
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: d1980b91755b8ec80d9b9c6101e59966178c2cdb
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483607
