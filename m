From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obs-studio: refactor, switch from rev to tag
Date: Wed, 22 Jul 2026 23:27:41 +0000
Message-ID: <544714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544714
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `obs-studio` for Nixpkgs by migrating it to the new package directory structure and updating its dependencies to use Qt6 consistently. Additionally, it introduces a new `withPlugins` passthru function to simplify building OBS Studio with plugins. Below are the most important changes:

**Migration and Refactoring:**
* Moved the package from `pkgs/applications/video/obs-studio/default.nix` to `pkgs/by-name/ob/obs-studio/package.nix`, aligning with the new package directory structure.

**Dependency Updates (Qt6 Migration):**
* Replaced individual Qt5 dependencies (`qtbase`, `qtsvg`, `qtwayland`, `wrapQtAppsHook`) with their Qt6 equivalents from `qt6Packages`, ensuring consistent use of Qt6 throughout the package. [[1]](diffhunk://#diff-f21fa0b28599c739fb36dcb9131b15755a6ea27ad03d100969c1057e84f2fa09L21-R22) [[2]](diffhunk://#diff-f21fa0b28599c739fb36dcb9131b15755a6ea27ad03d100969c1057e84f2fa09L53-L54) [[3]](diffhunk://#diff-f21fa0b28599c739fb36dcb9131b15755a6ea27ad03d100969c1057e84f2fa09L123-R121) [[4]](diffhunk://#diff-f21fa0b28599c739fb36dcb9131b15755a6ea27ad03d100969c1057e84f2fa09L138-R137) [[5]](diffhunk://#diff-f21fa0b28599c739fb36dcb9131b15755a6ea27ad03d100969c1057e84f2fa09L150-R148)

**Source Fetching:**
* Changed the source fetch attribute from `rev` to `tag` for clarity and correctness when fetching from GitHub.

**Functionality Improvements:**
* Added a `withPlugins` function to `passthru`, allowing users to easily build OBS Studio with additional plugins via a wrapper.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544714
base-commit: 40bfa3449625318cf4c0ab2655e44843acd736d1
