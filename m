From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 00:02:44 +0000
Message-ID: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: Co-authored by claude code

Follow-up to #506774, #430969, and #430132. Further eval performance improvements across hot paths. I used Claude to help. Most (95%+) perf gains are from the `lib/customisation` change (item 2); the rest are smaller wrapper/hook/stdenv `optionalAttrs` conversions.

> [!NOTE]
> **Rebased onto current master.** Three commits from earlier revisions of this PR have since landed upstream independently and have been dropped here to avoid duplication:
> - `make-derivation: skip env merge when mainProgram is null` → landed as [`fde4f1c5a058`](https://github.com/NixOS/nixpkgs/commit/fde4f1c5a058) using `attrs ? meta.mainProgram` to avoid forcing the lazy `commonMeta` thunk.
> - Equivalent `optionalAttrs` → nullable-attr conversions in `overrideDerivation` and `makeOverridable` → [`a72cd26ce`](https://github.com/NixOS/nixpkgs/commit/a72cd26ceb15) and [`6a07020e3`](https://github.com/NixOS/nixpkgs/commit/6a07020e3c17).
>
> Headline deltas (notably `nrOpUpdates`) are therefore smaller than earlier benchmark runs in this PR; the remaining wins come from `extendDerivation` restructuring and the wrapper/hook/stdenv conversions in the commits below.

## Changes

1. **make-derivation.nix**: remove no longer valid comment
2. **lib/customisation.nix**: fold the `all` attribute into the `listToAttrs` call alongside the outputs in `extendDerivation`, and inline `drvPath`/`outPath` into `commonAttrs` (4→3 `//` merges per derivation)
3. **stdenv/generic/default.nix**: convert 3 `optionalAttrs` in stdenv `derivation` call
4. **cc-wrapper**: inline Go passthru attrs, Darwin env vars, `fallback_sdk`
5. **bintools-wrapper**: same pattern as cc-wrapper for Darwin env vars and `fallback_sdk`
6. **top-level/stage.nix**: convert Darwin `extraBuildInputs` and `!isSupported` stdenv override
7. **rust/hooks**: convert 5 `optionalAttrs` for `testCross` in cargo hooks
8. **buildenv**: convert `nativeBuildInputs`/`buildInputs` `optionalAttrs` in the `compatArgs` block

## CI eval comparison (mean across 4 platforms, sum of all chunks each)

Source: `comparison` artifact from this PR's latest CI run (head `520089ba8066`). Deterministic metrics only; `time.cpu` omitted because it is noisy across CI runs.

| metric | before | after | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 262,416,023 | 262,329,027 | -86,996 | -0.03% |
| nrOpUpdates | 56,664,964 | 53,433,089 | -3,231,875 | **-5.70%** |
| nrOpUpdateValuesCopied | 603,093,960 | 566,034,360 | -37,059,599 | **-6.14%** |
| envs.number | 300,844,907 | 300,753,876 | -91,032 | -0.03% |
| envs.bytes | 5.93 GB | 5.93 GB | -1.4 MB | -0.02% |
| sets.number | 82,483,031 | 80,874,750 | -1,608,281 | **-1.95%** |
| sets.bytes | 17.29 GB | 16.73 GB | -571 MB | **-3.24%** |
| list.bytes | 0.84 GB | 0.88 GB | +42 MB | **+4.88%** |
| list.concats | 23,800,293 | 25,386,948 | +1,586,655 | **+6.67%** |
| nrThunks | 378,846,671 | 381,936,005 | +3,089,334 | +0.82% |
| gc.totalBytes | 41.54 GB | 40.83 GB | -727 MB | **-1.71%** |

The `list.{bytes,concats}` increase comes from the `extendDerivation` restructuring: `listToAttrs` with `++` builds list elements instead of intermediate attrsets via `//`. This is more than offset by the `sets.bytes` decrease (-571 MB vs +42 MB), for a net allocation savings of ~656 MB / -1.71% `gc.totalBytes`.

`nrThunks` increase is expected: `listToAttrs` with `++` creates thunks for list elements instead of intermediate attrsets via `//`.

Per-platform breakdown (sum across all chunks)
| metric | x86_64-linux | aarch64-linux | x86_64-darwin | aarch64-darwin |
|---|---|---|---|---|
| nrFunctionCalls | -0.03% (308.4M → 308.3M) | -0.03% (280.6M → 280.5M) | -0.03% (223.7M → 223.6M) | -0.04% (237.0M → 236.9M) |
| nrOpUpdates | **-5.79%** (68.2M → 64.2M) | **-5.58%** (61.4M → 58.0M) | **-5.71%** (47.6M → 44.9M) | **-5.72%** (49.5M → 46.6M) |
| nrOpUpdateValuesCopied | **-6.47%** (666.4M → 623.3M) | **-6.52%** (585.4M → 547.2M) | **-5.78%** (565.9M → 533.2M) | **-5.75%** (594.6M → 560.4M) |
| envs.number | -0.03% (354.6M → 354.5M) | -0.03% (322.5M → 322.4M) | -0.03% (255.7M → 255.6M) | -0.03% (270.5M → 270.4M) |
| envs.bytes | -0.02% (7.00 GB → 7.00 GB) | -0.02% (6.39 GB → 6.38 GB) | -0.02% (5.03 GB → 5.03 GB) | -0.03% (5.30 GB → 5.30 GB) |
| sets.number | **-1.90%** (102.6M → 100.6M) | **-1.84%** (92.4M → 90.7M) | **-2.06%** (66.1M → 64.8M) | **-2.06%** (68.8M → 67.4M) |
| sets.bytes | **-3.27%** (20.00 GB → 19.35 GB) | **-3.27%** (17.65 GB → 17.07 GB) | **-3.21%** (15.41 GB → 14.92 GB) | **-3.21%** (16.09 GB → 15.57 GB) |
| list.bytes | **+5.90%** (0.84 GB → 0.89 GB) | **+5.75%** (0.76 GB → 0.81 GB) | **+4.19%** (0.83 GB → 0.86 GB) | **+3.86%** (0.94 GB → 0.97 GB) |
| list.concats | **+9.24%** (21.0M → 22.9M) | **+8.74%** (19.3M → 21.0M) | **+4.99%** (26.7M → 28.1M) | **+4.92%** (28.2M → 29.6M) |
| nrThunks | +0.84% (448.5M → 452.3M) | +0.81% (405.3M → 408.6M) | +0.80% (324.3M → 326.9M) | +0.80% (337.2M → 339.9M) |
| gc.totalBytes | **-1.75%** (48.10 GB → 47.26 GB) | **-1.74%** (43.02 GB → 42.27 GB) | **-1.65%** (36.76 GB → 36.15 GB) | **-1.66%** (38.28 GB → 37.65 GB) |

Stale: local benchmark — hello.drvPath (~950 derivations in closure)
> [!WARNING]
> These local benchmark numbers were captured against an earlier revision of this PR that included commits since absorbed upstream (see top NOTE). They are kept for historical context only — see the CI comparison above for the current state.

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 152,145 | 151,376 | -769 | -0.51% |
| nrOpUpdates | 17,657 | 14,887 | -2,770 | **-15.68%** |
| nrOpUpdateValuesCopied | 1,098,547 | 1,093,331 | -5,216 | -0.47% |
| envs.number | 172,240 | 171,448 | -792 | -0.46% |
| sets.number | 52,526 | 50,923 | -1,603 | **-3.05%** |
| sets.bytes | 26,672,848 | 26,666,424 | -6,424 | -0.02% |
| list.bytes | 695,848 | 763,840 | +67,992 | **+9.77%** |
| list.concats | 3,410 | 4,539 | +1,129 | **+33.11%** |
| nrThunks | 274,672 | 278,506 | +3,834 | +1.40% |
| gc.totalBytes | 48,134,592 | 48,252,192 | +117,600 | +0.24% |

Stale: local benchmark — forcing all top-level .drvPaths
> [!WARNING]
> These local benchmark numbers were captured against an earlier revision of this PR that included commits since absorbed upstream (see top NOTE). They are kept for historical context only — see the CI comparison above for the current state.

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 110,225,036 | 109,782,488 | -442,548 | -0.40% |
| nrOpUpdates | 12,278,148 | 10,435,598 | -1,842,550 | **-15.01%** |
| nrOpUpdateValuesCopied | 197,442,016 | 192,017,627 | -5,424,389 | **-2.75%** |
| envs.number | 124,292,235 | 123,848,917 | -443,318 | -0.36% |
| sets.number | 32,884,900 | 31,582,489 | -1,302,411 | **-3.96%** |
| list.concats | 8,803,021 | 7,996,639 | -806,382 | **-9.16%** |
| nrThunks | 187,131,418 | 188,875,088 | +1,743,670 | +0.93% |
| gc.totalBytes | 15,801,516,816 | 15,785,149,168 | -16,367,648 | -0.10% |

Repro:
```bash
NIX_SHOW_STATS=1 nix-instantiate --eval -E '(import ./. {}).hello.drvPath' 2>stats.json >/dev/null
jq . stats.json
```
## Things done

- [x] Same derivation hash before/after (`hello`, `libgcrypt`, cross-compilation)
- [x] Multi-output packages verified (`openssl.{out,dev,all}`)
- [x] Verified `nodejs.outPath` evaluates without triggering the `Use nodejs-slim.outPath instead` deprecation warning (earlier revision of `extendDerivation` had a precedence bug that let `passthru.outPath` shadow the real `outPath`; fixed by keeping the final `{ drvPath; outPath; }` merge after `passthru`)
- [x] CI eval passes on all 4 platforms with 0 added/removed packages (6 changed: extra-container, nixos-container, nixos-install-tools, nixpkgs-manual, tests.lib-tests, tests.nixos-functions.nixos-test — expected from CI base branch drift)
- [x] `Lint / treefmt` passes (initial revision after rebase had 3 lines exceeding nixfmt's wrap threshold in `pkgs/build-support/rust/hooks/default.nix`; fixed in latest revision)
- [x] No metric regressions except expected list/thunk tradeoffs from `extendDerivation` restructuring

## Split-out changes

- `configureFlags` simplification (dropping `elem`+`optional`+`++` chain for a `concatMap` that respects user-specified `configurePlatforms` order) is split into a separate PR targeting staging because it changes emitted flag order for non-default `configurePlatforms` and causes a mass rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506793
base-commit: 64e79a178cb8eab2485e676ec40195d1818b5c09
