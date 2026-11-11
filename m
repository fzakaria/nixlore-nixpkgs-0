From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iptvnator: 0.24.0 -> 0.25.0
Date: Wed, 11 Nov 2026 05:17:09 +0000
Message-ID: <586562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586562
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`iptvnator: 0.24.0 -> 0.25.0`

Changelog: https://github.com/4gray/iptvnator/releases/tag/v0.25.0

0.25.0 adds the self-hosted server feature (`web-backend` + `hosted-pwa` apps), so the build now also runs `pnpm nx run web-backend:build` and `pnpm nx run web:build-hosted`, and the packaged `files` list ships `dist/apps/web-backend` and `dist/apps/hosted-pwa/browser`.

Two packaging additions were needed for the Nix sandbox:

- **`update-swc-core.patch`** — bumps `@swc/core` 1.16.13 → 1.16.22 (package.json + pnpm-lock.yaml). swc 1.16's native binding cache security check (`crates/swc_native_addon/src/platform/unix.rs`, `cache_ancestor_is_secure`) rejects any cache-path ancestor owned by a uid that is neither the euid nor root; the Nix sandbox's ancestors are owned by the unmapped overflow uid (`nobody`), so compilation fails with `ERR_SWC_NATIVE_CACHE`. The fix (treating the unmapped overflow uid as trusted) landed upstream in swc between 1.16.18 and 1.16.20. Upstream dependabot PR 4gray/iptvnator#2182 bumps `@swc/core` to exactly 1.16.22 (plus 40 other deps) — this vendored patch can be dropped once that lands in a release.
- **`NG_BUILD_SASS_EMBEDDED=0`** — `@angular/build`'s sass worker spawns the `sass-embedded` dart child process, a glibc binary that cannot execute in the Nix sandbox (unhandled `EPIPE` kills the build worker). Setting Angular's official escape hatch uses the pure-JS `sass` package instead. (Vite-based apps already fall back automatically.)

No dependents. `nixpkgs-review` result will be posted as a comment.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586562
base-commit: 2c3445a908ed10e0162fd171673d687ad8c24214
