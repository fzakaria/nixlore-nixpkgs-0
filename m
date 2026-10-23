From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Fri, 23 Oct 2026 18:49:30 +0000
Message-ID: <577983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983
X-GitHub-Login: kiriwalawren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Maintainerr](https://github.com/Maintainerr/Maintainerr), a self-hosted, rules-based media library maintenance tool for Plex and Jellyfin. Titles that match user-defined rules (for example unwatched or unrequested) are gathered into a collection and given a grace period. After that they are removed from the media server, the \*arrs, and Seerr or Ombi. Upstream is MIT-licensed and actively maintained.

The package has been maintained in [nixflix](https://github.com/kiriwalawren/nixflix) since the Maintainerr implementation (kiriwalawren/nixflix#242). Users asked for it in nixpkgs so they get binary cache substitutes instead of building from source on low-powered servers (kiriwalawren/nixflix#386).

`passthru.updateScript` is a custom script, because nix-update regenerates the `offlineCache` hash but not `missing-hashes.json`. The script is modelled on `outline/update.sh`.

## AI disclosure

This PR was prepared with the help of Claude Code (claude-opus-5-5). The `maintainerr: init at 3.31.0` commit carries an `Assisted-by:` trailer. The `maintainers: add kiriwalawren` commit was written without AI assistance. I reviewed and tested all of the changes listed below.

### Written by me in nixflix, before any AI involvement
- [`pkgs/maintainerr/default.nix`](https://github.com/kiriwalawren/nixflix/blob/b668fa4159b9a294efd6e49ea3b889ecdd77e809/pkgs/maintainerr/default.nix): the derivation structure, which builds with `yarn turbo build` and `yarn workspaces focus --production`. It also contains:
  - the install layout
  - the `__PATH_PREFIX__` UI base path handling
  - the canvas `buildInputs`
  - the `UV_USE_IO_URING=0` wrapper
  - `meta`
- [`pkgs/maintainerr/update.sh`](https://github.com/kiriwalawren/nixflix/blob/b668fa4159b9a294efd6e49ea3b889ecdd77e809/pkgs/maintainerr/update.sh): the update logic, which fetches the latest release, regenerates `missing-hashes.json` and recomputes the hashes.

### Changed by the AI, with the reason for each change
- **Converted to nixpkgs conventions:** `finalAttrs`, a top-level `offlineCache` aliased in `passthru` for nix-update, and `maintainers`. This was done so the package follows `pkgs/README.md` and the yarn-berry layout used by `outline`.
- **Version 3.30.1 → 3.31.0, with a regenerated `missing-hashes.json`:** 3.31.0 was released while this PR was being prepared.
- **`nodejs_24` → `nodejs_26`, with `yarn-berry` and its config hook overridden to the same node:** upstream declares `engines.node >=26.0.0`. Without the override, the hook would compile native modules such as canvas against the default node's headers instead of the node that runs them.
- **Removed `YARN_LOCKFILE_VERSION_OVERRIDE` and the `.yarnrc.yml` `postPatch`/`preBuild` edits:** they worked around nixflix's older yarn, and the nixpkgs yarn-berry_4 (4.18.1) builds the upstream lockfile without them.
- **Removed `sqlite` and `npm_config_sqlite`:** that variable is only read by `node-sqlite3`, which isn't a dependency. better-sqlite3 compiles its bundled SQLite.
- **Removed the `sed` rewrites of `/opt/data` in the logging module:** since 3.31.0 upstream reads `DATA_DIR` itself (`apps/server/src/app/config/dataDir.ts`).
- **The migrations path rewrite moved from a `sed` on compiled JS in `installPhase` to `substituteInPlace --replace-fail` on the TypeScript source in `postPatch`:** if upstream changes this code, the build now fails instead of silently skipping the rewrite.
- **better-sqlite3 and sharp are now built from source (sharp against nixpkgs `vips`) instead of using their bundled prebuilt binaries:** better-sqlite3 13 always loads a matching prebuild over a local build, and upstream's README notes that sharp's prebuilt binaries need an x86-64-v2 CPU.
- **Added `npm_package_version` to the wrapper:** upstream's `docker/start.sh` sets it so the app reports its real version and doesn't fall back to `0.0.1`.
- **Removed `node-gyp` and native build artifacts from the output, and added `disallowedReferences = [ python3 ]`:** node-gyp is only needed at build time, and its patched shebangs added python to the closure. The closure dropped from 807 MiB to 661 MiB.
- **Added comments documenting each special packaging choice:** required by the new-package review checklist in `pkgs/README.md`.
- **Added `passthru.tests.simple`:** a sandbox smoke test that starts the server and checks `/api/health/ready` and the UI, so CI exercises every automated update.
- **Rewrote `update.sh` with a `nix-shell` shebang, `common-updater-scripts` and `nix-instantiate`/`nix-build` lookups:** it now follows the nixpkgs update script conventions used by `outline`, instead of editing hashes with `sed`/`awk` by position.

## Testing

- `nix-build -A maintainerr` and `nix-build -A maintainerr.tests` on x86_64-linux with the sandbox enabled.
- Checked that better-sqlite3, sharp and canvas all load their source-built binaries under node 26.
- Ran nixflix's `maintainerr-basic` NixOS VM test with `nixflix.maintainerr.package` set to this package. It covers service startup and the settings, rules and overlay configuration APIs, and it passes.
- Ran `update.sh` starting from 3.30.1. It produced files identical to the ones in this PR.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577983
base-commit: f9236a28b29a14d50437e184ee7eceb315ca7eb4
