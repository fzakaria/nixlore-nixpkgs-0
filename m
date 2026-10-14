From: "servitacto" <servitacto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] servitacto: init at 1.0.3
Date: Wed, 14 Oct 2026 23:11:25 +0000
Message-ID: <574186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574186
X-GitHub-Login: servitacto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `servitacto`, the desktop client for ServiTacto (field service management software for trade businesses -- HVAC, plumbing, electrical -- that dispatch technicians to job sites). Wraps the pre-built, closed-source Electron AppImage using `appimageTools.wrapType2`, the standard pattern for this kind of proprietary app (no source available to build from).

Build-tested for real locally via a standalone flake (`pkgs.callPackage ./package.nix { }` against a pinned `nixos-unstable` revision) before this PR -- produced a working `result` symlink and the wrapped binary actually launched Electron. Evaluating it through this checkout's own `nix-build -A servitacto` currently hits an unrelated failure in the legacy bootstrap toolchain (`bash-2.05b`/`bootstrap-coreutils-5.0`, via the by-name splicing machinery) on this exact revision -- nothing in that failure chain touches this package, happy to re-test against whatever revision CI picks if that's still an issue there.

## Things done

- Built the package with `nix-build` (or `nix build` if the package is in a flake), on:
  - [x] x86_64-linux
  - [ ] aarch64-linux (not supported -- the upstream AppImage is x86_64-only)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested the newly-built binary (`result/bin/servitacto` launches)
- [x] Added to `maintainers/maintainer-list.nix` in this PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574186
base-commit: ddc4f6e886bd0718488284afd60098838dcbf4ff
