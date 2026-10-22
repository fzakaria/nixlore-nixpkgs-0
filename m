From: "joshzcold" <joshzcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] riptide: init at 0.7.0
Date: Thu, 22 Oct 2026 17:33:12 +0000
Message-ID: <577470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577470
X-GitHub-Login: joshzcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Riptide](https://joshzcold.github.io/riptide/) is a keyboard-driven web browser with vim-like bindings, written in Rust on CEF (the Chromium Embedded Framework). Source: https://github.com/joshzcold/riptide. I'm the upstream author and will maintain the package.

This replaces #576938, which GitHub closed after a bad force-push and won't reopen; its review discussion is there. cc @RossSmyth

It builds from source against `cef-binary`, overridden to the CEF build that riptide's `cef` crate pins (154.0.34). CEF 154 no longer ships `libEGL.so` and `libGLESv2.so`, so the override drops `cef-binary`'s two `patchelf` lines for them. The `cef-dll-sys` build script compiles CEF's C++ wrapper with cmake from `CEF_PATH`, as in `graphite`, so the cmake and ninja hooks are disabled.

`checkPhase` runs the unit tests of the crates that don't need a display, and `versionCheckHook` runs `riptide --version`. The Nix store can't hold Chromium's setuid sandbox helper, so the sandbox uses user namespaces.

Upstream builds the same derivation from its flake (`nix build github:joshzcold/riptide#riptide-source`), and its weekly CEF check keeps the pinned CEF values current there.

AI disclosure: I wrote this package with Claude Code (Claude Opus 5.5). Both commits carry an `Assisted-by:` trailer. I reviewed the derivation, and checked it with `nix-build`, `nixfmt`, `nixpkgs-review` and upstream's smoke test (pages, tabs, windows, session restore) run against the result.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577470
base-commit: ccbe490e25a8c9d9ad90b2427972961779c11ea2
