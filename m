From: "king6cong" <king6cong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: 0.92.0 -> 0.111.0
Date: Fri, 06 Mar 2026 04:07:22 +0000
Message-ID: <497081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497081
X-GitHub-Login: king6cong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Upgrades `codex` from 0.92.0 to 0.111.0 (latest stable release tagged `rust-v0.111.0`).

Switches from `cargoHash` / `fetchCargoVendor` to `cargoLock` / `importCargoLock` with a committed `Cargo.lock` and explicit `outputHashes` for the six git dependencies.

This is necessary because codex 0.111.0 has a git dependency on the `runfiles` crate (from `dzbarsky/rules_rust`). That git tree contains `examples/crate_universe/cargo_bindeps/Cargo.toml`, a Bazel-specific workspace member that causes `cargo metadata --no-deps` to fail when `fetchCargoVendor`'s `fetch-cargo-vendor-util.py` iterates all `Cargo.toml` files in the tree looking for the crate manifest. `importCargoLock` already handles this gracefully (it uses `|| :` to swallow `cargo metadata` errors and keeps searching).

## Changes

- `pkgs/by-name/co/codex/package.nix`: bump version, switch to `cargoLock`, add `libcap` (new dep for `codex-linux-sandbox`)
- `pkgs/by-name/co/codex/Cargo.lock`: committed lock file required by `importCargoLock`

## Git dependency outputHashes

| crate | source |
|---|---|
| `crossterm-0.28.1` | `nornagon/crossterm` |
| `nucleo-0.5.0` | `helix-editor/nucleo` (also provides `nucleo-matcher`) |
| `ratatui-0.29.0` | `nornagon/ratatui` |
| `runfiles-0.1.0` | `dzbarsky/rules_rust` |
| `tokio-tungstenite-0.28.0` | `openai-oss-forks/tokio-tungstenite` |
| `tungstenite-0.27.0` | `openai-oss-forks/tungstenite-rs` |

## Testing

Built successfully locally:
```
nix build --impure --expr '(import <nixpkgs> {}).callPackage pkgs/by-name/co/codex/package.nix {}'
```
---

- [x] Tested compilation
- [x] `nix-update`-compatible (existing `updateScript` preserved)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497081
base-commit: aca4d95fce4914b3892661bcb80b8087293536c6
