From: "fengmk2" <fengmk2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Sun, 21 Jun 2026 13:50:01 +0000
Message-ID: <533925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925
X-GitHub-Login: fengmk2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [`vite-plus`](https://github.com/voidzero-dev/vite-plus), the unified toolchain CLI (`vp`) for web development at `1.1.0`. It manages Node.js runtimes, package managers, and the frontend toolchain in one place.

The package builds the `vp` binary from source. Its JavaScript subcommands (`vp create`, `vp run`, ...) resolve a toolchain at `<prefix>/node_modules/vite-plus/dist`, which `fetchNpmDeps` supplies from a lockfile. Those dependencies include prebuilt native bindings (`rolldown`, `oxc`, `oxlint`, and `oxfmt`), hence the `binaryNativeCode` provenance.

### Build workarounds

Comments in `package.nix` explain each workaround:

- Drop the `packages/cli/binding` member and the `rolldown`/`string_wizard` path dependencies. The source tarball excludes the externally synced Rolldown tree; no remaining `vp_*` crate depends on it.
- Strip artifact dependency annotations from the `vite-task` Git dependency so stable Cargo can run `cargo metadata` during vendoring without `-Z bindeps`.
- Remove nightly dependency tracking from `materialized_artifact_macros`. Nix builds use immutable inputs and do not need incremental macro tracking.
- Stub the `fspy` preload library because its artifact dependencies require unstable Cargo features. Also skip the `fspy` build-time download of macOS helper binaries.
- Drop the `seccompiler` dependency's `rust-vmm-ci` submodule from the vendor directory. Its filenames differ only in case, so case-insensitive stores produce a different `cargoHash`.
- Default Node.js to `system-first` with a patch. Downloaded Node.js binaries cannot run on NixOS without a compatible loader, so `vp` uses the Nix-provided `node` on `PATH`. Package managers retain `managed` mode to respect project version requirements; `vp env on` re-enables managed Node.js.
- Supply `.vp-setup-complete` to prevent automatic setup on first use, and include the `vpr` and `vpx` aliases.
- Make copied project templates writable outside the Nix store.

### Limitations

- The `fspy` stub disables filesystem tracing (`LD_PRELOAD` interception) and macOS shell helpers. Stable Cargo does not support the required artifact dependencies. Tracked upstream in voidzero-dev/vite-plus#1899.

## Things done

- Built on platform(s):
  - [x] `x86_64-linux`
  - [ ] `aarch64-linux` (evaluated only)
  - [ ] `x86_64-darwin` (unsupported by current Nixpkgs)
  - [x] `aarch64-darwin`
- [x] Tested basic functionality (`vp --version`, `vp --help`, and `vp create`) and native bindings on `aarch64-darwin` and `x86_64-linux`.
- [x] The enabled tests and `versionCheckHook` pass on both built platforms. Network/runtime and environment-sensitive tests remain filtered via `checkFlags`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), and [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).

---

Assisted-by: Claude Code (Claude Opus 4.8), Codex (GPT-6)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533925
base-commit: 088e085239ba99c34af1215dc3028d0fb9aa2a9a
