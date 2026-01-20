From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: rav1e
Date: Tue, 20 Jan 2026 13:49:05 +0000
Message-ID: <481951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481951
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e4bae1bd10c9c57b2cf517953ab70060a828ee6f

### Introduction

Building **rav1e** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A rav1e && nix-build '<nixpkgs>' -A rav1e --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#rav1e && nix build nixpkgs#rav1e --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A rav1e)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#rav1e)
```
### Diffoscope log

https://reproducibility.nixos.social/diffoscope/rav1e-e4bae1bd
```console
│ │ ├── +++ rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.05.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.06.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.06.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.07.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.07.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.08.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.08.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.09.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.rustc_demangle-17062cb01092368a.rustc_demangle.242008fe175d7a9b-cgu.09.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.scan_fmt-6065bf0d76d5dbc4.scan_fmt.cb08e0fa34275ff9-cgu.0.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.scan_fmt-6065bf0d76d5dbc4.scan_fmt.cb08e0fa34275ff9-cgu.0.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.scan_fmt-6065bf0d76d5dbc4.scan_fmt.cb08e0fa34275ff9-cgu.1.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.scan_fmt-6065bf0d76d5dbc4.scan_fmt.cb08e0fa34275ff9-cgu.1.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.00.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.00.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.01.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.01.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.02.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.02.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.03.rcgu.o.0208e8b.rcgu.o
│ │ ├── +++ rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.03.rcgu.o.1b97btw.rcgu.o
│ │ │┄ Files identical despite different names
│ │ │   --- rav1e.std-e8f892e314f30e36.std.be2ea12946219927-cgu.04.rcgu.o.0208e8b.rcgu.o
```
### Notify maintainers

@getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481951
