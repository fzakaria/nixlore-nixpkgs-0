From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openafs: migrate to by-name, refactor
Date: Tue, 17 Feb 2026 17:11:28 +0000
Message-ID: <491442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491442
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of OpenAFS by moving and updating its Nix expressions to follow the new package layout and improve code consistency. The main changes include relocating files, updating references, and consistently using the `lib` namespace for helper functions.

**OpenAFS package refactor and code consistency improvements:**

*File and reference relocation:*
- Moved the OpenAFS package from `pkgs/servers/openafs/1.8/default.nix` to `pkgs/by-name/op/openafs/package.nix`, and updated all references in the codebase to point to the new location.

*Code consistency and cleanup:*
- Updated usage of helper functions like `optional`, `optionals`, and `optionalString` to consistently use the `lib` namespace (e.g., `lib.optional`, `lib.optionals`, `lib.optionalString`) throughout the OpenAFS package file.

- Removed unnecessary imports and cleaned up unused variables from the OpenAFS package file.

*Dependency and path updates:*
- Removed the unused `file` dependency from the OpenAFS package.
- Updated the path for the `cellservdb.nix` file to match the new package location.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/491442
base-commit: 87ef6a3b16ec662176b1470c01a72f09f0128413
