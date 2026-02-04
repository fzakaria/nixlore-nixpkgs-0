From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: fex
Date: Wed, 04 Feb 2026 12:36:07 +0000
Message-ID: <486904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486904
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e7aecd2dbde47df2425aac05330cd1bb952a59cd

### Introduction

`fex` is not reproducible ~~due to its usage of a vendored jemalloc, which by default uses the build machine's page size (which appears to be 4KB for Hydra). On systems with a page size of 16KB (Raspberry Pi 5, Apple Silicon machines), the page size will be different, thus the build of jemalloc will be different, and thus, the build of fex will be different.~~ (not true, see comment)

Additionally after inspecting the diffoscope logs, the manpages include the current date.

### Steps to reproduce

Reproducing requires a machine with a different page size.

### 1. Build FEX
```sh
nix build github:nixos/nixpkgs/e7aecd2dbde47df2425aac05330cd1bb952a59cd#legacyPackages.aarch64-linux.fex # this will fetch from Hydra
nix build github:nixos/nixpkgs/e7aecd2dbde47df2425aac05330cd1bb952a59cd#legacyPackages.aarch64-linux.fex --rebuild --keep-failed
# expected output
error: derivation '/nix/store/v6vy2id9yfgwsp3qywkgb64ych53qd9v-fex-2601.drv' may not be deterministic: output '/nix/store/8adpl091izff9zkfvi2wz4qfc771gxfp-fex-2601' differs from '/nix/store/8adpl091izff9zkfvi2wz4qfc771gxfp-fex-2601.check'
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
The produced Diffoscope log is 224 MB. I cannot copy-paste it or upload it directly to GitHub.
```
### Notify maintainers

@andre4ik3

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486904
