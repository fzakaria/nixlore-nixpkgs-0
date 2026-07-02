From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 04:07:06 +0000
Message-ID: <537659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.meta-types: add binary either/both combinators

With `checkMeta = true` (the CI and Hydra configuration), the `meta-types` `verify` functions run for every meta attribute of every package. The `union`/`intersection` verifies were `v: any (func: func v) funcs`, which allocates a closure and calls the `any`/`all` primop on every single verification.

Every in-tree use has exactly two members, so this adds binary `either`/`both` combinators whose verify is simply `v: v1 v || v2 v` — no per-call closure allocation, no primop call, and short-circuit behavior is explicit — and switches the `check-meta.nix` call sites to them. `union`/`intersection` are kept for potential future use.

### How the types are actually used

The only `union`/`intersection` constructions in the tree are the six sites in `check-meta.nix`'s `metaType`, all 2-member. Instrumented counts of every `verify` invocation confirm it dynamically:

| workload | `union` calls | `intersection` calls | members |
|---|---:|---:|---|
| CI eval chunk (5000 attrs, `checkMeta = true`) | 1,331,231 | 17,433 | 100% 2-member |
| `hello` outPath, `checkMeta = true` | 10,194 | 261 | 100% 2-member |
| `hello` outPath, default config | 0 | 0 | — |
| NixOS minimal ISO toplevel | 0 | 0 | — |

So a binary interface fits the actual usage exactly, and workloads without `checkMeta` never call these at all.

### Results

Measured on one 5000-attr CI eval chunk (`ci/eval/chunk.nix` via `nix-env -qa --out-path --json --meta`, `checkMeta = true`), stats from `NIX_SHOW_STATS` (deterministic counters, identical across runs):

| metric | before | after | Δ |
|---|---:|---:|---:|
| function calls | 13.55 M | 12.14 M | **−10.4%** |
| primop calls | 6.49 M | 5.13 M | **−20.9%** |
| thunks | 18.13 M | 16.78 M | −7.5% |
| envs allocated | 14.74 M | 13.33 M | −9.6% |
| GC allocations | 2296 MB | 2252 MB | −1.9% |

CPU work as retired user instructions (`perf stat -e instructions:u`, pinned core, same checkout for both sides, alternated runs): **−2.81%** for the whole chunk eval, reproducible to ±0.05%.

NixOS evaluations are unaffected (they don't set `checkMeta`); this targets CI/Hydra-style package-set evals.

### Verification

- Full CI eval chunk output (`nix-env -qa --out-path --json --meta`, 5000 attrs): byte-identical before/after — no derivation or meta changes.
- `lib/tests/misc.nix` and `lib/tests/modules.sh` (407 tests): all pass.
- `meta-types.nix` is documented as internal and unstable, and `check-meta.nix` is its only consumer, so the interface change is contained.

Assisted-by: Claude Code (Claude Fable 5)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/537659
base-commit: 409298523758f00a3d7b36c90499011a9f180494
