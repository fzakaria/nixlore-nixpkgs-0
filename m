From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] leanPackages: own toolchain, lake --packages, Hydra visibility, manual
Date: Tue, 31 Mar 2026 03:48:50 +0000
Message-ID: <505174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505174
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give `leanPackages` its own `lean4` toolchain, independent of `pkgs.lean4`. Binary-patch the toolchain so the language server discovers the wrapped lake despite lake serve deriving `LAKE` from `IO.appPath` unconditionally.

Switch nix-managed dependency injection from `package-overrides.json` to `lake --packages`. Add `recurseIntoAttrs` for Hydra visibility. Add `requiredSystemFeatures = ["big-parallel"]` to mathlib.

Add `doc/languages-frameworks/lean4.section.md` documenting `buildLakePackage`, the heterogeneous dependency resolution model, and development shell usage.

Filed https://github.com/leanprover/lean4/issues/13176 upstream requesting FetchContent for mimalloc vendoring. Reference implementation: https://github.com/leanprover/lean4/pull/13196/changes/73d0d67bc363fc55a30acf674276a74f19296587

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505174
base-commit: 373690602b45af12cc22e7a00b1c09fff8d9bed2
