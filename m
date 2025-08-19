From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: lvm2.man (run path)
Date: Tue, 19 Aug 2025 08:07:50 +0000
Message-ID: <434933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434933
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d8a217c3eab4e12033dc4a0f6d23c

### Introduction

Building **lvm2.man** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A lvm2.man && nix-build '<nixpkgs>' -A lvm2.man --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#lvm2^man && nix build nixpkgs#lvm2^man --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A lvm2.man)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#lvm2^man)
```
### Diffoscope log
```console
--- /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man
+++ /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man.check
│   --- /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man/share
├── +++ /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man.check/share
│ │   --- /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man/share/man
│ ├── +++ /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man.check/share/man
│ │ │   --- /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man/share/man/man7
│ │ ├── +++ /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man.check/share/man/man7
│ │ │ │   --- /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man/share/man/man7/lvmautoactivation.7.gz
│ │ │ ├── +++ /nix/store/bfw3fj1zjdfsd6ignlhry7jgdhqs0yf0-lvm2-2.03.33-man.check/share/man/man7/lvmautoactivation.7.gz
│ │ │ │ ├── lvmautoactivation.7
│ │ │ │ │ @@ -172,15 +172,15 @@
│ │ │ │ │  is reserved for udev output.)
│ │ │ │ │  .
│ │ │ │ │  .SS run files
│ │ │ │ │  .
│ │ │ │ │  Autoactivation commands use a number of temp files in
│ │ │ │ │  .I /run/lvm
│ │ │ │ │  (with the expectation that
│ │ │ │ │ +.I /run
│ │ │ │ │ -.I /var/run
│ │ │ │ │  is cleared between boots).
│ │ │ │ │  .
│ │ │ │ │  .TP
│ │ │ │ │  .B pvs_online
│ │ │ │ │  pvscan \-\-cache creates a file here for each PV that is attached.  The file
│ │ │ │ │  is named with the PVID and contains the VG name and device information.
│ │ │ │ │  The existence of the file is used to determine when all PVs for a given VG
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │  
│ │ │ │ │ +  Size: 3039      	Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ -  Size: 3042      	Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │  Device: 254,0	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │  
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@7c6f434c @ajs124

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434933
