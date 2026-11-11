From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dashboard-icons: init at 0-unstable-2026-11-08
Date: Wed, 11 Nov 2026 16:21:00 +0000
Message-ID: <586796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586796
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# dashboard-icons: init at 0-unstable-2026-11-08

## Summary

- Adds `dashboard-icons`, the de facto standard icon library for the self-hosted dashboard ecosystem: 9k+ GitHub stars, maintained by the Homarr team.
- Provides 3,400+ curated icons (including light/dark and wordmark variants), shipped as png, svg and webp files, plus `metadata.json` (tags, aliases, brand colors for search UIs). Integrates with Homarr, Homepage and Dashy (see the upstream README), and is widely used across self-hosted dashboard setups.
- `homepage-dashboard` already fetches this very repo internally (pinned to a 2025-07 commit) for its `enableLocalIcons` package parameter (a callPackage override, off by default). A standalone package gives all dashboards a shared, centrally updated source and would allow de-duplicating that pinned fetch (a follow-up could switch `homepage-dashboard` to consume this package — intentionally left out of this PR to keep it single-purpose).

## Packaging notes

- Pure asset package (`stdenvNoCC`): no build, installs `png/`, `svg/`, `webp/` and `metadata.json` into `$out/share/dashboard-icons`, with `LICENSE` alongside the assets it covers (icon directories are typically served verbatim by dashboards, so the license travels with them).
- Upstream publishes no tags; `main` is the source of truth and is updated frequently, so the version is `0-unstable-<date>`, pinned to a commit and updated via `nix-update-script --version=branch`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable (asset package — no binaries; verified the installed tree instead):
  - [x] Installed output: 4847 png / 3860 svg / 4837 webp icons, `metadata.json` and `LICENSE` present under `$out/share/dashboard-icons`

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

## AI disclosure

This contribution was prepared with assistance from opencode (GLM glm-5.3): initial package skeleton, hash prefetching, and drafting of this description. The result was manually reviewed, built with `nix-build` against nixpkgs master, and the installed output verified by the submitter, who is the declared maintainer and takes responsibility for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586796
base-commit: 1a317e2ef31c64ce82f876716533407bd2e7c518
