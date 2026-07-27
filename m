From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perfetto-ui: init at 57.2
Date: Mon, 27 Jul 2026 08:33:07 +0000
Message-ID: <546213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546213
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Packages the [Perfetto](https://perfetto.dev/) web UI (the browser trace viewer served at ui.perfetto.dev) as a self-hosted, offline-capable static bundle.

`perfetto-ui` starts a local [`miniserve`](https://github.com/svenstaro/miniserve) on `127.0.0.1` serving the built `ui/out/dist` bundle, with the `Cross-Origin-Opener-Policy: same-origin` / `Cross-Origin-Embedder-Policy: require-corp` headers the UI's `SharedArrayBuffer` fast path expects. Everything runs client-side; no trace data leaves the machine, and no network access is required at runtime.

The `trace_processor` WebAssembly modules are built from source with the nixpkgs `emscripten`; the C++ third-party sources that `tools/install-build-deps` would otherwise fetch are vendored as fixed-output derivations.

This complements #521498 (native `perfetto`/`tracebox` by @pcc), which builds the tracing daemons and CLI but not the UI. Happy to coordinate — e.g. sharing `src`/patches via `passthru` once that lands.

### Notes for reviewers
- Built and runtime-tested on **x86_64-linux** only (loads, serves, correct `application/wasm` MIME + COOP/COEP). `platforms` is set to `linux`; aarch64-linux is untested.
- A small patch sets `is_hermetic_clang=false use_custom_libcxx=false` (NixOS has no `/usr/include` for perfetto's bundled clang) and `skip_buildtools_check=true`.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Ran `nixfmt` on the added files

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546213
base-commit: 8e8eea3ac224ab6efdf66d998938aba0a70e7c93
