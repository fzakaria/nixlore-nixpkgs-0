From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] 9router: init at 0.5.86
Date: Thu, 24 Sep 2026 00:11:17 +0000
Message-ID: <566364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566364
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `9router` to nixpkgs.

Local AI routing gateway with an OpenAI-compatible endpoint (`/v1/*`) and a
Next.js web dashboard. Routes traffic across 40+ upstream providers with
format translation, model-combo fallback, and credential management.

## What is this?

9router is a tool from [decolua/9router](https://github.com/decolua/9router).
The upstream project already has a working in-repo Nix flake
(https://github.com/decolua/9router) which was used as the
reference for this packaging.

## Checklist

- [x] `package.nix` follows the `pkgs/by-name` convention
- [x] Built locally with `nix-build -A 9router`
- [x] Ran `result/bin/9router --version` and confirmed the binary works (0.5.86)
- [x] Added myself as a maintainer in `maintainers/maintainer-list.nix` (separate commit)
- [x] Set `meta.license` to the correct license
- [x] Set `meta.platforms` to the tested platforms
- [x] Set `meta.mainProgram` to the binary name
- [ ] Ran `nixpkgs-hammering` and addressed findings (optional but recommended)

## Testing

The package was tested by:

1. Building: `nix-build -A 9router`
2. Running: `result/bin/9router --version`
3. The in-repo flake at https://github.com/decolua/9router
   also validates the build via CI

## Notes

- Upstream does not commit `package-lock.json` files, so the root and `cli/`
  lockfiles are vendored in `pkgs/by-name/9r/9router/` and copied into the
  source tree in `postPatch`. The two `fetchNpmDeps` fixed-output derivations
  are fed minimal source trees (manifest + lockfile) for the same reason.
- The build uses `stdenv.mkDerivation` rather than `buildNpmPackage` because
  the repo contains two separate npm package trees (root dashboard + `cli/`),
  and the `cli/` build script orchestrates the whole production build
  (Next.js standalone copy, sql.js bundling, MITM esbuild bundle).
- `npm ci --ignore-scripts` is required: the `cli/` postinstall spawns
  network installs into `~/.9router/runtime`. Runtime deps install lazily on
  first start, and the bundled `sql.js` covers the SQLite fallback.
- `postPatch` removes the `next/font/google` Inter import only inside the
  derivation (sandbox has no network); `globals.css` already declares a
  system sans-serif fallback.

## Maintainer

I have added myself to `maintainers/maintainer-list.nix` in a separate commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566364
base-commit: f992359594466a7a9ce965b81eb593c602b6f8eb
