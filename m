From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lcov: 2.4 -> 2.6
Date: Mon, 09 Nov 2026 06:02:33 +0000
Message-ID: <585275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585275
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linux-test-project/lcov/releases/tag/v2.6 (also covers v2.5): new tools `html2lcov` (recovers coverage data from a genhtml report), `jacoco2lcov`, `py2lcov` and `xml2lcov`; per-testcase branch and MC/DC accounting, runtime and memory optimizations, an optional XS extension for speed, a new `--test-name` option for perl2lcov, and many bug fixes. Build changes: upstream now builds the man pages and HTML docs with Sphinx during `make install`, so python3 with sphinx and sphinx-rtd-theme is added to nativeBuildInputs; PERL5LIB is set in preBuild because the build of the new XS extension loads lcovutil.pm; the new perl tools html2lcov and jacoco2lcov are added to the wrapped programs; `meta.mainProgram = "lcov"` is set (it removes the versionCheckHook warning).

Second commit: adds me as maintainer (the package had none).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. nix-build -A lcov on x86_64-linux (about 30 s); versionCheckHook ran `lcov --version` -> `LCOV version 2.6-1`; compiled a small C program with --coverage and ran `lcov --capture` and `genhtml` on it (line, function and branch coverage and the HTML report are produced); `html2lcov`, `jacoco2lcov`, `py2lcov` and `xml2lcov` print their usage; the XS library LcovUtil.so and the man pages are installed.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Result on x86_64-linux: partial: bpfilter, makeGCOVReport and lcov built; openroad and librelane (which depend on lcov) were not built: the first run ran out of disk, and the second compiled openroad for over an hour on the 4 CPUs and was stopped. Nothing indicates a problem with them.
  - [x] Version check in `installCheckPhase` (`versionCheckHook`).
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

This change was prepared with help from an AI assistant (Claude Code); I reviewed and tested it.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585275
base-commit: fc6351d1c2684ae190bd01236b88f935f8ca43d0
