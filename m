From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia fabricmanager
Date: Wed, 13 May 2026 17:52:44 +0000
Message-ID: <519867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519867
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Trying to install nvidia drivers on my nixos server, after setting `hardware.nvidia.datacenter.enable` to true, I get this hash mismatch:
```
error: build of '/nix/store/qibpay5ly50yrpxlq5i8bz8fmdi3f3il-fabricmanager-linux-x86_64-580.159.03-archive.tar.xz.drv' on '<my remote builder>' failed: hash mismatch in fixed-output derivation '/nix/store/qibpay5ly50yrpxlq5i8bz8fmdi3f3il-fabricmanager-linux-x86_64-580.159.03-archive.tar.xz.drv':
         specified: sha256-L/HKInyd0Eqz7F5BhWfcABi83rr7mBxyIBtvRvApeVA=
            got:    sha256-wAmOTyGR6oxoYk5znEdOgRv0nYuAxO7Gl/wUDlx8Y88=
error: Cannot build '/nix/store/qibpay5ly50yrpxlq5i8bz8fmdi3f3il-fabricmanager-linux-x86_64-580.159.03-archive.tar.xz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0mnmf33wglbssg6nsbw8pmvplnmvbwn1-fabricmanager-linux-x86_64-580.159.03-archive.tar.xz
```
The hash was last recently updated in https://github.com/NixOS/nixpkgs/pull/515826

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
See above.
```
### Additional context

_No response_

### System metadata

I use a remote builder, local machine is

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.19.0) 2.34.6`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

Remote builder is

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519867
