From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: xla.deps
Date: Fri, 06 Nov 2026 01:26:09 +0000
Message-ID: <583842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583842
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

87904c9464107ce6063d0930507b14c632578761 from https://github.com/NixOS/nixpkgs/pull/583831

### Introduction

Building `xla.deps` on `ofborg` and `makemake.ngi.nixos.org` fails with a hash mismatch of that fixed-output derivation.

### Steps to reproduce

### 1. Build the package

`nix -L build -f. xla.deps` on two different computers:
- `ofborg` returns `sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=` as expected
- `makemake.ngi.nixos.org` returns `sha256-q3GWoWkgGYAEqREX/SJ5lM/RqcUC/eJsCgIA6kIM6vg=`

Similar issue: https://github.com/NixOS/nixpkgs/issues/321920

### 2. Compare the build artifacts

ToDo:
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
Not sure if I can retrieve `xla.deps` from `ofborg` or `hydra`:
```console
$ hydra-check --channel nixos-unstable --arch x86_64-linux xla.deps
Build Status for nixpkgs.xla.deps.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.xla.deps.x86_64-linux
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.

Links:
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.xla.deps.x86_64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.xla.deps.x86_64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.xla.deps.x86_64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...
Error: HTTP status client error (404 Not Found) for url (https://hydra.nixos.org/job/nixos/unstable/nixpkgs.xla.deps.x86_64-linux/latest-finished)
```
### 3. Examine the build log

It's a fixed-output derivation.

### Diffoscope log
```console

```
### Notify maintainers

Ping @samuela as maintainer.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583842
