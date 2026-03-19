From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] appendOverlays: preserve splicing on empty overlay list
Date: Thu, 19 Mar 2026 13:56:56 +0000
Message-ID: <501313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501313
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- `appendOverlays []` returned `self` (the unspliced inner fixpoint), while `import nixpkgs {}` returns `pkgs.__splicedPackages` (the spliced version via `booter.nix`). This caused packages to lose their `__spliced` attribute after passing through `appendOverlays`, breaking cross-compilation in NixOS modules.
- The NixOS `nixpkgs.nix` module calls `cfg.pkgs.appendOverlays cfg.overlays`, and when no overlays are defined, the empty-list short-circuit returned unspliced packages. This meant `nativeBuildInputs = [ pkgs.makeWrapper ]` in NixOS modules would evaluate the host-platform `makeWrapper` (which throws in cross context) instead of being spliced to `buildPackages.makeWrapper`.
- Fix: return `self.__splicedPackages` instead of `self` for the empty-list case.
- Add a test in `tests.top-level` that asserts `appendOverlays []` preserves `__spliced` on cross packages.

## Context

When evaluating NixOS modules with cross-compiled nixpkgs (e.g., `nixpkgs.pkgs = import nixpkgs { system = "x86_64-linux"; crossSystem = "aarch64-linux"; }`), any module using `pkgs.makeWrapper` (or similar spliced packages) in `nativeBuildInputs` would fail with:

```
error: makeWrapper/makeShellWrapper must be in nativeBuildInputs
```

This affected at least `borgbackup`, `mopidy`, `osquery`, `ldap`, `xl2tpd`, `apcupsd`, `knot`, `dgraph`, and many more NixOS modules.

## Test plan

- [x] `tests.top-level.appendOverlaysPreservesSplicing` passes with fix, fails without
- [x] borgbackup NixOS module evaluates with cross nixpkgs
- [x] mopidy NixOS module evaluates with cross nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501313
base-commit: 89c80a93e0efc143e217bece7ba557bb20c7bc81
