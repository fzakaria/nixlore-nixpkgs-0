From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 27 Apr 2026 15:43:31 +0000
Message-ID: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `writeTextFile` is based on `stdenvNoCC.mkDerivation` and `lib.extendMkDerivation`, let's bring it closer to other build helpers by using `installPhase` and `installCheckPhase`.

Users can now specify `preInstall`, `postInstall`, `preInstallCheck`, and `postInstallCheck` inside `derivationArgs`.

The `checkPhase` argument is deprecated in favour of `derivationArgs.postInstallCheck` (for users) and `derivationArgs.installCheckPhase` (for derived build helpers).

Still, this PR provides dedicated compatibility layers to ensure full compatibility to these deprecated arguments' direct specification, `finalAttrs`-referencing, and `overrideAttrs`-overriding, and is safe to ship with release-26.05.

This PR deliberately avoid changing downstream build helpers (e.g., `writeText`, `writeScript[Bin]`, `writeShellApplication`, etc.) to minimise the diff. Those build helpers could utilise `finalAttrs.__writeTextFile-getDeprecatedPhase` helper function and `finalAttrs.__writeTextFile-getDeprecatedPhase-constructorName` attribute during their transition, so that we don't have to reinvent the wheel.

Surpases #243023

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/514080
base-commit: 46cc485e7e2e8dd20ff8a4537f9c2b23ccf0049f
