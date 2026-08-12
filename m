From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Wed, 12 Aug 2026 14:13:33 +0000
Message-ID: <551898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fixes two independent, pre-existing bugs that block building or-tools under Python 3.14
(nixpkgs' current default), found and diagnosed while bumping `openroad`/`librelane` (which
depend on `or-tools`) to their latest releases.

**1. Vendored pybind11 2.13.6 test failure** (`test_return_set_of_unhashable`): Python 3.14
reworded `TypeError`'s unhashable-type message so it no longer *starts with* `"unhashable
type:"` (now embedded mid-message: `"cannot use '...' as a set element (unhashable type:
'...')"`). pybind11's actual behavior is correct and unchanged — only the test assertion was
too strict. Backported the relevant bits of upstream [pybind/pybind11#5646](https://github.com/pybind/pybind11/pull/5646)
to the vendored 2.13.6 copy: the test-assertion loosening, plus the `_Py_fopen_obj` ->
`Py_fopen` rename (3.14 removed the old symbol, would have been a separate latent break).
That PR's other changes (CI/test-infra, a lazy `__annotations__` code path added to pybind11
after 2.13.6) don't apply here and were left out.

**2. `examples/contrib/check_dependencies.py`**: does `from pkg_resources import
parse_version`, which current nixpkgs `setuptools` (83.0.0) no longer provides (upstream
setuptools has deprecated/dropped `pkg_resources`). Checked usage: `parse_version` is never
actually called anywhere in this script — it's dead code — so the import is simply dropped
rather than reached for a `packaging.version.parse` replacement.

With both fixed, dropped the `broken = python3.pythonAtLeast "3.14"` meta marker.

## Verification

- pybind11's own test suite: **1559 assertions in 17 test cases, all passed**.
- or-tools' full ctest suite: **611/611 passed**, including `python_contrib_check_dependencies`.
- `nix build .#or-tools` succeeds with no `NIXPKGS_ALLOW_BROKEN`/`--impure` workarounds needed.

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

**AI disclosure**: this PR description and the git/gh mechanics (branch, commit, push, PR
creation) were drafted/executed with the assistance of Claude Code (Claude Sonnet 5); see the
`Assisted-by:` trailer on each commit. Root-causing (tracing the actual pybind11 upstream fix,
confirming `parse_version` is unused dead code) and the fix content itself were done with that
assistance and verified via the local builds described above.

[NixOS tests]: https://nixos.org/manual/nixos/unstable#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551898
base-commit: db5580b10d91fb53b6d167e6160ede9fda315a73
