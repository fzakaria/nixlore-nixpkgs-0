From: "nixosclaw" <nixosclaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 06:49:07 +0000
Message-ID: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zeroclaw from 0.5.1 to 0.7.5 and take over maintainership.

### Changes
- Bump version, `hash`, `cargoHash`, and `npmDepsHash`
- Add `preBuild` stub for `api-generated.ts` in `zeroclaw-web`: upstream now generates this file at build time via `cargo web gen-api` (runs the gateway binary to emit an OpenAPI spec, then pipes it through `openapi-typescript`). Since we can't run the gateway during the nix web build, a minimal type stub is provided. The re-exported types are compile-time only and stripped by Vite during bundling.
- Remove obsolete `checkFlags` — the 3 skipped `memory::lucid` tests no longer exist in v0.7.5
- Adding myself as co-maintainer alongside @drupol.

Upstream changelog: https://github.com/zeroclaw-labs/zeroclaw/blob/v0.7.5/CHANGELOG.md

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519665
base-commit: 1693c26132ddbdd74e0f0caf6d03482aa766fb50
