From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] duckdb: discard unit test output on all platforms
Date: Wed, 04 Nov 2026 21:21:16 +0000
Message-ID: <583325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583325
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install check sends the stdout of DuckDB's unit test runner (`./test/unittest`) to `/dev/null`, but only on x86_64. That condition was added in https://github.com/NixOS/nixpkgs/commit/4f1b1fac3d3d16854a998e3f2171f2f42e18dbae for https://hydra.nixos.org/build/337747651. On aarch64-linux the output still goes to the build log, where it exceeds Hydra's default log size limit (`max_log_size`, 64 MiB). On the nixos-cuda Hydra, the duckdb-1.5.5 build https://hydra.nixos-cuda.org/build/1285288 hit the limit, and 469 aarch64 jobs in https://hydra.nixos-cuda.org/eval/52113 were aborted with "Log limit exceeded" as a result.

This PR drops the `isx86_64` condition so stdout is discarded on every platform, and updates the FIXME comment to say why.

### Why the output is so large

I built unpatched master (adff9cd5b5af70a101cfb68cba1a8a53c3c853fc, `/nix/store/m18la7bd992cpzjw6mfbragzg20vs3xv-duckdb-1.5.5.drv`) on aarch64-linux. Locally there's no log limit, and the build log came to 192,642,760 bytes (~184 MiB). Of that, 192,346,771 bytes are the install check, and 99.8% of those bytes are spaces.

DuckDB's bundled Catch (`renderTestProgress` in `third_party/catch/catch.hpp`) checks `isatty(1)`. That's true in the Nix builder, where stdout is a pseudo-terminal, so Catch uses its TTY mode: it rewrites one progress line per test with `\r` and pads each line to `TerminalWidth()`. That function calls `ioctl(0, TIOCGWINSZ, &w)` on stdin, which is `/dev/null` in the sandbox. The call fails, so `w.ws_col` is uninitialized. In my run most of the ~4,565 progress records were padded to ~44,700 columns. The width is garbage, so the log size varies by platform and build. That fits the > 250 MiB seen on x86_64-linux and the > 64 MiB on the nixos-cuda Hydra.

With this change, the aarch64-linux build log is 296,368 bytes (~289 KiB).

Possible follow-up, not tested and not part of this PR: piping stdout through `cat` instead of discarding it would make Catch print one plain line per test, without padding. That would keep the test names and Catch's failure details in the log at a reasonable size. The underlying bug (reading the terminal width from stdin when only stdout was checked, and ignoring the `ioctl` failure) could also be reported to DuckDB.

### Do test failures still show up?

Only stdout is discarded, and I checked how the 1.5.5 runner reports failures:

- **Exit status.** `test/unittest.cpp` returns the result of `Catch::Session().run(...)`, which is `min(255, max(errors, failed assertions))`, so any failure still fails the build.
- **sqllogictest failures** (the `.test` files, i.e. most of the suite). `SQLLogicTestLogger` writes the failing query, the expected and actual results, and the error to `std::cerr`. After the run, `unittest.cpp` also prints a `FAILURES SUMMARY` block to `std::cerr`. Both stay in the log.
- **What's lost.** Catch's console reporter writes to stdout. That covers the per-test `[n/N] (x%): <name>` progress lines (one per test when stdout isn't a TTY), the final totals, and the assertion details for the compiled C++ test cases (`TEST_CASE`/`REQUIRE` in `test/api`, `test/appender`, ...). If one of those fails, the build still fails, but the log won't name the test. This trade-off already applied on x86_64, and to debug, rerun with stdout attached.

### drvPath impact

On x86_64-linux the generated `installCheckPhase` string is unchanged, so the drvPath is too (`/nix/store/f3amysqd6h8sw32svmzhsn7n4p2dchq2-duckdb-1.5.5.drv` before and after), and nothing rebuilds there. Its outputs are already in cache.nixos.org. aarch64-linux and aarch64-darwin rebuild.

### Testing

- `nix-build ci -A fmt.check` passes.
- `ci.nixpkgs-vet` (base: master at adff9cd5b5af70a101cfb68cba1a8a53c3c853fc) passes.
- aarch64-linux: `nix build -f . duckdb` (`/nix/store/5s5ps6vdvnqgr6k4c7p6a2k0fk9f0ck3-duckdb-1.5.5.drv`) succeeds, including the install check (unit tests and `versionCheckHook`). Build log: 296,368 bytes. The unpatched master drv also passed locally, with `All tests passed (48 skipped tests, 1046125 assertions in 4517 test cases)`.
- x86_64-linux: the drvPath is unchanged, so I didn't rebuild it. Its outputs are already in cache.nixos.org.
- Darwin: not tested; I don't have access to a Darwin builder.

This PR was prepared with Claude Code (Claude Opus 5.5). The commit carries the matching `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583325
base-commit: 9cd1a795e7d0dc351448845819a5b65f4047c87f
