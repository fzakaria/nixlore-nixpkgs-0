From: "maxxagent" <maxxagent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] smt-switch, pono: init with Bitwuzla, cvc5 and Z3 backends
Date: Tue, 10 Nov 2026 23:19:54 +0000
Message-ID: <586460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586460
X-GitHub-Login: maxxagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Package [smt-switch](https://github.com/stanford-centaur/smt-switch) and [pono](https://github.com/stanford-centaur/pono) with shared Bitwuzla, cvc5 and Z3 backends, and add `mjliiii` to the maintainer list.

@MJLiiii (Mingjia Li) requested these packages and agreed to be tagged here; please comment to confirm/claim maintainership.

### Version selection

The latest stable releases inspected were pono 2.0.0 and smt-switch 1.1.6. The pono release hardcodes a bundled static smt-switch installation, and the smt-switch release lacks the CMake package export used by newer pono.

I also inspected pono main `2bdce7576b871dde7732ed8ee89424ec99d096fb`, which pins smt-switch `d307053e9b9a427a1105dc651a5a7d4b4c032570`. That combination actually failed configuration against my system nixpkgs' cvc5 1.3.4: it requires cvc5 >= 1.4.0. Rather than weaken that lifetime-related version requirement, these packages use compatible post-release snapshots:

- smt-switch `9fb546fa1a29a7365837ceed1e49c58605610ce0`, version `1.1.6-unstable-2026-09-21`.
- pono `fa7f8ced98d624a733166f9915dd5cd20b4f9a27`, version `2.0.0-unstable-2026-09-20`.

### Build and test fixes

- Use only the shared Bitwuzla library and do not re-link its private SAT backends.
- Shared cvc5 already resolves CaDiCaL/LibPoly; do not require or re-link their static archives from smt-switch's exported package.
- Backport upstream smt-switch fixes [#713](https://github.com/stanford-centaur/smt-switch/pull/713) (exact term/sort identity, function-sort signatures) and [#939](https://github.com/stanford-centaur/smt-switch/pull/939) (reference-counted BVComp construction). Real pono tests exposed incorrect comparisons and Z3 `unreachable` failures without these fixes.
- Fix pono's partial-model handling of Z3's hexadecimal bitvector values. Without this patch, `test_partial_model` produces an unsound cube and fails.
- Find `btor2parser.h` under `include/btor2parser`, add pkg-config, and put flex in both native and target build inputs for `FlexLexer.h` under strictDeps.
- Build pono's EXCLUDE_FROM_ALL tests through the upstream `check` target; preserve installed shared-library RPATHs.

## Validation

Both packages were really built from source in a Nix sandbox (`sandbox = true`) on x86_64-linux, using `nix-build` against the system `<nixpkgs>` and real source hashes:

- smt-switch: **58/58 CTest entries passed**, 4.24 seconds.
- pono: **28/28 CTest entries passed**, 44.76 seconds.
- `pono --help` and `pono --version` work (the upstream development version is `2.1.0.dev0`).
- For each of Bitwuzla (`bzla`), cvc5 and Z3: a toggling one-bit BTOR2 example produces `sat / b0` with BMC, and an invariant example produces `unsat / b0` with induction, without LD_LIBRARY_PATH. Pono's exit codes are 0 for sat and 1 for unsat.
- `ldd` finds all libraries, and fixupPhase checks for forbidden `/build/` RPATH references successfully.

Reproduction used a small overlay registering both packages and the new maintainer:
```sh
nix-build -A smt-switch --cores 8 --max-jobs 2
nix-build -A pono --cores 8 --max-jobs 2
```
**Validation boundary:** the system nixpkgs used Bitwuzla 0.9.0, cvc5 1.3.4, Z3 4.16.0, fmt 12.1.0 and gtest 1.17.0. GitHub master already has newer solver versions (Bitwuzla 0.9.1, cvc5 1.4.2, Z3 5.3.3); the above is not a claim that those newer dependency versions have been locally tested. CI/review should check that combination too.

## Things done

- [x] Built on x86_64-linux.
- [x] Enabled and passed checkPhase for both packages.
- [x] Tested installed pono with all three requested solver backends.
- [x] Ran nixfmt on package expressions and `git diff --check -- '*.nix'` (unified-patch context markers are excluded from the whitespace check).
- [ ] Other architectures/platforms.

This pull request was opened by an AI agent at the request of a group chat participant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586460
base-commit: 6cde4ae17c0b09705bf157d93edc50c5377be74d
