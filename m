From: "Aozora-Wings" <Aozora-Wings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] qingjian: init at 0.1.5-unstable-2026-09-29
Date: Wed, 07 Oct 2026 05:45:17 +0000
Message-ID: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qingjian: init at 0.1.5-unstable-2026-09-29

Qingjian (青简) input method for Linux: a local large-model Chinese input method (Rust server + fcitx5 addon + offline dictionary/sentence model), with a new NixOS module `services.qingjian` (fcitx5 addon + user-level `qingjian-server` systemd service). Homepage: https://github.com/qingjian-team/qingjian

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`qingjian-linux-server` was built and run locally with QINGJIAN_RESOURCES pointing at the data package: it started and stayed up, loading the dictionary)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module. (release note added in `rl-2611`)
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. (AI-assisted, see below)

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

## Packages
Three packages, one attribute per distribution unit (server, data, addon):
- `qingjian-server`: upstream `qingjian-linux-server` (`rustPlatform.buildRustPackage`, `cargoLock` pinned to the upstream Cargo.lock; the cosmic-text fork git dependency is locked via outputHashes)
- `qingjian-data`: upstream Release asset data-v3 (`qingjian-data.tar.gz`: dictionary + hanzhang sentence model + assets)
- `fcitx5-qingjian`: upstream `apps/linux/fcitx5` (CMake, fcitx5 + nlohmann_json)

The NixOS module assembles them: `i18n.inputMethod.fcitx5.addons` gets `fcitx5-qingjian`, the user-level systemd service runs `qingjian-server` and injects `QINGJIAN_RESOURCES` pointing at `qingjian-data` by default (`services.qingjian.dataDir` overrides it).

## Data provenance
Data version and sha256 come from upstream [tools/release/data.lock](https://github.com/qingjian-team/qingjian/blob/main/tools/release/data.lock) (tag=data-v3). Since data-v3 the sentence model is bundled inside the tarball (`data/models/hanzhang-*`); model.qjm is no longer released separately. The server's `resource_root()` locates `share/qingjian/resources` via `QINGJIAN_RESOURCES` (set by the module), or next to the executable when bundled.

## Verification
Local build (WSL NixOS x86_64-linux) `nix build` passes for all three packages; the outputs contain:
- `qingjian-server`: `bin/qingjian-linux-server`
- `qingjian-data`: `share/qingjian/resources/data/{generated,models/hanzhang-*}`
- `fcitx5-qingjian`: `lib/fcitx5/qingjian.so` + `share/fcitx5/{addon,inputmethod}/qingjian.conf`

`qingjian-linux-server` was run locally with `QINGJIAN_RESOURCES` pointing at the data package: it started and stayed up, loading the dictionary and models.
Version follows the `0.1.5-unstable-2026-09-29` convention per upstream main rev `c08ae57cb88b6a4a46f4a5e9c1d6d11c5e69222e` (no upstream release tag yet).

## Maintenance
Data updates are driven by upstream data.lock (bump the qingjian-data fetchurl sha256 and version when `tools/release/data.lock` changes); code updates via the nixpkgs-update bot or manual rev bumps of the shared `src`.

## AI usage
This pull request was prepared with the assistance of an AI agent; the changes were reviewed and verified by a human maintainer before submission, in accordance with the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571185
base-commit: e16471f5176083661c5c36d6f88d46bb5535a0f0
