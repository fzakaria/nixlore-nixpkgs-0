From: "abiriadev" <abiriadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-linguist: gem extension build warnings
Date: Tue, 15 Jul 2025 10:10:10 +0000
Message-ID: <425375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425375
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It prints some ruby gem-related warning logs every time it is executed. Maybe caused by the `GEM_PATH`?

### Steps to reproduce

Run the below.
```sh
nix run github:NixOS/nixpkgs/e6f23dc08d3624daab7094b701aa3954923c6bbb#github-linguist
```
If you don't use flakes by default,
```sh
nix \
  --extra-experimental-features nix-command \
  --extra-experimental-features flakes \
  run github:NixOS/nixpkgs/e6f23dc08d3624daab7094b701aa3954923c6bbb#github-linguist
```
### Expected behaviour

Should not print any logs. You can quickly see the expected behavior by running below.
```sh
docker run --rm -v .:/repo crazymax/linguist`
```
### Screenshots

https://github.com/user-attachments/assets/5206c2f1-0c51-410d-ade2-6aa3fc8ae565

### Relevant log output
```console
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
```
### Additional context

The package has been added recently in #402831.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.94, NixOS, 24.11 (Vicuna), 24.11.20250623.1f426f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/lzl7szjpv2sqvl52lwmki4b5i6jy96dr-source`

### Notify maintainers

@Cryolitia

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425375
