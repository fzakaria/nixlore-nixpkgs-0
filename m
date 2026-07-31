From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Fri, 31 Jul 2026 01:10:25 +0000
Message-ID: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [RomM](https://romm.app/), a self-hosted ROM manager and player, with a NixOS module and test.

Upstream only ships a container image: the backend is a non-installable uv workspace application, and the frontend is a Vue SPA served by a bundled nginx that also handles ROM downloads (`X-Accel-Redirect`, mod_zip). The package builds the backend against `python3Packages` and the frontend with `buildNpmPackage`; the module reproduces the nginx setup (`nginxModules.zip` + njs for streamed multi-file downloads, cross-origin isolation headers for the built-in emulator) and can set up PostgreSQL (peer authentication over the unix socket) and a dedicated Redis instance locally.

New python packages, all RomM dependencies:

- `parse-crontab` 1.0.5 — PyPI `crontab`. Not the same project as the existing `crontab` attribute (python-crontab); both install a `crontab` module, so they cannot coexist in one environment.
- `strsimpy` 0.2.1
- `zipfile-inflate64` 0.2 — built from the Codeberg source; PyPI only has a 0.1 wheel.
- `rq-scheduler` 0.14.0

Upstream pins a fork of rq-scheduler that adds Redis username/SSL flags to the `rqscheduler` CLI (rq/rq-scheduler#325). The library API is unchanged, so this packages plain upstream and the module passes connection settings through `RQ_REDIS_*` instead.

Also adds `rahasher` 1.8.3 ([RAHasher](https://github.com/LeXofLeviafan/RAHasher)), a CLI utility that computes RetroAchievements-compatible ROM hashes, which RomM invokes at runtime for RetroAchievements matching; the module exposes it on the services' `PATH`. Thanks to @gaelj for contributing the package and the module wiring!

Not bundled: the EmulatorJS/Ruffle distributions that upstream's image overlays into the web root (cores load from CDN, matching the source layout). Prior art: https://github.com/rommson/nix-romm packages RomM out-of-tree with uv2nix; this is a from-scratch nixpkgs-native packaging.

Besides the NixOS test, tested against a real deployment: library scan and metadata matching, chunked uploads >10M, browser emulation, single-file and mod_zip multi-file downloads, filesystem watcher rescans.

Commits and this PR description were written with assistance from Claude Code (claude-fable-5); see the `Assisted-by` commit trailers. Everything was reviewed and tested as described above.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin *(the python packages; romm itself is linux-only)*
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/547607
base-commit: a5dfdaa74ec67e7770874ff2f06350343239bc4e
