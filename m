From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: linux_6_18.modules: vxlan.ko NT_GNU_BUILD_ID
Date: Mon, 26 Jan 2026 10:00:04 +0000
Message-ID: <483932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483932
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

88d3861acdd3d2f0e361767018218e51810df8a1

### Introduction

Building **linux_6_18.modules** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A linux_6_18.modules && nix-build '<nixpkgs>' -A linux_6_18.modules --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#linux_6_18.modules && nix build nixpkgs#linux_6_18.modules --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A linux_6_18.modules)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#linux_6_18.modules)
```
### Diffoscope log
```console
--- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules
+++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check
│   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib
├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib
│ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules
│ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules
│ │ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules/6.18.6
│ │ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules/6.18.6
│ │ │ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules/6.18.6/kernel
│ │ │ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules/6.18.6/kernel
│ │ │ │ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules/6.18.6/kernel/drivers
│ │ │ │ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules/6.18.6/kernel/drivers
│ │ │ │ │ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules/6.18.6/kernel/drivers/net
│ │ │ │ │ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules/6.18.6/kernel/drivers/net
│ │ │ │ │ │ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules/6.18.6/kernel/drivers/net/vxlan
│ │ │ │ │ │ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules/6.18.6/kernel/drivers/net/vxlan
│ │ │ │ │ │ │ │   --- /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules/lib/modules/6.18.6/kernel/drivers/net/vxlan/vxlan.ko.xz
│ │ │ │ │ │ │ ├── +++ /nix/store/cwcppzb7bvspbcnapbxicgpdy9s1xl51-linux-6.18.6-modules.check/lib/modules/6.18.6/kernel/drivers/net/vxlan/vxlan.ko.xz
│ │ │ │ │ │ │ │ ├── vxlan.ko
│ │ │ │ │ │ │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ │ │ │ │ │ │ │ ├── readelf --wide --notes {}
│ │ │ │ │ │ │ │ │ │ @@ -1,13 +1,13 @@
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │  Displaying notes found in: .note.gnu.property
│ │ │ │ │ │ │ │ │ │    Owner                Data size 	Description
│ │ │ │ │ │ │ │ │ │    GNU                  0x00000010	NT_GNU_PROPERTY_TYPE_0	     Properties: AArch64 feature: PAC
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │ │ │ │ │ │ │ │    Owner                Data size 	Description
│ │ │ │ │ │ │ │ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: b24c067341e69a6d4820a8e38382067caaecaaa8
│ │ │ │ │ │ │ │ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 53a578f0502a9797b5aaddcd3efdfa82396de1af
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │  Displaying notes found in: .note.Linux
│ │ │ │ │ │ │ │ │ │    Owner                Data size 	Description
│ │ │ │ │ │ │ │ │ │    Linux                0x00000004	func	  description data: 00 00 00 00 
│ │ │ │ │ │ │ │ │ │    Linux                0x00000001	OPEN	  description data: 00
│ │ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ +  Size: 54244     	Blocks: 112        IO Block: 4096   regular file
│ │ │ │ │ │ │ │ │ -  Size: 54224     	Blocks: 112        IO Block: 4096   regular file
│ │ │ │ │ │ │ │ │  Device: 179,2	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@thoughtpolice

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483932
