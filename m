From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] diffutils: fix musl cross and static tests
Date: Fri, 02 Oct 2026 16:27:18 +0000
Message-ID: <569499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569499
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the diffutils test failures for musl cross and static builds without
disabling any tests.

Cross configure cannot run the getopt probe. The existing
`gl_cv_func_getopt_gnu=yes` cache value incorrectly assumes GNU-compatible
getopt behavior on musl, so use gnulib's replacement there instead.

For static musl builds, the compiler wrapper hides its static linker flag from
configure. This causes gnulib to incorrectly enable weak pthread references.
Set `gl_cv_have_weak=no` for that configuration.

Related work: #515159, #528850, #451147, and #241281. Unlike the test-skipping
or post-configure approaches, this change supplies the configure results that
gnulib would have detected and keeps the complete test suite enabled. It also
covers the static weak-symbol failures not addressed by the getopt-only fix.

Validation:

- x86_64 musl-static: 344 tests, 276 passed, 68 skipped, 0 failed
- x86_64 dynamic musl cross: 344 tests, 276 passed, 68 skipped, 0 failed
- aarch64 musl-static cross build succeeded; tests were skipped because the
  build platform cannot execute aarch64 binaries
- verified the x86_64 static binaries and ran version and functional smoke tests
- native `pkgs.diffutils` derivation is unchanged
- `nixpkgs-review rev HEAD` completed successfully; it reported no native
  rebuilds because the changed expressions are limited to musl cross/static
  configurations

AI disclosure: TraeCode (GPT-5) assisted with research, debugging,
implementation, testing, and drafting. I manually reviewed and understand the
resulting contribution and take responsibility for it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569499
base-commit: 9a804904abcf08c191b9cc2d6103a1b58162ec4b
