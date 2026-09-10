From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust/hooks: remap build dir to /build on Darwin
Date: Thu, 10 Sep 2026 18:40:41 +0000
Message-ID: <561970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, no `buildRustPackage` derivation with dependencies is bit-reproducible. `cargoSetupHook` registers the vendored dependency directory by absolute path under `$NIX_BUILD_TOP`, and rustc bakes that path into the panic-location and debug-info metadata of every dependency crate. On Linux the sandbox bind-mounts the build directory to `/build`, so those paths are stable. On Darwin there is no mount namespace (`sandbox-exec` cannot remap paths) and `NIX_BUILD_TOP` is `/nix/var/nix/builds/nix-<pid>-<random>`, different for every build.

Evidence on `hexyl-0.17.0`: `nix build --rebuild` fails on aarch64-darwin with 745865 bytes differing. The x86_64-linux binary on cache.nixos.org contains 34 strings under `/build/hexyl-0.17.0-vendor/...`; the aarch64-darwin one contains the same 34 strings under `/nix/var/nix/builds/nix-81756-1395244297/hexyl-0.17.0-vendor/...`. Only the prefix differs. A crate's own sources are unaffected (cargo passes them as relative paths); only the vendor tree leaks.

### Change

A small setup hook, `rust-remap-build-dir-hook.sh`, appends `--remap-path-prefix=$NIX_BUILD_TOP=/build` to `NIX_RUSTFLAGS`. `cargoSetupHook` propagates it (`propagatedBuildInputs`) when `stdenv.buildPlatform.isDarwin`, so every `cargoSetupHook` consumer (`buildRustPackage`, `maturinBuildHook`-based Python packages, ...) gets it on Darwin builders. The remapped vendor paths match the Linux layout byte for byte. This fixes everything rustc embeds; maturin packages additionally need a fix for the SBOM maturin writes, see Known limitations.

A test in `tests.rust-hooks` (`cargoSetupHookRemapBuildDir`, also exposed as `rustPlatform.cargoSetupHook.tests.testRemapBuildDir`) guards the fragile part, the propagation plumbing: after the setup hooks ran, the flag must be present in `NIX_RUSTFLAGS` on Darwin and absent on Linux. It fails when `propagatedBuildInputs` is emptied. The attribute exists on every platform on purpose: Hydra discovers jobs from a Linux evaluation of `release.nix`, so a Darwin-only attribute would never be scheduled anywhere. It is a leaf derivation building the one-file example project, so it does not affect any package derivation.

### Why `NIX_RUSTFLAGS` and not `RUSTFLAGS`

The obvious fix, `export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build $RUSTFLAGS"`, works for reproducibility but silently changes codegen. Cargo's rustflags precedence is `CARGO_ENCODED_RUSTFLAGS` > `RUSTFLAGS` > `target.<triple>.rustflags` > `build.rustflags`, first match wins ([cargo reference](https://doc.rust-lang.org/cargo/reference/config.html#buildrustflags)). `cargoSetupHook` writes `-Cforce-frame-pointers=yes` into `target.<triple>.rustflags` in `.cargo/config.toml`; an environment `RUSTFLAGS` makes cargo ignore that section entirely. `NIX_RUSTFLAGS` is consumed by the nixpkgs rustc wrapper after cargo has assembled its command line, so it composes with per-package `RUSTFLAGS` and with the config file. It is the same mechanism already used by `separateDebugInfo` and `stdenvAdapters.keepDebugInfo`. Toolchains that bypass the wrapper (fenix, oxalica) simply get no remap, which is today's behaviour.

### Why `buildPlatform`, and why the gate is in Nix

The leaked path exists on the machine running rustc, i.e. the build platform. A Darwin machine cross-building Linux binaries (`pkgsCross.gnu64`) leaks and gets the remap; a Linux machine cross-building Darwin binaries (`pkgsCross.aarch64-darwin`) already has `/build` and is left alone. In the `buildHost` splice that actually lands in `nativeBuildInputs`, `hostPlatform` happens to coincide with `buildPlatform`, but only by accident of splicing.

The gate is a Nix-level `lib.optionals` on `propagatedBuildInputs` rather than a runtime shell check because any edit to `cargo-setup-hook.sh` or its substitutions would change the hook derivation on every platform and rebuild all of Linux for no output change. With this shape the Linux derivations are byte-identical.

### Rebuild impact

- Linux: none. `rustPlatform.cargoSetupHook.drvPath` and `hexyl.drvPath` are identical between the base and this branch for x86_64-linux and aarch64-linux, and for `pkgsCross.aarch64-darwin` evaluated from x86_64-linux. The x86_64-linux `hexyl` output evaluated from this branch substitutes directly from cache.nixos.org.
- aarch64-darwin: mass rebuild of every `cargoSetupHook` consumer (including `cargo`, `clippy`, `rustfmt`), hence `staging`.

### Verification (aarch64-darwin)

- `nix build -f . hexyl --no-link --rebuild`: passes, twice.
- `strings hexyl | grep -c /nix/var/nix/builds` = 0; `grep -c /build/hexyl-0.17.0-vendor` = 34. The sorted set of `/build/...` strings is identical to the x86_64-linux binary from cache.nixos.org.
- `hexyl --version` and a hexdump run work.
- `nix build -f . tests.rust-hooks`: all six tests pass.
- `release.nix` evaluated with `system = "x86_64-linux"`, as Hydra does, lists `tests.rust-hooks.cargoSetupHookRemapBuildDir` for aarch64-darwin, aarch64-linux and x86_64-linux.
- Scoped `nixpkgs-review pr 561970 --systems aarch64-darwin -p hexyl -p python3Packages.pydantic-core -p tests.rust-hooks.cargoSetupHookRemapBuildDir -p cargo` on the `staging` base (rustc 1.98.1 built locally): all four build. `nix build --rebuild` on the results: `hexyl`, `cargo` and the test are bit-reproducible. `pydantic-core` is not, see below.
- `python3Packages.pydantic-core` (maturin path, no `buildRustPackage`): the extension `.so` goes from 135 `/nix/var/nix/builds/...` strings on the unpatched base to 0, all now under `/build/pydantic-core-2.46.4-vendor/...`. `grep -rlaF /nix/var/nix/builds` over all outputs finds exactly one remaining file, `dist-info/sboms/pydantic-core.cyclonedx.json`.

### Known limitations

- maturin packages are improved but not yet reproducible. Since maturin 1.12 (PEP 770 SBOM support, PyO3/maturin#2980) `maturin build` writes a CycloneDX SBOM into `dist-info/sboms/`, and its root `bom-ref` is `path+file:///nix/var/nix/builds/nix-<pid>-<random>/source/<crate>#<version>`, i.e. the source directory. That string is produced by `cargo-cyclonedx` from cargo metadata, not by rustc, so `--remap-path-prefix` cannot touch it; it is the only remaining difference in the `pydantic-core` `--rebuild` (the SBOM and the `RECORD` hash of it). `maturin build --help` in 1.15 offers no opt-out. This needs a separate fix in `maturinBuildHook` or upstream and is out of scope here.
- A vendored dependency that uses `file!()` at runtime to open its own sources would see a non-existent `/build/...` path on Darwin. Linux already differs from a plain cargo build in the same way, so this is not a new class of breakage.
- Paths embedded via `env!("CARGO_MANIFEST_DIR")` are not covered by `--remap-path-prefix`. None were observed in hexyl.

### Automation/AI disclosure

Root-cause analysis, the proof of concept, and the design constraints are the author's. The implementation, the drvPath comparison, and the build verification were done with OpenCode (Anthropic Claude Fable 5.1) and reviewed by the author; the commit carries the corresponding `Assisted-by:` trailer. This description was drafted with the same tool and edited by the author.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (Scoped to four representative packages, see Verification; a full run rebuilds every Rust package on aarch64-darwin.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561970
base-commit: 1a5e3f739a9fc8c8a89448c593b05ada89ad3ae5
