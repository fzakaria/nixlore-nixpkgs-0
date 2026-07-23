From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nxv: 0.1.4 -> 0.6.0
Date: Thu, 23 Jul 2026 15:04:46 +0000
Message-ID: <544893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544893
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nxv is a CLI + HTTP API for finding any version of any Nix package across nixpkgs history. This updates 0.1.4 → 0.6.0 ([changelog](https://github.com/utensils/nxv/blob/v0.6.0/CHANGELOG.md), [full diff](https://github.com/utensils/nxv/compare/v0.1.4...v0.6.0)).

Notable since 0.1.4: the indexer was rewritten to ingest channel-release snapshots instead of walking git history (schema v4). **Breaking CLI change in 0.6.0**: `nxv update` now only self-updates the application and the new `nxv sync` refreshes the package index. JSON output emits real arrays for license/maintainers/platforms.

`fetchSubmodules` is dropped — the vestigial nixpkgs submodule was unused by the build and has been removed upstream. `longDescription` updated to match the snapshot-based design.

Adds myself (upstream author of nxv) to `meta.maintainers` alongside @yiyu, with a `maintainers: add jamesbrink` commit first per convention. cc @yiyu — happy to co-maintain; review welcome.

Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): prepared with Claude Code (Claude Fable 5); reviewed, built, and tested by me. Commits carry `Assisted-by:` trailers. This PR summary was likewise drafted with the same tooling and reviewed by me.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544893
base-commit: 75150f6bd16f4fd3268e92f06ad46c6f3b73e0a1
