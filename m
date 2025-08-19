From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: gawk.man
Date: Tue, 19 Aug 2025 08:30:41 +0000
Message-ID: <434938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434938
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fbcf476f790d8a217c3eab4e12033dc4a0f6d23c

### Introduction

Building **gawk.man** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A gawk.man && nix-build '<nixpkgs>' -A gawk.man --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#gawk^man && nix build nixpkgs#gawk^man --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gawk.man)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#gawk^man)
```
Seems like an instance of #434930

### Diffoscope log
```console
--- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man
+++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check
│   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share
├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share
│ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man
│ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man
│ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man1
│ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man1
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man1/gawk.1.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man1/gawk.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "gawk.1", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "gawk.1", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man1/gawkbug.1.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man1/gawkbug.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "gawkbug.1", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "gawkbug.1", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man1/pm-gawk.1.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man1/pm-gawk.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "pm-gawk.1", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "pm-gawk.1", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3
│ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/filefuncs.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/filefuncs.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "filefuncs.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "filefuncs.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/fnmatch.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/fnmatch.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "fnmatch.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "fnmatch.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/fork.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/fork.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "fork.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "fork.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/inplace.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/inplace.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "inplace.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "inplace.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/ordchr.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/ordchr.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "ordchr.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "ordchr.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/readdir.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/readdir.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "readdir.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "readdir.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/readfile.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/readfile.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "readfile.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "readfile.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/revoutput.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/revoutput.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "revoutput.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "revoutput.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/revtwoway.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/revtwoway.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "revtwoway.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "revtwoway.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/rwarray.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/rwarray.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "rwarray.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "rwarray.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
│ │ │ │   --- /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man/share/man/man3/time.3am.gz
│ │ │ ├── +++ /nix/store/dw6cnjy1ml5mqzi56wkasklyrf0ax4wq-gawk-5.3.2-man.check/share/man/man3/time.3am.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "time.3am", last modified: Tue Aug 19 08:25:46 2025, from Unix
│ │ │ │ │ -gzip compressed data, was "time.3am", last modified: Mon Jul 14 07:52:41 2025, from Unix
```
### Notify maintainers

@dasJ @Conni2461 @helsinki-Jo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434938
