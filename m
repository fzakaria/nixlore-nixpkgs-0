From: "mplibunao" <mplibunao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghui: vendor package-lock.json and auto-regenerate via nix-update
Date: Sat, 09 May 2026 11:42:23 +0000
Message-ID: <518359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518359
X-GitHub-Login: mplibunao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `npmDeps.prePatch` runs `npm install --package-lock-only` to regenerate `package-lock.json` inside the fetchNpmDeps FOD. That regeneration produces different bytes per build environment (different node/npm versions, transitive resolution variance), so the resulting `npmDepsHash` diverges across platforms and `@ofborg` fails with hash mismatches on Linux while passing on darwin.

This switches ghui to the standard nixpkgs vendored-lockfile pattern used by eslint, i18next-cli, and markdownlint-cli2:

- `pkgs/by-name/gh/ghui/package-lock.json` is vendored, generated via `nix-update --generate-lockfile` (the same mechanism r-ryantm uses, so the committed bytes are exactly what the bot will reproduce on future version bumps).
- The explicit `npmDeps = fetchNpmDeps { ... prePatch ... }` block is removed; `buildNpmPackage` builds the default `npmDeps` FOD from the pinned `npmDepsHash`, and `postPatch = '' cp ${./package-lock.json} package-lock.json ''` copies the vendored file into both the deps FOD and the main build.
- The `npm pkg set/delete` rewrite (which promoted `@ghui/keymap` from a `workspace:*` devDep to a `file:` runtime dep, and forced the lockfile regeneration) is dropped. Instead, `installPhase` restores the workspace symlink after `npm prune --omit=dev`: `ln -sf ../../packages/keymap node_modules/@ghui/keymap`.
- `passthru.updateScript` is now `nix-update-script { extraArgs = [ "--generate-lockfile" ]; }` so the vendored lockfile auto-updates on version bumps.

Cross-OS hash stability rests on `prefetch-npm-deps` fetching every tarball the lockfile lists (no `cpu`/`os`/`optional` filtering); the committed lockfile contains all-platform native-binary entries.

**Drift gate verified locally:** a second `nix-update --generate-lockfile` run produces a byte-identical lockfile (`git diff` empty), so the committed file matches what the update bot will reproduce.

Supersedes the earlier cacert approach (no longer needed — the in-FOD `npm install` step that needed cacert is gone).

Fixes #518315.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Disclosure: this PR was prepared with the help of Claude Code. Both the diagnosis and the fix were verified locally before pushing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518359
base-commit: 1474a8ff4c329aedae830ef5214b06789a0e1f5f
