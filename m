From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpq: fails to cross-compile on darwin for linux
Date: Mon, 17 Nov 2025 15:45:01 +0000
Message-ID: <462605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462605
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Cross compiling libpq from aarch64-darwin -> aarch64-linux results in:

```console
error: output '/nix/store/sm4n9fw1zlxfr2r5n4bn9b1y80qs5gxv-libpq-aarch64-unknown-linux-gnu-18.1' is not allowed to refer to the following paths:
/nix/store/qm65c30im1v1kq3izk06y050w65rdgwk-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0
```

### Steps to reproduce

On `nixos-unstable` (`50a96edd8d0db6cc8db57dab6bb6d6ee1f3dc49a`)

Run:

```
nix build -L -f . pkgsCross.aarch64-multiplatform.libpq
```

### Expected behaviour

Should build

### Screenshots

_No response_

### Relevant log output

```console
error: output '/nix/store/sm4n9fw1zlxfr2r5n4bn9b1y80qs5gxv-libpq-aarch64-unknown-linux-gnu-18.1' is not allowed to refer to the following paths:
/nix/store/qm65c30im1v1kq3izk06y050w65rdgwk-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0
```

### Additional context

This used to work until fairly recently. I'll try to bisect what exactly broke it.

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.13.1) 2.32.4`
 - nixpkgs: `/nix/store/ipyw6f3ah05zxy1imaydg5bmr8qmsiyc-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/462605
