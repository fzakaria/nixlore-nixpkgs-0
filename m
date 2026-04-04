From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv, trivial-builders: replace `// optionalAttrs` with nullable attr names
Date: Sat, 04 Apr 2026 22:35:00 +0000
Message-ID: <506774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506774
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #430969 and #430132. Replace remaining `// optionalAttrs` patterns with `${if cond then "name" else null} = value;` to avoid per-derivation closure allocations and `//` merge operations. Please review diff with whitespace difference disabled

## Changes

- **make-derivation.nix**: inline Darwin, Windows, outputChecks blocks and the `env'`/`__structuredAttrs` patterns in `mkDerivationSimple`
- **trivial-builders/default.nix**: inline `optionalAttrs` in `runCommandWith` and `symlinkJoin`
- Add perf comment at top of `make-derivation.nix` to discourage reintroducing `// optionalAttrs`

## CI eval comparison (full nixpkgs, mean across all 4 platforms)

| metric | before | after | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 25,793,555 | 24,960,472 | -833,082 | **-3.31%** |
| nrOpUpdates | 4,762,810 | 4,373,432 | -389,378 | **-8.27%** |
| envs.number | 28,748,660 | 27,885,846 | -862,814 | **-3.07%** |
| envs.bytes | 579 MB | 565 MB | -14 MB | **-2.52%** |
| sets.number | 6,675,086 | 6,476,370 | -198,716 | **-3.35%** |
| nrThunks | 38,948,662 | 38,425,108 | -523,554 | **-1.31%** |
| values.bytes | 863 MB | 855 MB | -8 MB | **-0.98%** |
| gc.totalBytes | 3,600 MB | 3,594 MB | -7 MB | **-0.16%** |

CI eval comparison: per-platform breakdown (sum of all 14 chunks)
| metric | x86_64-linux | aarch64-linux | x86_64-darwin | aarch64-darwin |
|---|---|---|---|---|
| nrFunctionCalls | **-3.25%** (434M → 420M) | **-3.38%** (387M → 374M) | **-3.14%** (303M → 293M) | **-3.11%** (320M → 310M) |
| nrOpUpdates | **-7.97%** (79.1M → 72.8M) | **-8.15%** (71.7M → 65.9M) | **-8.30%** (56.8M → 52.1M) | **-8.35%** (59.1M → 54.2M) |
| nrOpUpdateValuesCopied | +2.00% (674M → 687M) | +2.22% (581M → 594M) | +0.97% (574M → 579M) | +0.93% (600M → 605M) |
| envs.number | **-3.13%** (485M → 470M) | **-3.25%** (432M → 418M) | **-2.77%** (337M → 328M) | **-2.74%** (356M → 346M) |
| envs.bytes | -2.59% (9.7 GB → 9.4 GB) | -2.67% (8.7 GB → 8.5 GB) | -2.29% (6.8 GB → 6.7 GB) | -2.26% (7.2 GB → 7.0 GB) |
| sets.number | -1.70% (114M → 112M) | -1.74% (103M → 101M) | **-4.68%** (77M → 74M) | **-4.73%** (80M → 77M) |
| nrThunks | -1.84% (648M → 636M) | -1.89% (585M → 574M) | -0.68% (464M → 461M) | -0.65% (484M → 481M) |
| gc.totalBytes | -0.15% (58.6 GB → 58.5 GB) | -0.13% (52.0 GB → 52.0 GB) | -0.23% (44.6 GB → 44.5 GB) | -0.24% (46.4 GB → 46.3 GB) |

Darwin shows larger `sets.number` reduction (-4.7%) because the Darwin-specific `optionalAttrs` blocks were inlined.
`nrOpUpdateValuesCopied` increases slightly as expected: nullable attrs produce larger attrset literals, so each remaining `//` copies more keys — but far fewer merges total.

Local benchmark: forcing all top-level .drvPath (~470k function calls)
| metric | baseline | optimized | delta | % change |
| - | - | - | - | - |
| nrFunctionCalls | 469,589 | 451,788 | -17,801 | **-3.79%** |
| nrOpUpdates | 61,017 | 53,024 | -7,993 | **-13.10%** |
| nrOpUpdateValuesCopied | 2,205,342 | 2,203,290 | -2,052 | -0.09% |
| envs.number | 531,489 | 512,320 | -19,169 | **-3.61%** |
| envs.bytes | 10,823,144 | 10,505,496 | -317,648 | **-2.93%** |
| sets.number | 146,858 | 144,612 | -2,246 | -1.53% |
| nrThunks | 891,393 | 876,318 | -15,075 | -1.69% |
| values.number | 1,599,271 | 1,584,196 | -15,075 | -0.94% |
| gc.totalBytes | 104,538,192 | 104,257,696 | -280,496 | -0.27% |

Local benchmark: hello.drvPath (~950 derivations in closure)
| metric | baseline | optimized | delta | % change |
| - | - | - | - | - |
| nrFunctionCalls | 154,429 | 152,145 | -2,284 | **-1.48%** |
| nrOpUpdates | 18,659 | 17,657 | -1,002 | **-5.37%** |
| envs.number | 174,765 | 172,240 | -2,525 | **-1.44%** |

Repro:
```bash
NIX_SHOW_STATS=1 nix-instantiate --eval \
  -E '(import ./. {}).hello.drvPath' 2>stats.json >/dev/null
jq . stats.json
```
## Things done

- [x] Tested on `hello.drvPath` — same derivation hash before/after
- [x] Tested on `pkgsCross.aarch64-multiplatform.hello.drvPath` — evaluates correctly
- [x] No metric regressions in important benchmarks

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506774
base-commit: ab2bcff420f677f1d13872a67cff700e88e926fa
