From: "zhjie" <zhjie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sat, 20 Jun 2026 10:59:57 +0000
Message-ID: <533581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533581
X-GitHub-Login: zhjie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fix `emacsPackages.ghostel.passthru.module` on Darwin by avoiding eager initialization of Ghostty benchmark artifacts when Ghostel only consumes Ghostty's `libghostty-vt` module.

Ghostty's dependency build currently initializes `GhosttyBench` even when `config.emit_bench` is false. On Darwin this goes through `SharedDeps.add`, calls `std.zig.LibCInstallation.findNative`, and fails in the Nix sandbox with `DarwinSdkNotFound`.

Ghostel builds only the native Emacs module against `ghostty-vt`; benchmark artifacts are not emitted. This patch narrows the vendored Ghostty build initialization so `GhosttyBench` is constructed only when `emit_bench` is enabled.

Fixes #515993.

## Testing

On `aarch64-darwin`:

- Before patch: `nix build --no-link .#emacsPackages.ghostel.passthru.module` failed with `DarwinSdkNotFound` from `GhosttyBench.init -> SharedDeps.add`.
- After patch: `nix build --no-link .#emacsPackages.ghostel.passthru.module`
- After patch: `nix build --no-link .#emacsPackages.ghostel`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533581
base-commit: d5df5df0b0a0b7ecf801726b80be6d84e306c7b3
