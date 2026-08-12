From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Wed, 12 Aug 2026 11:17:21 +0000
Message-ID: <551828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update openroad from 26Q2 to 26Q3, add `passthru.updateScript`, and add myself as maintainer.

Changelog: https://github.com/The-OpenROAD-Project/OpenROAD/releases/tag/26Q3

## Pre-existing, unrelated blocker

`openroad`'s `or-tools` buildInput is currently `meta.broken = true` on the default toolchain
(`python3.pythonAtLeast "3.14"`), so a full default `nix build .#openroad` cannot complete
right now, independent of this version bump — confirmed this is not something introduced here:

- With `NIXPKGS_ALLOW_BROKEN=1 --impure` forcing evaluation past the `broken` flag, or-tools'
  own vendored `pybind11-2.13.6` fails its own test suite under Python 3.14
  (`test_return_set_of_unhashable`, a real pybind11 2.13.6 / Python 3.14 exception-chaining
  incompatibility — pybind11 needs to be >=3.0.0 for 3.14 support, but or-tools still pins 2.13.6).
- Re-testing with `or-tools.override { python3 = python313; }` (sidestepping the above) hits a
  second, independent issue: `examples/contrib/check_dependencies.py` does
  `from pkg_resources import parse_version`, which fails under current nixpkgs `setuptools`
  (83.0.0) since upstream setuptools has deprecated/dropped `pkg_resources` — this needs a source
  patch to use `packaging.version.parse` instead, not a nixpkgs dependency-list fix, so I left it
  alone rather than force an incomplete fix.

Both issues are pre-existing on `master`, unrelated to the openroad version itself, and equally
present on 26Q2.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure**: this PR description and the git/gh mechanics (branch, commit, push, PR creation)
were drafted/executed with the assistance of Claude Code (Claude Sonnet 5); see the `Assisted-by:`
trailer on each commit. The version bump was produced via `nix-update` (with a manual hash
recomputation after an interrupted first run left a stale hash), and the pre-existing or-tools
blocker above was independently diagnosed and verified via local builds.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551828
base-commit: 4b1067567dd27129a9cb5ea881650b16010a4108
