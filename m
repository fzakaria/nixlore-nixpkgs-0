From: "warrenfalk" <warrenfalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flet, python3Packages.flet-desktop: fix setuptools packaging
Date: Thu, 12 Feb 2026 15:06:51 +0000
Message-ID: <489813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489813
X-GitHub-Login: warrenfalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flet` and `flet-desktop` upstream switched to `setuptools.build_meta`, but nixpkgs was still using `poetry-core`, which caused:

- `pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'`

This PR aligns nixpkgs packaging with upstream metadata and fixes related regressions.

### What changed

- `python3Packages.flet`
  - switch `build-system` from `poetry-core` to `setuptools`
  - add missing runtime dependency `msgpack`
  - add `pytest-asyncio` to check inputs
  - limit checks to `tests/` via `pytestFlagsArray = [ "tests" ]` to avoid unrelated integration test dependencies
  - stop overwriting `src/flet/version.py`; instead patch only the `flet_version` placeholder with `${version}`
- `python3Packages.flet-desktop`
  - switch `build-system` from `poetry-core` to `setuptools`
  - patch `src/flet_desktop/version.py` to pin `${version}` in packaged builds

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489813
base-commit: d4a8621d96fc1ce51b0415ac790d5ea174f20087
