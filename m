From: "gbaranski" <gbaranski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] immich: 2.7.5 -> 3.0.0
Date: Thu, 02 Jul 2026 20:28:48 +0000
Message-ID: <537930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537930
X-GitHub-Login: gbaranski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Bumps Immich to [v3.0.0](https://github.com/immich-app/immich/releases/tag/v3.0.0) (released 2026-07-02).

v3 reorganised the pnpm workspace, which required corresponding changes to the derivations:

- **esbuild** bumped `0.25.5` → `0.28.1` — the plugin packages now pin `esbuild ^0.28`, and esbuild refuses to run when the JS wrapper and native binary versions differ.
- **`plugins` workspace split** into `@immich/plugin-core` + `@immich/plugin-sdk` under `packages/`. The server and plugin builds now also build `@immich/plugin-sdk`/`@immich/sdk`, and the built core plugin moved from `build/corePlugin` to `build/plugins/immich-plugin-core` to match upstream's Docker layout.
- **`immich-cli`**: the CLI moved from `cli/` to `packages/cli/`, so the version-consistency check path was updated.
- **`immich-machine-learning`**: dropped `fix_tests_with_openvino_ep.patch` — the upstream commit it backported (immich-app/immich@7f611d9) is now part of v3, so the patch no longer applies. The ML pytest suite passes without it.
- **immich NixOS test**: raised `memorySize` 2048 → 4096; the PEF raw thumbnail subtest OOM-panics at 2048 on 3.x.

Closes #537902

## Things done

- Built `immich`, `immich-cli`, and `immich-machine-learning` on `x86_64-linux`.
- Ran the NixOS VM tests: `nixosTests.immich` and `nixosTests.immich-vectorchord-reindex` (both pass).
- Verified the runtime layout: `server`/`immich-admin` binaries, `build/plugins/immich-plugin-core/{dist,manifest.json}` (incl. `plugin.wasm`), `build/www`, `build/geodata`.

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] For non-Linux: N/A
- [x] Ran nixpkgs-review / nixosTests where applicable (`nixosTests.immich`, `nixosTests.immich-vectorchord-reindex`)
- [x] Tested compilation of all packages that depend on this change (`immich`, `immich-cli`, `immich-machine-learning`)
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537930
base-commit: 0b0d28237f915f350e828f05be4e39e6ca25aa06
