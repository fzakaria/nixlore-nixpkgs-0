From: "dfdgsdfg" <dfdgsdfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustPlatform.cargoSetupHook: limit Cargo jobs to NIX_BUILD_CORES
Date: Fri, 23 Oct 2026 02:29:53 +0000
Message-ID: <577631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577631
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to https://github.com/NixOS/nixpkgs/pull/566861#discussion_r4349704164.

`cargoBuildHook` and `cargoCheckHook` pass `-j "$NIX_BUILD_CORES"`, but packages that use `cargoSetupHook` and let another build system (Meson, Make, CMake) run Cargo get Cargo's default of one job per host CPU. kime worked around this with a package-local `export CARGO_BUILD_JOBS="$NIX_BUILD_CORES"`.

- `cargoSetupHook` now exports `CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-$NIX_BUILD_CORES}"`, so a value set by the package is kept.
- The export runs as a `postUnpack` hook, not at source time: stdenv normalizes `NIX_BUILD_CORES` (`0` means all cores) after sourcing setup hooks, and Cargo rejects `jobs = 0`.
- kime drops its override.

Rebuilds every package that uses `cargoSetupHook`, hence `staging`.

## Validation

- Built a minimal `stdenvNoCC` derivation that uses the modified hook script (aarch64-darwin, current nixpkgs-unstable stdenv):
  - `--cores 3` → `CARGO_BUILD_JOBS=3`
  - `--cores 0` → `NIX_BUILD_CORES=11`, `CARGO_BUILD_JOBS=11`
  - `--cores 2` with `CARGO_BUILD_JOBS = 7` set on the derivation → `7` kept
- Evaluated `rustPlatform.cargoSetupHook`, `kime`, and `kime.override { withQt5 = false; }` on x86_64-linux from this branch.
- `nixfmt --check` and `git diff --check` passed.
- No Rust package was rebuilt against this branch, and `nixpkgs-review` was not run.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin (hook test derivation only, see above)
- [ ] Ran `nixpkgs-review`.
- [x] Fits the contribution guidelines.
- [x] Discloses automation/AI assistance.

Prepared with Claude Code (Claude Opus 5.5).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577631
base-commit: 5f65b1bcf243b1cd0678a441d2ae5fcb92d17ede
