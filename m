From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mise: 2026.8.6 -> 2026.9.18
Date: Tue, 22 Sep 2026 18:11:22 +0000
Message-ID: <565961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jdx/mise/releases/tag/v2026.9.13
https://github.com/jdx/mise/releases/tag/v2026.9.14
https://github.com/jdx/mise/releases/tag/v2026.9.15
https://github.com/jdx/mise/releases/tag/v2026.9.16
https://github.com/jdx/mise/releases/tag/v2026.9.17
https://github.com/jdx/mise/releases/tag/v2026.9.18

Five commits: the 2026.9.13 update, which moves the check phase onto nextest; a follow-up to 2026.9.15, which adapts to upstream's workspace split; and small bumps to 2026.9.16, 2026.9.17 and 2026.9.18.

### 2026.8.6 -> 2026.9.13

The mise commit also moves the check phase onto `cargo nextest`, the runner the suite is written for (upstream CI runs it exclusively; the repo ships `.config/nextest.toml`). Tests move or unlink the process cwd, so under `cargo test`'s single shared process every later `env::current_dir()` fails with ENOENT once one test has done so — ~23 unrelated tests fail on darwin. Process-per-test makes the class disappear. `dontUseCargoParallelTests` stays: the tests share one fixed fixture `$HOME`, and without it the hook's `-j $NIX_BUILD_CORES` would override upstream's `test-threads = 1`.

- `NEXTEST_PROFILE=ci-shared` is upstream's profile for shared runnersslow-timeout kills, no retrie
- `checkFlags` switch to `--skip PATTERN` (two list elements); nextestemulation rejects `--skip=`.
- `dont-reset-fixtures-when-listing.patch` is dropped — submitted upstjdx/mise#13455 and contained
- coreutils prepended for helpers spawned with `PATH=/usr/bin:/bin`; `fixture shebang substituted.
- `postInstall` `usage` substitutions dropped: completions call `mise __complete_word__` now.
- Four Linux-only skips — upstream runs unit tests on macOS/Windows only, so these   never ran on Linux anywhere: diutil`, the spm probe symlinks `/bin/cp` (upstream's own `default.nix` skips it too), and `archive_boundary` chmods setuid.

Overlaps #561305 (2026.8.6 → ` substitution breaks the spmassertion on darwin and doesn't help on Linux (the `sh` canary fires first). Under nextest the test passes unmodpped on Linux.

### 2026.9.13 -> 2026.9.15

Upstream split mise into a lis (jdx/mise#13647 andpredecessors); most of the code we patch, and its tests, moved to `crates/mise-util`.

- The `git`, `env_diff`, `cmd`, `inline_command` and `age-plugin-se` substitutifollow the code into `crates/ng one moves to`src/testing.rs`.                                                              - `mise-util` is tested alongse --package mise-util`).Otherwise the tests for the patched runtime code (`git`, `env_diff`) and the tesubstitutions would silently test:unit-ci` runs every other workspace member in a second pass with default features; we don't — those cratearen't patched here, and a sech of the dependency tree witha different feature set. Running `mise-util` in the same pass costs no extra   compilation: `mise --all-featof `mise-util`'s features.
- `mise-util`'s own tests keep caches under the real `$HOME` (only mise's test constructor isolates it), so t a temp dir.
- Two new darwin skips, both new in 2026.9.15 and both needing a running cfprefsd like the `system::defaults` skips(`test_host_uuid_names_core_foundation_byhost_files`, `test_sandboxed_round_trip_wr

### 2026.9.15 -> 2026.9.16

- Upstream moved the `cmd` teil/src/cmd.rs` into`crates/mise-util/src/cmd/tests.rs`; the `PATH=/usr/bin:/bin` substitution follows
them. All other substitutions

### 2026.9.16 -> 2026.9.17

- Version and hash bump only;ps still apply unchanged.

### 2026.9.17 -> 2026.9.18

- Version and hash bump only;ps still apply unchanged. The62 new tests (among them additions to `crates/mise-util/src/cmd/tests.rs`) pass on
darwin without new skips.

aarch64-darwin, 2026.9.18:

```
Summary [ 153.563s] 4658 tests run: 4658 passed, 356 skipped
```

## Things done

- Built on platform:
  - [ ] x86_64-linux (passed at 2026.9.12; not re-run since — `mise-util`'s tests have
never run on Linux)
  - [ ] aarch64-linux
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests` (`mise.tests.version`, `mise.tests.usageCompat`; aar
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionalsually in `./result/bin/`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other
READMEs.
- [x] Follows the [automation/AI policy] (AI-assisted: Claude Code; models:
anthropic/claude-fable-5, antropic/claude-opus-5-5;disclosed on all five mise commits via `Co-Authored-by:` trailers. This PR description
was also drafted with Claude

[CONTRIBUTING.md]: https://gib/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]:https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]:https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Package tests]:https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565961
base-commit: 5368937fa890390c4db533b8af5e48583cab0c43
