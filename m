From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Wed, 12 Aug 2026 22:13:28 +0000
Message-ID: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds CHICKEN Scheme [6.0.0](https://code.call-cc.org/releases/6.0.0/NEWS) as `chickenPackages_6`: compiler, egg builder, and the 277 eggs ported so far. `chicken`, `chickenPackages`, `eggDerivation` and `fetchegg` are untouched and still point at CHICKEN 5.

CHICKEN 6 raises the egg binary version from 11 to 12 and has its own egg channel, so it has to be a new set rather than an update of `chickenPackages_5`.

Two things a reviewer should know up front:

* **CHICKEN 5 and 6 now share one set of expressions**, in `pkgs/development/compilers/chicken/common/`, as @corngood and @DerGuteMoritz asked. Each release directory keeps only `deps.toml`, `overrides.nix` and a ~20-line `default.nix`.
* **That rebuilds the whole CHICKEN 5 egg set** (621 eggs + compiler). No change to what they contain is expected. This targets `master` rather than `staging` on @corngood's advice: the rebuilds are almost all eggs, which are leaf packages, and are no worse than a routine `chicken` update.

Both sets were built in full on x86_64-linux, aarch64-linux and aarch64-darwin. 276 of the 277 CHICKEN 6 eggs build on Linux; `feathers` is marked broken.

| System | Built | Failed |
|---|---:|---:|
| `x86_64-linux` | 885 | 0 |
| `aarch64-linux` | 884 | 1 |
| `aarch64-darwin` | 871 | 3 |

Every failure is a CHICKEN 5 egg that this PR does not touch the sources of; see the Darwin section below and the review comments for each.

The commits are individually buildable and reviewable in order: the first six add CHICKEN 6 as its own tree, the rest respond to review and to Darwin testing. Automation disclosure is at the bottom, per the [AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

**What the shared refactor changes for CHICKEN 5**
The two releases differ only in version, egg binary version and egg channel, so the compiler derivation, egg builder, scope, egg-metadata reader and update script are now parameterised by those. Four differences fall out for CHICKEN 5, three of them real:

* **The bootstrap stage is gone.** Building a throwaway compiler and rebuilding with it is a leftover of the CHICKEN 4 expression, which patches Scheme sources and so needs a working CHICKEN to regenerate C. CHICKEN 5 needs no patch and ships the generated C.
* **`checkTarget = "check"` is set, so CHICKEN 5's test suite actually runs.** It was being silently skipped: the generic check phase probes with a bare `make`, which fails for both releases because `PLATFORM` only comes from `makeFlags`. It passes — 76 sections in 12 minutes, with the two tests `postPatch` disables still disabled.
* **The setup hook is generated from the binary version** with `replaceVars`, instead of one hand-edited copy per release.
* `dontConfigure = true` now applies to CHICKEN 5 too, which is a no-op: it has no `configure` script.

The egg builder gains CHICKEN 6's egg-cache export (harmless for 5) and two review fixes: the export happens once rather than in both phases, and the wrapper no longer prefixes `PATH` with `$CHICKEN_REPOSITORY_PATH`. The latter was inherited from CHICKEN 4 and has never made sense — that variable is a search path of egg repository directories holding compiled modules and `.egg-info` files, not executables — and it baked the build-time repository path into every wrapped program.

CHICKEN 4 is left out: it predates `deps.toml`/`update.sh`, patches and regenerates the compiler's own sources, and is [unsupported upstream](https://wiki.call-cc.org/man/4/The%20User's%20Manual#outdated-chicken-release), so there is little to share. Flagging it for removal, as @DerGuteMoritz suggests, is #559203.

**What CHICKEN 6 needs that CHICKEN 5 did not**
Each of these came out of testing 6.0.0, not from the release notes.

**The new `configure` script is not used (`dontConfigure = true`).** It is hand-written, not autoconf: its whole job is to write `PLATFORM=`, `PREFIX=`, `C_COMPILER=` and friends into `config.make`, and it *rejects* unrecognised options, including the `--build=`/`--bindir=` flags stdenv's generic configure phase passes (suppressing those would need `configurePlatforms = [ ]` and `setOutputFlags = false`). `GNUmakefile` includes `config.make` and command-line `make` variables take precedence over it, so passing them to `make` is exactly equivalent and CHICKEN 5's `makeFlags` block carries over verbatim.

**`CHICKEN_EGG_CACHE` must point somewhere writeable.** `chicken-install` now takes a lock in its egg cache even when building from the current directory, and the cache defaults under `$HOME`, which is not writeable in the sandbox. The cache stays empty — with `-cached` the unpacked egg is still built in place — so this is a lock-directory fix, not a change of strategy.

**The `.egg-info` version workaround is kept.** [Ticket 1855](https://bugs.call-cc.org/ticket/1855) is still present in 6.0.0: with a clean `CHICKEN_EGG_CACHE`, an egg whose `.egg` carries no `version` property installs with no version at all. (A dirty cache silently supplies whatever version it remembers, which is how this is easy to miss.)

**`r7rs` joins the stripped dependencies.** `setup.defaults` maps both `srfi-4` and `r7rs` to nothing — they are core in CHICKEN 6, with no egg to install. `cond-expand` is stripped for a different reason, noted in the source: `read-egg.scm` flattens conditional dependency forms to their head, and the one egg using such a form restricts it to CHICKEN 5.

**CHICKEN 5's test disables are not carried over.** The whole 6.0.0 suite passes (83 sections), including the "module tests (static link)" and "linking tests" sections CHICKEN 5 `sed`s out.

**The egg set**
`deps.toml` is generated, unedited, by `common/update.sh`, which now takes the release as an argument. It clones upstream's `eggs-<major>-latest` — the same `<name>/<version>/<name>.egg` tree the egg server uses — prefetches each tarball and reads the metadata with CHICKEN's own reader. It also carries @nagy's fix from #550864, which skips `.egg` files that are not the egg's own; without it, an egg shipping several produces bogus entries.

`overrides.nix` was written from a full build of the set rather than ported from CHICKEN 5: only 11 of that file's 96 entries are needed, because most of the eggs they refer to are not ported yet. Nine are the usual "binds to a native library" case. Two would have been wrong if ported verbatim:

* `svn-client` no longer hardcodes `/usr/include/subversion-1` but asks `pkg-config` for everything, so the CHICKEN 5 substitution is unnecessary (and would fail, thanks to `--replace-fail`).
* `constructive-solid-geometry`, new in CHICKEN 6, hardcodes `-I/usr/include/opencascade`. `buildInputs` alone is not enough: the headers are in a *subdirectory* of the include path the compiler wrapper adds, so the egg gets an explicit `-I`.

`feathers` is the one failure. Its `.egg` declares no source for the program it builds, so `chicken-install` falls back to a `feathers.scm` that the tarball does not contain — the egg is really implemented in Tcl. It only fails here because `eggDerivation` builds and installs in two separate `chicken-install` runs, which is why upstream has not hit it; thanks to @DerGuteMoritz for diagnosing it. Upstream intends to deprecate the egg, so it is marked broken rather than worked around. Eggs are marked broken with a one-line reason rather than dropped, as in the CHICKEN 5 set.

`transducers` and `generalized-arrays` were broken when this PR was opened and are not any more: `transducers` is unchanged at 0.10.0, but `srfi-253` went from 0.2.0 to 0.3.1 and `transducers.numbers` now resolves.

`egg2nix` is deliberately not packaged for CHICKEN 6. It is vestigial even for CHICKEN 5, whose set has been generated by `update.sh` since the move to `deps.toml`; only CHICKEN 4 still uses it and there is no CHICKEN 6 branch upstream. The documentation commit corrects the manual, which still described the old `egg2nix eggs.scm > eggs.nix` workflow (`eggs.scm` has not existed there for some time).

**Platform-specific failures**
Both egg sets were built on aarch64-darwin, which as far as I can tell has never happened for this set: Hydra does not build it there. x86_64-darwin could not be tested, for want of Rosetta on the machine I have.

Three CHICKEN 6 eggs failed for one shared reason — a Darwin bundle must resolve every symbol at link time, where a Linux shared object may leave them to the loader, so a missing link dependency goes unnoticed on Linux:

* `bvconv` binds to `iconv`, which is in glibc but a library of its own on Darwin.
* `constructive-solid-geometry` names every OpenCASCADE library it uses except `TKBO`, which defines the `BRepAlgoAPI_*` boolean operations it calls. On Linux that library arrives anyway as a transitive dependency of `TKBool`, so the egg links and loads; the option is added unconditionally, since the dependency is real on both platforms.
* `nutils` calls `mempcpy`, a GNU extension Darwin's libc does not provide, so it is marked broken there, as is `tkgui`, which fails only because it depends on it.

The three remaining Darwin failures are all CHICKEN 5 eggs -- `fusion-arrays` (needs OpenMP, which Apple clang does not ship), `hypergiant` and `libyaml` (undefined symbols at link) -- and each fails identically at this branch's base, so they are pre-existing Darwin breakage that a full build merely makes visible.

`libyaml` also fails on aarch64-linux, where this PR is equally unlikely to be the cause: Hydra's most recent finished build of that job is `chicken-libyaml-1.0.3`, from 2026-05-20, so the current 2.0.1 has never been built on aarch64-linux at all. It builds on x86_64-linux, both here and on Hydra.

Fixing any of these is out of scope here, but I am happy to follow up separately.

Neither release runs its test suite on Darwin. That exclusion was inherited without explanation from the CHICKEN 5 expression and is now commented: CHICKEN 5's `runtests.sh` drives the compiler through `/usr/bin/env`, which the sandbox denies, and CHICKEN 6's csc tests run binaries whose install name `install_name_tool` has already rewritten to a `$out` that does not exist until the install phase.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Platform coverage is split: I built x86_64-linux and aarch64-darwin myself, and @corngood's [nixpkgs-review-gha run](https://github.com/corngood/nixpkgs-review-gha/actions/runs/34504198822) covers aarch64-linux, agreeing exactly with my numbers on the two systems we both built. x86_64-darwin remains untested.

Beyond the checklist: both test suites run in the sandbox on Linux, `passthru.tests.version` checks `csi -version` on both platforms, `postCheck` asserts `lib/chicken/<binary version>` is the repository path, and eggs were checked usable through the setup hook on both releases and both platforms (`csi -R srfi-1 -R matchable -p '(iota 5)'`). No release note: nothing existing changes behaviour.

## Automation disclosure

Produced with Claude Code (primary model: `claude-opus-5[1m]`), which wrote the Nix expressions, commit messages and this summary; the same disclosure is on each commit as an `Assisted-by:` trailer, per the [automation/AI policy]. I am accountable for it and have reviewed it. The claims above about the 6.0.0 build system, binary version, test suites, egg-cache lock and ticket 1855 were each checked against the real tarball before the corresponding expression was written, and every egg in both sets was built.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552047
base-commit: 7de9926b004901f172e4fc5a1ea72da556267c3b
