From: "3L0C" <3L0C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deadlock-mod-manager: 0.18.0 -> 1.0.0
Date: Wed, 03 Jun 2026 21:18:27 +0000
Message-ID: <527745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527745
X-GitHub-Login: 3L0C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates deadlock-mod-manager to v1.0.0.

The automated update couldn't handle this release because v1.0.0 bumps the upstream package manager from pnpm 9 to pnpm 11.2.2, so pnpm_9 is switched to pnpm_11 along with the recomputed pnpmDeps/cargo/src hashes.

v1.0.0 also adds a unit test ([`set_steam_dir_rejects_invalid_directory`](https://github.com/deadlock-mod-manager/deadlock-mod-manager/blob/main/apps/desktop/src-tauri/src/mod_manager/steam_manager.rs#L366)) that fails in every environment: it expects [`set_steam_dir`](https://github.com/deadlock-mod-manager/deadlock-mod-manager/blob/main/apps/desktop/src-tauri/src/mod_manager/steam_manager.rs#L113) to reject a non-Steam directory, but steamlocate 2.1.0's  [`SteamDir::from_dir`](https://github.com/WilliamVenner/steamlocate-rs/blob/master/src/lib.rs#L218) only checks that the path is a directory (deeper validation is an upstream TODO). The test is bypassed in checkFlags with an explanatory comment.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/527745
base-commit: 88a50f76803ce52b8a0623fbed134f03d86a55be
