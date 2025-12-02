From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/espanso: wrong package is used with mixed nixpkgs inputs
Date: Tue, 02 Dec 2025 15:54:05 +0000
Message-ID: <467178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467178
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The [recent changes to the espanso module for wayland](https://github.com/NixOS/nixpkgs/pull/423931) fail to take effect if one is mixing their nixpkgs inputs (e.g. using a stable release with an unstable overlay for espanso).

This seems to be due to using `pkgs.espanso-wayland.override` instead of `cfg.package.override`.

### Steps to reproduce

Using a system based on a commit prior to the above PR (e.g. 25.05), try to enable the module on a wayland-based system by using the module (and `espanso.package`) from a more recent commit.

Expect the error:

```
error: function 'anonymous lambda' called with unexpected argument 'securityWrapperPath'
```

### Expected behaviour

Module should build and work even if imported from a different nixpkgs 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

PR incoming

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467178
