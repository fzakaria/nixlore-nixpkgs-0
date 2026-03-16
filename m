From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vite-plus: init at 0.1.18
Date: Mon, 16 Mar 2026 19:42:36 +0000
Message-ID: <500492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500492
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: Co-authored by claude code

Adds [vite-plus](https://github.com/voidzero-dev/vite-plus), the unified toolchain CLI (`vp`) for web development. It manages Node.js runtimes, package managers, and frontend tooling in one place.

### Build workarounds

The upstream project has several build challenges that required workarounds:

- **Duplicate `brush-parser` crate**: Cargo.lock has two `brush-parser` 0.3.0 entries (registry + git) with identical code. `fetchCargoVendor` cannot handle duplicate name+version pairs, so a patch deduplicates them
- **Unstable `-Z bindeps`**: The `vite-task` git dependency uses `artifact = "cdylib"/"bin"` annotations requiring unstable cargo. Stripped in the vendor staging via `depsExtraArgs.postBuild`
- **Missing rolldown submodule**: The workspace references `./rolldown/` which is synced externally. Removed from workspace members in `postPatch`. Every `vp` subcommand still works
- **Nightly Rust features**: `fspy` uses `#![feature(once_cell_try)]` → `RUSTC_BOOTSTRAP=1`. The `fspy_preload_unix` cdylib requires `c_variadic` (still unstable) → stub shared library provided
- **Version injection**: Upstream CI replaces `version = "0.0.0"` at release time; replicated in `postPatch`

### Limitations

- `fspy` filesystem tracing (LD_PRELOAD interception) is non-functional due to the stub cdylib. All other `vp` commands work correctly
- Commands that delegate to JS (e.g., `vp create`) require a local `node_modules/vite-plus` installation in the project, as this package only includes the Rust CLI binary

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500492
base-commit: 46c8877aa3261e195d100c9a264bf052227d4757
