From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 29 Mar 2026 04:02:14 +0000
Message-ID: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [kasane](https://github.com/Yus314/kasane), an alternative frontend
for the Kakoune text editor.

Kasane communicates with Kakoune via JSON-RPC (`kak -ui json`) and
provides a TUI (crossterm) and optional GPU (wgpu/Metal) backend.
Includes a WASM plugin runtime for sandboxed editor plugins.

Two commits:
1. `maintainers: add yus314`
2. `kasane: init at 0.6.0`

**Update 2026-05-08**: Force-pushed to bring this PR up to v0.6.0
(skipped 0.5.0 — apologies for the long pause). Rebased onto
current `master`, history rewritten to 2 clean commits (the previous
"style:" conventional-commit subject is gone). The package
expression preserves the reviewer feedback from the 0.4.0 round
(alphabetical `nativeBuildInputs` / `buildInputs`, no explicit
`platforms` since `buildRustPackage` provides them).

## Things done

- [x] Built on platform(s)
  - [x] aarch64-darwin: `nix-build` against this expression with
        v0.6.0 hashes produces a working `kasane` binary
        (`kasane 0.6.0+gui`, Kakoune wrapped via PATH)
  - [ ] x86_64-linux / aarch64-linux: pending re-run of `nixpkgs-review`
- [x] Tested, as applicable: kasane upstream test suite is ~2828 tests
      at v0.6.0; the Nix expression runs `kasane-core` + `kasane-tui`
      tests (kasane crate tests require a running kakoune process)
- [ ] Tested with `nixpkgs-review` (please re-run @yzhou216 if you
      have cycles, or I can run via `nixpkgs-review-gha`)
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](../CONTRIBUTING.md)

## Hashes

- `src.hash` = `sha256-1RyZfIRLviW3PTfQn7uTpt6OEtgrbZu6LFFIUVC+Wwc=`
- `cargoHash` = `sha256-WQEpg5+AxpgsldKcYkfMEx0SSXHfnU6H1pXXiXPLQN8=`

## Upstream changelog (v0.4.0 → v0.6.0)

- v0.5.0: Declarative widget system, KDL configuration, `kasane init` CLI
- v0.6.0: WIT 3.0 (Composable Lenses, Selection/Time/History first-class
  API), Display Algebra (ADR-034 + ADR-037), Plugin Authoring Path
  Consolidation (ADR-038), Parley closure baseline (56.7 µs warm at 80×24)

See https://github.com/Yus314/kasane/releases/tag/v0.6.0 for details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504588
base-commit: 80d328b0a4fbfc9bdb3a4f35080e2099aa1fc216
