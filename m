From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kasane: init at 0.3.0
Date: Sat, 28 Mar 2026 23:57:20 +0000
Message-ID: <504543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504543
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [kasane](https://github.com/Yus314/kasane), an alternative frontend for the [Kakoune](https://kakoune.org/) text editor.

Kasane communicates with Kakoune via JSON-RPC (`kak -ui json`) and provides:
- **TUI backend** (crossterm) — default
- **GPU backend** (wgpu) — optional, via `kasane.override { withGui = true; }`
- **WASM plugin runtime** (wasmtime) — sandboxed, composable editor plugins

### Features
- Declarative UI architecture (Element tree + TEA)
- Plugin system with Contribution/Transform/Annotation/Overlay extension points
- Incremental rendering via Salsa
- ~1100 tests in CI

## Things done

- [x] Built on platform(s): x86_64-linux
- [x] Tested: 1118 tests pass in nix sandbox (`kasane-core`, `kasane-tui`)
- [x] `passthru.tests.version` passes
- [x] Verified binary runs correctly (`kasane --version`, kakoune wrapped in PATH)
- [x] Added myself (`yus314`) to maintainer list (separate commit)
- [x] Closure size: 75.8 MiB (TUI), 103.4 MiB (GUI with override)
- [x] `meta.mainProgram` set
- [x] Formatted with `nixfmt`

## Notes

- Binary wraps `kakoune` in PATH (kasane spawns `kak` via `Command::new("kak")`)
- Tests limited to `kasane-core` and `kasane-tui` crates; the `kasane` crate's tests require a running kakoune instance
- The package includes 5 pre-built WASM plugin files (bundled via `include_bytes!`); source is available in `examples/wasm/` in the same repository

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504543
base-commit: 67835abd8214adb8d531a1e7971fd78dd9a13c8c
