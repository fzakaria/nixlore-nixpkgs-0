From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: hscolour
Date: Tue, 26 Aug 2025 14:51:12 +0000
Message-ID: <437136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437136
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5

### Introduction

Building hscolour multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command using the new command line style:
```
nix build github:nixos/nixpkgs/3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5#hscolour && nix build github:nixos/nixpkgs/3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5#hscolour --rebuild --keep-failed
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
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive /nix/store/vakq6754bqfv7ckcqxmnfcqwwp7rwvp2-hscolour-1.25 /nix/store/vakq6754bqfv7ckcqxmnfcqwwp7rwvp2-hscolour-1.25.check
```
[diffoscope-output-hscolour.log](https://github.com/user-attachments/files/21990098/diffoscope-output-hscolour.log)

### 3. Examine the build log

To examine the build log, using the new command line style:
```
nix log $(nix path-info --derivation github:nixos/nixpkgs/3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5#hscolour)
```
### Diffoscope log
```console

```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437136
