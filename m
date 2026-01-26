From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: universal-android-debloater: Crash in wgpu-core
Date: Mon, 26 Jan 2026 19:00:02 +0000
Message-ID: <484118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484118
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The program crashes before spawning a UI.

Also tried on nixos-unstable. I noticed that the package version in the repl is `1.2.0` but the backtrace mentions the path `/build/universal-android-debloater-1.1.2-vendor` so I believe that an additional issue is that vendored dependencies aren't getting updated. (I assume Rust packaging vendors dependencies?)

### Steps to reproduce

Simply run the program.
```
> RUST_BACKTRACE=full nix-shell -p universal-android-debloater --run uad-ng
2026-01-26 19:49:15 WARN  [/build/universal-android-debloater-1.1.2-vendor/winit
-0.29.15/src/platform_impl/linux/x11/xdisplay.rs:124] error setting XSETTINGS; X
ft options won't reload automatically

thread 'main' (82043) panicked at /build/universal-android-debloater-1.1.2-vendo
r/wgpu-core-0.19.4/src/instance.rs:521:39:
called `Option::unwrap()` on a `None` value
stack backtrace:
   0:     0x561aff37a135 - <std::sys::backtrace::BacktraceLock::print::DisplayBa
cktrace as core::fmt::Display>::fmt::h97fb6610f56dfc08
   1:     0x561aff00fddf - core::fmt::write::h9136135b32f30016
   2:     0x561aff38d86b - std::io::Write::write_fmt::h88f642fc161ea70b
   3:     0x561aff38a4af - std::panicking::panic_with_hook::hf5deea2fc5d79056
   4:     0x561aff37a575 - std::panicking::panic_handler::{{closure}}::h3678cfe4
e749a213
   5:     0x561aff37a509 - std::sys::backtrace::__rust_end_short_backtrace::hf98
377857d9e9cf7
   6:     0x561aff386f9c - __rustc[bd3b3f48d2381c32]::rust_begin_unwind
   7:     0x561aff01161f - core::panicking::panic_fmt::hf6e3d461535f5ca9
   8:     0x561aff0116bb - core::panicking::panic::h512bf16e8d388761
   9:     0x561aff00c808 - core::option::unwrap_failed::hd875456de9a1cb1a
  10:     0x561aff5159b5 - <T as wgpu::context::DynContext>::instance_create_sur
face::hf60cc0f94442cfcf
  11:     0x561afef3250b - wgpu::Instance::create_surface::h03cb27666f2192cb
  12:     0x561afeedd5f7 - iced_winit::application::run::h730825a712878d5b
  13:     0x561afef6ebff - uad_ng::main::hc1656c971db78818
  14:     0x561afef196c3 - std::sys::backtrace::__rust_begin_short_backtrace::h7
a644a172e3f36ea
/tmp/nix-shell-82019-247085728/rc: line 3: 82043 Aborted                    (cor
e dumped) uad-ng
```
### Expected behaviour

It's supposed to spawn a GUI. I've tried building upstream's master branch and that works fine and it's not much more recent than the latest release.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
> nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3265.3c9db02515ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"autofirma-nix-25.11.tar.gz, home-manager-25.11.tar.gz, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/szmqghdws97jkwl4sszqwpfp03bcmya6-nixos-25.11/nixos`
```
### Notify maintainers

@lavafroth

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484118
