From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lib.mkPackageVariants: init; openssl: migrate to mkPackageVariants
Date: Wed, 04 Mar 2026 17:17:06 +0000
Message-ID: <496617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: Co-authored by claude code

Adds `lib.mkPackageVariants` to standardize multi-version package management in nixpkgs. Currently, packages like openssl, perl, etc. each reinvent their own variant handling — this provides a shared abstraction for it. Extensive tests added to lib/test/customisation.nix

Inspired by corepkgs' [`mkManyVariants`](https://github.com/ekala-project/corepkgs/blob/master/pkgs/mkManyVariants/default.nix), but adapted for nixpkgs:

| | corepkgs `mkManyVariants` | nixpkgs `mkPackageVariants` |
|---|---|---|
| `callPackage` | Uses internal `callFromScope` | Caller-provided `callPackage`, pre-bound via `splice.nix` (same pattern as `callPackage` itself) |
| `allowAliases` | Reads from `config` directly | Explicit parameter, defaults to `config.allowAliases` in the splice binding |
| Return value | `defaultPackage.override` | `defaultPackage` directly (override is already available via `callPackage`/`makeOverridable`) |
| Feature variants | Not supported | Per-variant `overrideArgs` allows feature variants (e.g., `oqs`, `legacy`) that share version metadata but change build arguments |
| File detection | Explicit paths required | Auto-detects `variants.nix` and `generic.nix` in caller's directory via `unsafeGetAttrPos` |

The generic builder follows a curried pattern — first receives variant-specific args (version, hash, patches, plus helpers like `packageOlder`/`packageAtLeast`), then package args resolved by `callPackage`. All variants are accessible via passthru (e.g., `openssl.v1_1`, `openssl.v3_6`, `openssl.oqs`), and `pkg.override { ... }` flows through to the generic builder without per-package boilerplate.

I migrated openssl as a proof-of-concept to verify everything works end-to-end, including by-name compatibility. The old monolithic `default.nix` is split into `generic.nix` (curried builder), `variants.nix` (version metadata), and a thin `package.nix` wrapper. `openssl_oqs` and `openssl_legacy` are also migrated from inline `.override` calls to proper variants. All backward-compat aliases are preserved.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496617
base-commit: 8169375de2943ec4239c3bb2aff8ae273f15ff0c
