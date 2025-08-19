From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: bzip2.man
Date: Tue, 19 Aug 2025 11:14:09 +0000
Message-ID: <434960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434960
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d8a217c3eab4e12033dc4a0f6d23c

### Introduction

Building **bzip2.man** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A bzip2.man && nix-build '<nixpkgs>' -A bzip2.man --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#bzip2^man && nix build nixpkgs#bzip2^man --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A bzip2.man)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#bzip2^man)
```
Looks like an instance of #434930

### Diffoscope log
```console
--- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man
+++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check
│   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share
├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share
│ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man
│ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man
│ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1
│ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bunzip2.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bunzip2.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bunzip2.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bunzip2.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzcat.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzcat.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzcat.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzcat.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzcmp.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzcmp.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzcmp.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzcmp.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzdiff.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzdiff.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzdiff.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzdiff.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzegrep.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzegrep.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzegrep.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzegrep.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzfgrep.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzfgrep.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzfgrep.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzfgrep.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzgrep.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzgrep.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzgrep.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzgrep.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzip2.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzip2.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzip2.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzip2.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzless.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzless.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzless.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzless.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
│ │ │ │   --- /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man/share/man/man1/bzmore.1.gz
│ │ │ ├── +++ /nix/store/drwncd37nz881wnc8l6czx6ybwfcrin6-bzip2-1.0.8-man.check/share/man/man1/bzmore.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "bzmore.1", last modified: Tue Aug 19 11:11:57 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "bzmore.1", last modified: Mon Jul 14 07:52:00 2025, from Unix
```
### Notify maintainers

@Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434960
