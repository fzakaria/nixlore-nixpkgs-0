From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlite: fix tests on musl
Date: Tue, 06 Oct 2026 14:30:36 +0000
Message-ID: <570907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570907
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #554480 made sqlite test failures fatal again, `pkgsMusl.sqlite` fails in `checkPhase` on staging. There are two causes:

- **Sanitizer fuzzcheck builds can't link.** `testrunner.tcl mdevtest` builds `fuzzcheck-asan` and `fuzzcheck-ubsan` for the `All-Debug` config. Neither GCC's libsanitizer nor compiler-rt's sanitizers are built for musl, so linking fails with `cannot find -lasan` / `-lubsan`. On musl, these jobs are now excluded with testrunner's negative pattern `~fuzzcheck-%san`.

- **`capi3c.test` segfaults.** The tests `capi3c-3.6.1-misuse` and `capi3c-6.99-misuse` deliberately use a database handle after `sqlite3_close`. Upstream disabled the identical cases in `capi3.test` (sqlite/sqlite@00208479fd4c and sqlite/sqlite@1392ff5533b4) because they "occasionally cause segfaults during ordinary builds", but the copy in `capi3c.test` is still live. musl's allocator returns freed memory to the OS eagerly, so the test segfaults reliably there. This PR disables those cases the same way upstream did (`if {0 && …}`), on all platforms, since the test is undefined behavior everywhere.

The `checkFlags` change applies only to musl. The `capi3c.test` change rebuilds sqlite everywhere, hence staging. 

I ran into this when building a new `git`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570907
base-commit: 4d956f62f6c9fb82f4cfaa197f90a2637cd56196
