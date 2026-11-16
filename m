From: "galabovaa" <galabovaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] highs: 1.14.0 -> 1.16.0
Date: Mon, 16 Nov 2026 00:18:03 +0000
Message-ID: <588814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Update HiGHS to 1.16.0. Changelog: https://github.com/ERGO-Code/HiGHS/releases/tag/v1.16.0

HiGHS 1.16 makes Highs_getSolution and Highs_getBasis return kError when there is no solution or basis. Because of that, haskellPackages.highs-lp threw Highs function failed on an infeasible model instead of returning Nothing, and its test suite failed.

Instead of disabling the tests, this patches highs-lp (no maintainer, upstream last released in 2023):

- solve returns Nothing for infeasible models. Whether HiGHS 1.16 keeps an infeasible point depends on the solver path, which otherwise made the LP:204 property test fail in about 1 of 4 runs.
- It also returns Nothing when the solution or basis query fails.

The full highs-lp test suite runs and passes. In one build, 40 repeated runs of the suite all passed.

Failures that also happen on master:

openroad, librelane: 2 test failures caused by a local locale issue. Hydra builds them fine.
aerosandbox, neuralfoil: the wheel URL returns 404.

Merge instead of NixOS/nixpkgs#536356

- [x ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ x] Follows the [automation/AI policy].
- Built on platform:
  - [ x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ x] [Package tests] at `passthru.tests`.
  - [ x] [NixOS tests] in [nixos/tests].
  - [ x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588814
base-commit: 31e3445fb0445df2313db0faf9cd2c62b1c0501c
