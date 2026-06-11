From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] frostwire-bin: migrate to by-name, modernize, use replace-fail, add patchShebangs
Date: Thu, 11 Jun 2026 15:03:17 +0000
Message-ID: <530762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530762
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request migrates the `frostwire-bin` package to the new package layout, improves its build process, and updates its dependencies for better compatibility and maintainability. The old package definition is removed, and the new implementation adds missing dependencies and fixes several packaging issues.

**Migration and packaging improvements:**

* Moved the `frostwire-bin` package from `pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix` to the new location at `pkgs/by-name/fr/frostwire-bin/package.nix`, updating the package to use the modern Nix packaging style and removing the old file. [[1]](diffhunk://#diff-a826b827a3f5a9db2b3b7b19dec9dd958677332c2fde20be86f534e6bae5e9fdL1-L53) [[2]](diffhunk://#diff-00f87d07edd25c2acf55eb1fb6eade395fc0dae2169d8684e197a3f1307c6d7bR1-R72)
* Updated the package definition to use `autoPatchelfHook`, `zlib`, and proper library paths, ensuring better binary compatibility and dependency handling.
* Improved the install phase to correctly handle desktop integration, icons, and Java environment setup, and removed the bundled JRE to use the system-provided one.
* Removed the old reference to `frostwire-bin` from `pkgs/top-level/all-packages.nix` and replaced it with the new package location.

**General improvements:**

* Enabled strict dependencies and structured attributes for better maintainability and future-proofing.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/530762
base-commit: 22fd5054a895483dc276d4043b83d554ecd195fd
