From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] Single package fixpoint step 2: add `mkPackage`
Date: Sat, 11 Apr 2026 15:41:50 +0000
Message-ID: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Part of #273815, continuing from #296769 (`mkPackage`, the single-fixpoint alternative to `stdenv.mkDerivation`) to rebase onto current master, complete its TODOs, and add a set of follow-up improvements and infrastructure that the original PR's discussion called for.

Disclaimer: i used a coding agent in the creation of this patch.

## What this PR addresses from the original TODO list

- [x] Port the `fileset` layer from the nix PR reference. (from #296769)
- [x] Rename `setup` (the mkDerivation-arg attrset) to something clearer - picked `stdenvArgs`.
- [x] Rebase the old `mkDerivation` interface on top of `mkPackage` as `mkDerivationAsPackage`, a thin shim over the new native `layers.stdenvMkDerivation` layer.

## What's new beyond the TODO list

### `layers.stdenvMkDerivation`: a native mkPackage layer for the full `stdenv.mkDerivation` surface

`layers.derivation` remains the minimal `makeDerivationArgument`-only layer.
`layers.stdenvMkDerivation` composes on top of it and implements the three semantics that live *outside* `makeDerivationArgument` in `pkgs/stdenv/generic/make-derivation.nix`:

- `env = { ... }` extraction (top-level merge, plus nested `structuredAttrs.env` under `__structuredAttrs = true`)
- `cmakeFlags` / `mesonFlags` cross-aware computation
- `NIX_MAIN_PROGRAM` from `meta.mainProgram`
- env validation (attrset-not-derivation, no key overlap with derivation args, scalar-or-derivation values)

### `pkgs/build-support/lib/mk-derivation-extras.nix`: shared helper

Most above semantics (env handling, `NIX_MAIN_PROGRAM` injection, and the env validation block) used to live in `make-derivation.nix` only; in this PR they are factored into a small shared helper that both the legacy `stdenv.mkDerivation` code path and the new `layers.stdenvMkDerivation` import, so adding a new mkDerivation-level semantic only touches one place. drvPath parity verified for bash / coreutils after the refactor.

### `baseLayer` decoupled from `drvAttrs`; `meta` defaults to `{ }`

Addresses the pre-existing `FIXME` in `make-package.nix`. `validity` and the `commonMeta` enrichment move into `layers.derivation` (where `drvAttrs` is actually populated). `baseLayer` stops hard-crashing on packages that omit `meta`, and a regression test for that case is included.

### `pkg.overrideExternalDeps` / `pkg.overrideLayers` on `public`

@roberth's own review comment on the original PR pointed out that `layers` is kept outside the regular `deps` fixpoint but the machinery to override it was never reachable from the resulting package - so there was no way to swap a layer implementation from a call site. Both methods are now exposed on the public package attrset with a regression test covering override propagation.

### `mkPackageWithDefaults`

From the discussion in #296769 about separating a pure package function from its default dependency choices. The sugar lets a package file export `{ function, defaults }`, where `function` references stable identifiers (e.g. `postgresql`) and `defaults` maps them onto the current concrete package (`postgresql_14`). A seed layer merges the defaults into `this.deps` so `.override` continues to work through the stable-identifier namespace.

### Package-set-style dependency arguments work

Addresses the cross-compilation concern raised by emilazy in the #296769 thread: `mkPackage`'s `layers.withDeps` already supports functions that take whole package sets (`pkgsBuildHost`, `pkgsHostTarget`) as arguments rather than individual spliced dependencies. The two styles produce bit-identical drvPaths under both native and cross compilation. Lock that in with`tests.mk-package-package-set-deps`, and document the capability in a doc comment on `layers.withDeps`.

## Canaries

Two real packages exercise the full single-fixpoint derivation layer end to end:

- `hello` -- `mkPackage` + `layers.stdenvMkDerivation` + user layer. Inherited from #296769 as the first canary; this PR moves it from `layers.derivation` to the full layer (which also fixes a latent bug: hello's `env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { NIX_LDFLAGS = "-liconv"; }` used to sit at the layer-output level where `layers.derivation` never reads it, so on darwin the linker flag hello actually needs was silently dropped. Moved into `stdenvArgs.env` where `layers.stdenvMkDerivation`'s env extraction picks it up). The `tests.overriding.repeatedOverrides-entangled-pname` test, which entangles `pkgs.hello` with `pkgs.figlet`, now passes against the mkPackage form for the first time.
- `netlify-cli` -- `mkPackage` + `layers.stdenvMkDerivation` + user layer + native `layers.buildNpmPackage`. Moved in this PR from `layers.derivation` to the full stdenv-mkDerivation surface so it exercises env extraction, cmakeFlags / mesonFlags, NIX_MAIN_PROGRAM injection, env validation, and `strictDeps` exposure (via `layers.buildNpmPackage`'s explicit `public.strictDeps = true`) against a real nixpkgs package end to end.

Both drvPaths shift from the `layers.derivation` baseline because the new layer adds `cmakeFlags` / `mesonFlags` / `NIX_MAIN_PROGRAM` (and on darwin, `NIX_LDFLAGS = "-liconv"` for hello), matching what upstream `stdenv.mkDerivation` applies and which `layers.derivation` deliberately does not.

## Shared helpers with upstream `make-derivation.nix`

`layers.stdenvMkDerivation` and upstream `stdenv.mkDerivation` used to reimplement the same five-step pipeline independently: extract `env` from the arg attrset, overlay `NIX_MAIN_PROGRAM` from `meta.mainProgram`, compute cmake/meson flags, nest `env` under `structuredAttrs.env` if `__structuredAttrs = true`, validate the overlaid env against the rest of the derivation args.

This PR collapses the whole pipeline into a single `processDerivationArgs { stdenvArgs, meta, makeDerivationArgument }` helper in `pkgs/build-support/lib/mk-derivation-extras.nix`. Both entry points now call it:

- `make-derivation.nix`'s former `env' = ...; derivationArg = ...; checkedEnv = ...` triplet reduces to a single `inherit (processDerivationArgs { ... }) derivationArg checkedEnv`.
- `layers.stdenvMkDerivation`'s former `nonEnvProcessedArgs / envAttrs / checkedEnv / processedStdenvArgs` dance reduces to the same, with the per-layer `nameArgs` (pname/version/name) prepended to `this.stdenvArgs` before being passed in.

As a side effect, the layer's `drvAttrs` computation now exactly matches upstream's order -- `derivationArg // checkedEnv` (makeDerivationArgument first, then top-level merge), rather than pre-merging `checkedEnv` into the makeDerivationArgument input. Both forms were equivalent for the shapes the regression suite covers, but matching the upstream order eliminates the last real structural difference between the two code paths. Any future mkDerivation-level semantic added by upstream now only needs to land in one place (`mk-derivation-extras.nix`) to propagate to both.

Also, `layers.stdenvMkDerivation` now exposes the `outputs` list on the public package attrset (`pkg.outputs = [ "out" "dev" ... ]`), matching `stdenv.mkDerivation`, so consumers that iterate `pkg.outputs` see the same thing via either path.

In the same spirit, `inputDerivation` (the build-time-deps-only passthru that `nix-build shell.nix -A inputDerivation` relies on) used to be a 40-line inline block in `make-derivation.nix`. It now lives in `mk-derivation-extras.nix` as `mkInputDerivation { derivationArg, stdenvShell }`, alongside the sibling `fixedOutputRelatedAttrs` / `outputCheckAttrs` constants. Both upstream `stdenv.mkDerivation` and `layers.stdenvMkDerivation` call it; `bash.inputDerivation.drvPath` is unchanged across the refactor.

`layers.stdenvMkDerivation.public` now also exposes `inputDerivation` and `all` directly, matching what `lib.customisation.extendDerivation` produces for legacy mkDerivation. `all` preserves the user's `outputs = [ ... ]` declaration order rather than sorting alphabetically, so `map (o: o.outputName) pkg.all` round-trips.

## Tests

New test suites in `pkgs/test/`:

- `tests.mk-derivation-as-package` - 32 cases covering the shim's plain-attrset form, `finalAttrs:` fixed-point form, name-only and name+version forms, buildInputs/nativeBuildInputs forwarding, `env` with `NIX_MAIN_PROGRAM` injection, `__structuredAttrs = true`, all three legacy `.overrideAttrs` call shapes, env validation failures (overlap with derivation args, non-scalar values), fixed-output derivations (`outputHash` / `outputHashAlgo` / `outputHashMode`, the fetchurl shape), and multi-output packages (`outputs = [ "out" "dev" "man" ]`) asserting parity on the top-level `drvPath`, the `outputs` list, and each per-output `outputName` / `outPath` / `drvPath`. Each drvPath-relevant case asserts parity against `stdenv.mkDerivation` directly, plus `inputDerivation` drvPath parity (both plain and fixed-output), an assertion that a fixed-output package's `inputDerivation` is *not* itself fixed-output, and `.all` parity (length and declaration order).
- `tests.mk-package-package-set-deps` - 4 cases covering native and cross equivalence between the traditional splicing style and package-set style, plus override at `pkgsBuildHost` granularity - as per suggestion at https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2435763707.
- `tests.mk-package-override-layers` - 5 cases covering the new `overrideLayers` / `overrideExternalDeps` sugar and the `meta` default regression check.
- `tests.mk-package-with-defaults` - 3 cases covering plain form, seeded stable identifier, and override chaining through the seed layer.
- `tests.overriding` (the upstream test suite) -- specifically the `repeatedOverrides-entangled-pname` case, which entangles `pkgs.hello` with `pkgs.figlet` and walks an `addEntangled` override chain. Passes against mkPackage's `hello` for the first time, exercising the new `baseOverrideAttrs` split end to end.

## Verification

drvPath parity against the master baseline was re-verified after each of the cleanup / refactoring steps. As of the tip of the branch:

| package         | via                                              | drvPath          |
|-----------------|--------------------------------------------------|------------------|
| `bash`          | `stdenv.mkDerivation`                            | unchanged        |
| `coreutils`     | `stdenv.mkDerivation`                            | unchanged        |
| `hello`         | `mkPackage` + `layers.stdenvMkDerivation`        | new baseline [1] |
| `netlify-cli`   | `mkPackage` + `layers.stdenvMkDerivation` + npm  | new baseline [1] |

[1] Both `hello` and `netlify-cli` shift to new baselines because `layers.stdenvMkDerivation` injects `cmakeFlags`, `mesonFlags`, and `NIX_MAIN_PROGRAM` (from `meta.mainProgram`), matching what upstream `stdenv.mkDerivation` applies. On darwin, hello additionally picks up `NIX_LDFLAGS = "-liconv"`, fixing a previously-dead layer-output-level `env = { ... }` attrset. Both packages still build and run cleanly (verified by `nix-build -A hello -A netlify-cli`).

## Remaining follow-ups

- Port more language-specific build helpers (`buildGoModule`, `buildPythonPackage`, ...) to native mkPackage layers, mirroring what `layers.buildNpmPackage` already does.
- mkPackage's `overrideAttrs` `prev` view exposes `passthru` / `meta` / `pname` / `version` / `name` -- enough for the entangled chain that nixpkgs currently exercises -- but doesn't yet expose every attr legacy `extendDerivation` makes available. More niche `super.<key>` patterns may still differ.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested via new `pkgs/test/*` regression suites (44 cases across 4 suites), upstream `tests.overriding` (entangled chain on mkPackage `hello`), `tests.cc-wrapper.default`, real builds of `hello` and `netlify-cli`.
- [x] No existing drvPaths changed except `hello` and `netlify-cli`, which deliberately move onto `layers.stdenvMkDerivation` and pick up `cmakeFlags` / `mesonFlags` / `NIX_MAIN_PROGRAM`.
- [x] `lib/tests/modules.sh` still passes cleanly.
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509008
base-commit: 9b481b0ed62325ec0921e059a676e3ef9096d3c7
