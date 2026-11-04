From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] biome: 2.5.15 -> 2.6.4
Date: Wed, 04 Nov 2026 07:58:12 +0000
Message-ID: <583036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583036
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/biomejs/biome/blob/main/packages/%40biomejs/biome/CHANGELOG.md

## Things done

- OOM in checkPhase: `cargo test --profile release` builds the `biome_cli` lib tests, the `biome` bin and `tests/main.rs` in parallel, each with fat LTO and each using ~8–10 GB of RAM. That's about 26 GB at once, so it OOMs a 30 GB builder. `NIX_BUILD_CORES` is now capped at 2 during checks. The build phase and the shipped binary are unchanged.
- Snapshot test failure: in the sandbox biome can't create its cache dir under `$HOME`, so it falls back to `$TMPDIR` (`/build`). The snapshot redactor then replaces `/build` inside test output (`!**/build/` → `!** <BIOME_DIR>/`). Setting `XDG_CACHE_HOME` to a subdirectory gives it a real cache dir.

Resolves #582618

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583036
base-commit: 45757ad2850cc70cdfb0c9320ae476a4d40bc5de
