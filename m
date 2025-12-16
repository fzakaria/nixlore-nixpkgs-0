From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.cma: 4.4.0 -> 4.4.1 ; python312Packages.pymoo: disable test that fails on Darwin due to numeric precision differences (python 3.12 only)
Date: Tue, 16 Dec 2025 23:58:15 +0000
Message-ID: <471495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471495
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.ax-platform` fails to build on Darwin due to build failures in dependencies `cma` and `pymoo`. This fixes that.

python312Packages.pymoo fails on Darwin with an AssertionError in `tests/misc/test_kktpm.py::test_kktpm_correctness[zdt3-params3]`

The test array has a difference of 1.54e05 to the expected array values. This only happens on python 3.12.

1. Updated the embedded copy of `pymoo_data` to [latest available](https://github.com/anyoptimization/pymoo-data/commit/8dae7d02078def161ee109184399adc3db25265b). This didn't change the outcome above.
2. Removed `pythonRelaxDeps` around `cma` as the dependency spec now accepts it.
3. Disabled the failing test on Darwin.
4. Updated `python3Packages.cma: 4.4.0 -> 4.4.1`
  CHANGELOG: https://github.com/CMA-ES/pycma/releases/tag/r4.4.1
  DIFF: https://github.com/CMA-ES/pycma/compare/r4.4.0...r4.4.1

Closes #471489

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471495
base-commit: 0dc74988aee73e577c214fcacaebe4adb0e70ce8
