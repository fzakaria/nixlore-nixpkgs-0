From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] goose-cli: 1.28.0 -> 1.46.0
Date: Sat, 15 Aug 2026 06:28:30 +0000
Message-ID: <552895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552895
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates goose-cli from 1.28.0 to 1.46.0.

Changelog: https://github.com/aaif-goose/goose/releases/tag/v1.46.0

**Breaking:** upstream removed the `goose-server` crate, so the package no longer builds or installs the `goosed` binary.

Other packaging changes:

- Token counting moved to tiktoken-rs upstream, so the pre-fetched Xenova tokenizer files and the `preBuild` that linked them are dead code — dropped, along with the `fetchurl` import. The package no longer fetches anything from huggingface.co.
- Added `git` to `nativeCheckInputs`; the plugin tests create git-backed fixture repositories.
- Pruned `checkFlags` entries for tests that no longer exist upstream — mostly ones removed along with `goose-server` (`routes::*`, `transport::streamable_http::*`, `tunnel::lapstone_test::*`), plus the network/pricing tests and both previously Linux-only skips. Each remaining entry was checked against the 1.46.0 sources.
- Added skips for tests that race on process-global state (env vars, `OnceLock` caches) when run in parallel. These are upstream test-isolation bugs, tracked at aaif-goose/goose#11059, and nine of them are fixed by aaif-goose/goose#11262 — the skips can be dropped once that lands in a release.
- Added `meta.changelog`.

This supersedes the goose-cli half of #511735, which has been open since April and last saw activity on 2026-08-04. I've commented there to coordinate; the `goose-desktop` half of that PR is unaffected by this change and I'm not duplicating it here.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

I left the release-notes box unticked — happy to add an entry for the `goosed` removal if reviewers think it warrants one.

**AI disclosure:** prepared with assistance from Claude (claude.ai). Derivation changes, hash computation, and build-failure analysis were AI-assisted; every change was built, debugged and reviewed by me, and `nixpkgs-review` passes.

Result of `nixpkgs-review rev HEAD` run on x86_64-linux
1 package built:
goose-cli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552895
base-commit: f0cb10b8febbb00e4777eab9e5b387677d78d8c7
