From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] _86box{,-with-roms}: use strictDeps and structuredAttrs, migrate roms variant to by-name
Date: Fri, 30 Oct 2026 12:25:36 +0000
Message-ID: <580958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580958
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors how the `_86box-with-roms` package is defined and included in the package set. The main change is moving the override logic for enabling ROMs and Discord support from the top-level package list into its own dedicated package file, improving maintainability and clarity.

**Package structure and configuration improvements:**

* Moved the `_86box-with-roms` override from `all-packages.nix` into a new dedicated file, `pkgs/by-name/_8/_86box-with-roms/package.nix`, where it now clearly enables `unfreeEnableRoms` and `unfreeEnableDiscord` options. [[1]](diffhunk://#diff-9950d7665f12256a3995336f2d03e3922ad00d9f919abde6d8e253de4f130370R1-R8) [[2]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1082-L1086)

**Build attribute enhancements:**

* Added `strictDeps = true` and `__structuredAttrs = true` to the `_86box` package definition to enforce stricter dependency handling and structured attribute usage.

Assisted-by: Github Copilot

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580958
base-commit: c9bde29fc04ad0efa714fb0c4ec86da6638a90a6
