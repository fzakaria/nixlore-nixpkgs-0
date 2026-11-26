From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: guile_3_0
Date: Thu, 26 Nov 2026 21:51:44 +0000
Message-ID: <593872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593872
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e5b3bf8bb8544f9d4714eb3c393c6b519023795f

### Introduction

Building **guile_3_0** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A guile_3_0 && nix-build '<nixpkgs>' -A guile_3_0 --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#guile_3_0 && nix build nixpkgs#guile_3_0 --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A guile_3_0)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#guile_3_0)
```
### Diffoscope log
```console
--- /nix/store/d36a9lq4n5hl6i44zlqbw5ryvmpq4m9a-guile-3.0.11
+++ /nix/store/d36a9lq4n5hl6i44zlqbw5ryvmpq4m9a-guile-3.0.11.check
│   --- /nix/store/d36a9lq4n5hl6i44zlqbw5ryvmpq4m9a-guile-3.0.11/lib
├── +++ /nix/store/d36a9lq4n5hl6i44zlqbw5ryvmpq4m9a-guile-3.0.11.check/lib
│ ├── file list
│ │ @@ -1,6 +1,6 @@
│ │  guile
│ │ +libguile-3.0*-gdb.scm
│ │  libguile-3.0.la
│ │  libguile-3.0.so
│ │  libguile-3.0.so.1
│ │ +libguile-3.0.so.1.7.1
│ │ -libguile-3.0.so.1.7.1
│ │ -libguile-3.0.so.1.7.1-gdb.scm
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593872
