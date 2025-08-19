From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: gnutar
Date: Tue, 19 Aug 2025 07:58:09 +0000
Message-ID: <434931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434931
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d8a217c3eab4e12033dc4a0f6d23c

### Introduction

Building **gnutar** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A gnutar && nix-build '<nixpkgs>' -A gnutar --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#gnutar && nix build nixpkgs#gnutar --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gnutar)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#gnutar)
```
This seems like another instance of #434930

### Diffoscope log
```console
--- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35
+++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check
│   --- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35/share
├── +++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check/share
│ │   --- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35/share/man
│ ├── +++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check/share/man
│ │ │   --- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35/share/man/man1
│ │ ├── +++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check/share/man/man1
│ │ │ │   --- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35/share/man/man1/tar.1.gz
│ │ │ ├── +++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check/share/man/man1/tar.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "tar.1", last modified: Tue Aug 19 07:53:10 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "tar.1", last modified: Mon Jul 14 07:52:57 2025, from Unix
│ │ │   --- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35/share/man/man8
│ │ ├── +++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check/share/man/man8
│ │ │ │   --- /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35/share/man/man8/rmt.8.gz
│ │ │ ├── +++ /nix/store/bpn20jn4235mij1372xvpmibgzzpqa3m-gnutar-1.35.check/share/man/man8/rmt.8.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "rmt.8", last modified: Tue Aug 19 07:53:10 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "rmt.8", last modified: Mon Jul 14 07:52:57 2025, from Unix
```
### Notify maintainers

@RossComputerGuy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434931
