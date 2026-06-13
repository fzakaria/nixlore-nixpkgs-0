From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nyxt: migrate to by-name, use finalAttrs, strictDeps, and structuredAttrs
Date: Sat, 13 Jun 2026 19:06:58 +0000
Message-ID: <531445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531445
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `nyxt` browser in Nixpkgs. The main changes involve moving the package to a new location, updating its dependencies for better maintainability, and simplifying its inclusion in the package set.

**Key changes:**

**Package relocation and refactoring:**
- Moved the `nyxt` package definition from `pkgs/applications/networking/browsers/nyxt/default.nix` to `pkgs/by-name/ny/nyxt/package.nix` for improved organization and discoverability. [[1]](diffhunk://#diff-f154601160d28484d44656cf378ea466a0fa9c50551cc7993ef1ced4055214c6L7-R7) [[2]](diffhunk://#diff-f154601160d28484d44656cf378ea466a0fa9c50551cc7993ef1ced4055214c6L21-R68)

**Dependency management improvements:**
- Updated to use `sbcl_2_4_6` explicitly and set `sbcl = sbcl_2_4_6` in the package, ensuring consistent SBCL versioning. [[1]](diffhunk://#diff-f154601160d28484d44656cf378ea466a0fa9c50551cc7993ef1ced4055214c6L7-R7) [[2]](diffhunk://#diff-f154601160d28484d44656cf378ea466a0fa9c50551cc7993ef1ced4055214c6L21-R68)
- Replaced individual GStreamer plugin dependencies with the aggregated `gst_all_1` set, simplifying dependency specification and future updates.
- Added `pkg-config` and `sbcl` to `nativeBuildInputs` for more robust and reproducible builds.

**Top-level package set simplification:**
- Removed the custom `nyxt` definition from `pkgs/top-level/all-packages.nix`, as the new packaging structure handles dependencies internally.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531445
base-commit: 20499b20e231bf0def9050e55bf7cca223403a75
