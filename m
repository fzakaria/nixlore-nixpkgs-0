From: "veralvx" <veralvx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro-database: init at 1.22.1-unstable-2026-09-27
Date: Mon, 28 Sep 2026 18:40:53 +0000
Message-ID: <567976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567976
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# libretro-database: init at 1.22.1-unstable-2026-09-27


## Description of changes

Add libretro-database, which provides game-identification databases, cheat codes, and database query cursors for RetroArch. This lets users obtain the data through a pinned Nix package and configure RetroArch to use it without downloading databases through RetroArch's online updater.

Upstream: https://github.com/libretro/libretro-database

The package uses `stdenvNoCC` and upstream's install target to install the supplied `rdb`, `cht`, and `cursors` trees under `share/libretro/database`. It preserves upstream's XML/ZIP exclusions and includes the CC-BY-SA-4.0 license and README with source attribution.

The source is pinned to `d5bae90b22018ce3c9c5a8eff4141a4768c8dd5f`. The version follows the preceding v1.22.1 tag and the snapshot date. An `unstableGitUpdater` with `tagPrefix = "v"` supports future updates.

### Maintenance

I am contributing the initial package. However, this proposes `meta.teams = [ lib.teams.libretro ];`, consistent with libretro-core-info and retroarch-assets. Could the Libretro team confirm whether it is willing to take this package? 

@aanderse @igorcafe @thiagokokada

### Validation

Against nixpkgs `37223313941f65014e977ba579159258ee57b989`:

- Nix 2.20.6 built the package on x86_64-linux with `sandbox = true`.
- The source fetch verified its fixed-output hash.
- An external Python verification script compared all 28,077 installed files with the fetched source using SHA-256, checked all 146 RDB headers and metadata-offset bounds, and resolved all five cursor database references.
- The output has no references to other Nix store paths.
- Nixpkgs' configured treefmt wrapper passed with zero changes, including  nixfmt, nixf-diagnose, keep-sorted, and editorconfig-checker.
- Evaluation also succeeded for aarch64-linux and aarch64-darwin; those platforms were not built.

There are no executable binaries or new NixOS modules in this package.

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

### Automation disclosure

OpenAI Codex in ChatGPT Work assisted with the derivation, verification script, research, commit message, and this PR description. Model GPT 6 Astra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567976
base-commit: 575941f57ac6308dd39abef7803410b8c0d2a67b
