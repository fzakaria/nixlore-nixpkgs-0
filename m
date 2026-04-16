From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Thu, 16 Apr 2026 19:24:22 +0000
Message-ID: <510691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #494367.

This updates `codex-acp` from `0.9.2` to `0.12.0` and adds `passthru.updateScript` so future bumps can refresh the package automatically.

Release notes: https://github.com/zed-industries/codex-acp/releases/tag/v0.12.0

Packaging notes:
- fetch `openai/codex` at the revision pinned in `codex-acp`'s `Cargo.lock`
- restore `node-version.txt` into the vendored git source tree during `postPatch`, since `fetchCargoVendor` drops the upstream workspace-root file that `codex-core` includes at compile time
- set `CODEX_BWRAP_SOURCE_DIR` on Linux to the Nixpkgs `bubblewrap.src` tree for the vendored fallback build path
- use a pinned `librusty_v8` artifact so the build does not attempt a network fetch during the `v8` crate build
- add generated `librusty_v8.nix` and a package-local `update.sh` so the update path refreshes `codex-acp`, the pinned `openai/codex` revision, `librusty_v8`, and `cargoHash` together
- drop the stale upstream `hashes.json`/`update.py` updater path after rebasing onto current `master`, so this package keeps a single updater implementation

Current update details:
- `codex-acp` `0.12.0` pins `openai/codex` `rust-v0.124.0` at `e9fb49366c93a1478ec71cc41ecee415a197d036`
- vendored `v8` remains covered by the existing `librusty_v8` `146.4.0` pin

Checks run on the current head (`5c8d88ee00c5`):
- `nix fmt pkgs/by-name/co/codex-acp/package.nix pkgs/by-name/co/codex-acp/librusty_v8.nix`
- `bash -n pkgs/by-name/co/codex-acp/update.sh`
- `nix eval -f . codex-acp.passthru.updateScript`
- `CODEX_ACP_LATEST_VERSION_OVERRIDE=0.12.0 ./pkgs/by-name/co/codex-acp/update.sh`
- `git diff --check`
- `nix-build -A codex-acp`
- `./result/bin/codex-acp --help`

Review run for the current head is in progress: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25244341394
Previous review results are stale because they predate the rebase to `5c8d88ee00c5`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510691
base-commit: 7911ee5c8ba4ad014ef2ded216773cb650f499c5
