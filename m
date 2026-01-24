From: "vbindal" <vbindal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Shopify-cli: run pnpm (build-time) with nodejs_22 to avoid ENOTDIR on Node 24
Date: Sat, 24 Jan 2026 15:08:15 +0000
Message-ID: <483382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483382
X-GitHub-Login: vbindal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issues
- Nixpkgs: Fixes #476726 — https://github.com/NixOS/nixpkgs/issues/476726

This change fixes an intermittent ENOTDIR rename failure observed during `pnpm install` in `pkgs/by-name/sh/shopify-cli` when pnpm is run under Node 24. The fix is minimal and scoped: the package now uses a build-time `pnpm` overridden to run under `nodejs_22` (`pnpmForBuild = pnpm.override { nodejs = nodejs_22; }`) so installs succeed reproducibly. The shipped runtime node is unchanged.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in ./result/bin/.
       I ran ./result/bin/shopify --version and ./result/bin/shopify help (main binary validated).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483382
base-commit: 01623d7a0096fa5c5048857a00075ec4a67cfabd
