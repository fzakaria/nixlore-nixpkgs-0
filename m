From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat: incorrect source hash
Date: Tue, 09 Dec 2025 07:00:40 +0000
Message-ID: <469208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469208
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

First discovered on aarch64 NixOS 25.11 device, WeChat does not build on aarch64 platforms:
```
error: hash mismatch in fixed-output derivation '/nix/store/fz13abf1y3dmgdd7rxs7lazay6cczxdf-WeChatLinux_arm64.AppImage.drv':
        likely URL: https://web.archive.org/web/20251106024910/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage
         specified: sha256-/d5crM6IGd0k0fSlBSQx4TpIVX/8iib+an0VMkWMNdw=
            got:    sha256-qkNLA8nILsIi2ciIzr9pb3PejhbEvZ5fe4GlmjyjrEI=
```
### Steps to reproduce

Following are retested on x64 system:
```
# x64 builds
NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#wechat
# aarch64 won't, and cross compilation reported the same calculated hash as native aarch64
NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'with import <nixpkgs> { crossSystem = { config = "aarch64-unknown-linux-gnu"; }; }; wechat'
```
### Expected behaviour

Package built.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Introduced in #459012.

Not quite sure how to cross compile with local nixpkgs with fixed hash. I keep getting bubblewrap errors.

### System metadata

fetching path input 'path:/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, i686-windows, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/excalibur/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/excalibur/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/excalibur/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/excalibur/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`

### Notify maintainers

@Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469208
