From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bruno: 4.0.0 -> 4.3.0
Date: Fri, 23 Oct 2026 18:05:35 +0000
Message-ID: <577969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577969
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `bruno` and `bruno-cli` to version `4.3.0` and add myself as a maintainer of both. The PR contains two commits: the first adds me to `maintainers/maintainer-list.nix`, the second does the update.

- Release notes / Changelog: https://github.com/usebruno/bruno/releases/tag/v4.3.0

Key changes in `bruno/package.nix`
- Updated `version`, `hash` and `npmDepsHash`.
- Added `npmDepsFetcherVersion = 2;` to fix `ENOTCACHED` errors during npm dependency fetching.
- Removed the `prepare` script from `packages/bruno-sqlite/package.json` in `postPatch` to prevent `tsx` from running before shebangs are patched in `node_modules`.
- Updated `buildPhase` to build the new `packages/bruno-sqlite` workspace.

Key changes in `bruno-cli/package.nix`
- Inherit `npmDepsFetcherVersion` from `bruno`.
- Added the same `postPatch` that removes the `prepare` script of `bruno-sqlite`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577969
base-commit: 2544b99a6ac4c6b1980f488c3b4cf84ea9e3fedd
