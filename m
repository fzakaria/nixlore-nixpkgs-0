From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 13:38:42 +0000
Message-ID: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #482012

Adds setup hook for a [cargo-c](https://crates.io/crates/cargo-c) cargo applet.

The applet allows one to generate a header, pkg-config file and a cdynlib with nothing but cargo (no need for extra build systems like Meson). The sequence of cargo-c commands is always the same:

```bash
cargo cbuild
cargo ctest
cargo cinstall
```

## Changes to existing derivations

Derivations that previously invoked cargo-c inside the `buildPhase` (like hdr10plus and libdovi), thus disabling `cargoBuildHook`, now have to disable `cargoBuildHook` explicitly via `dontCargoBuild = true;` (same goes for `cargoCheckHook` and `cargoInstallHook`).

Derivations that invoked cargo-c inside the `postBuild` don't need any additional modifications.

## TODO

- [x] Rebuild affected derivations:
  - [x] [hdr10plus](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/hd/hdr10plus/package.nix#L79)
  - [x] [libdovi](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/li/libdovi/package.nix#L30)
  - [x] [rav1e](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/ra/rav1e/package.nix#L46)
  - [x] [rustls-ffi](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/ru/rustls-ffi/package.nix#L45)
  - [x] [yara-x](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/ya/yara-x/package.nix#L34)
- [ ] Add tests?
- [ ] Document this setup hook.
- [ ] Run `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [ ] Test cross-compilation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482280
base-commit: 655d632475aab9d431e81cbcec8c361e4233bb82
