From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib/customisation: add overrideVariant to preserve API in by-name migrations, fix formatting in docstring
Date: Wed, 01 Jul 2026 14:53:23 +0000
Message-ID: <537454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request introduces a new utility function to simplify package variant overrides and migrates two packages to use this approach. The main focus is to facilitate the "by-name" migration for package variants, making it easier to override and extend packages without losing the ability to chain `.override` calls. Additionally, the documentation for related functions has been improved for clarity.

**New utility for package overrides:**

* Added the `overrideVariant` function to `lib/customisation.nix`, allowing clean and flexible overriding of base packages with specific attributes and passthrough arguments. This is designed to support the "by-name" migration and preserve `.override` chaining for package variants.

**Migration to new override utility:**

* Updated `pkgs/by-name/ja/jabcode-reader/package.nix` and `pkgs/by-name/ja/jabcode-writer/package.nix` to use `lib.customisation.overrideVariant` instead of manual override logic, improving maintainability and consistency. [[1]](diffhunk://#diff-f8e7031be16152262f7fb3f3c12046ce899b1390aac24828f120afa3bfebb1e2R2-R9) [[2]](diffhunk://#diff-38f23ebbe7f428cc9054f58b758faad5094e5ca98c661a58250d0be4c950bdc0R2-R9)

**Documentation improvements:**

* Enhanced the documentation for `callPackageWith` in `lib/customisation.nix` with clearer examples and explanations for easier understanding and usage.

**Code cleanup:**

* Commented out an unused line related to function argument inheritance in `lib/customisation.nix` to avoid confusion and maintain code clarity.

Abstract overrideAttrs logic for issue #537188

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537454
base-commit: ab854287506931c40fd8d5ee455c4eef1074db35
