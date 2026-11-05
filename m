From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.{unsloth,unsloth-zoo}: 2026.8.* -> 2026.11.2
Date: Thu, 05 Nov 2026 14:38:48 +0000
Message-ID: <583639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages were broken: the `unsloth-zoo` patch no longer applied, and the `unsloth` 2026.8.19 sdist was removed from PyPI (404).

- `unsloth`: [Changelog](https://github.com/unslothai/unsloth/releases) (new tag: `v0.1.915-beta`)
- `unsloth-zoo`: no tags upstream, [repo](https://github.com/unslothai/unsloth-zoo)

### unsloth-zoo: 2026.8.13 -> 2026.11.2
- Replace the no-longer-applying patch with a `substituteInPlace`
- Add new dependencies (`certifi`, `einops`, `requests`, `wheel`)
- Enable `pythonImportsCheck`: importing now falls back to the CPU backend without a GPU
- License: add `agpl3Only` (several AGPL-3.0-only sections) and `mit` (vendored flash-linear-attention)

### unsloth: 2026.8.19 -> 2026.11.2
- Fetch from GitHub: upstream only publishes wheels now. The tags follow the Studio version, so `postPatch` checks that `unsloth/_version.py` matches. The installed `unsloth/` tree is identical to the PyPI wheel.
- `passthru.tests` uses the tests from `src` instead of a second fetch
- **License change**: 119 of the 204 Python files of the core `unsloth/` package are now `AGPL-3.0-only`, and `unsloth/__init__.py` imports some of them. They can no longer be stripped, so the license becomes `[ asl20 agpl3Only ]`.
- The CLI and Studio (and their dependencies) are still dropped
- Enable `pythonImportsCheck`

GPU tests (`passthru.tests.cuda`, `gpuCheck`) evaluate but were not run (no GPU available).

This PR was prepared with the help of Claude Code (Claude Opus 5.5) and reviewed by me.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583639
base-commit: 86831c18e73948e0192b39fa37d9bea565a88019
