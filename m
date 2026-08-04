From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.pytenable: fix build with pytest 9, python3Packages.python-box: 7.3.2 -> 7.4.1, python3Packages.pydantic-extra-types: 2.11.0 -> 2.11.1
Date: Tue, 04 Aug 2026 10:57:49 +0000
Message-ID: <549099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549099
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.pytenable` fails to build against `python3.14` / `pytest` 9.1.1, which also breaks its
dependent `audiness`. This fixes the build and refreshes two of its dependencies.

### pytenable: pytest 9 build failure

`pytest` 9.1.1 removed the `PytestRemovedIn9Warning` class, so the `-Wignore::pytest.PytestRemovedIn9Warning`
flag aborted the run during warning-filter parsing, before collection:
```
AttributeError: module 'pytest' has no attribute 'PytestRemovedIn9Warning'. Did you mean: 'PytestRemovedIn10Warning'?
```
hard collection error:
```
ERROR tests/sc - Failed: Marks cannot be applied to fixtures.
```
Upstream `pyproject.toml` already sets the
equivalent `ignore::DeprecationWarning:tenable.*` filter globally, so removing the three decorators via
`postPatch` preserves behaviour rather than masking a failure.

Upstream still pins `pytest>=8,<9` and has no issue tracking this.

### Remove Deprecated Disabled Tests

- disabledTestPaths` covers excludes

Net effect: 1336 passed / 10 deselected before, 1343 passed / 3 deselected after.

### Dependency updates

- `python-box`: 7.3.2 -> 7.4.1 ([changelog](https://github.com/cdgriffith/Box/blob/7.4.1/CHANGES.rst)).
  7.4.1 adds `to_toon`/`from_toon` backed by the optional `toon_format` encoder, which upstream installs from
  git and which is not packaged in nixpkgs; the five toon round-trip tests are disabled accordingly.
- `pydantic-extra-types`: 2.11.0 -> 2.11.1
  ([changelog](https://github.com/pydantic/pydantic-extra-types/blob/v2.11.1/HISTORY.md)).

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
      Reverse dependencies were instead built directly with `nix-build`:
      `python-box` -> `restfly`, `pyrosimple`, `comet-ml`, `pytenable` (all pass);
      `pydantic-extra-types` -> `fastapi`, `litestar`, `uiprotect`, `mistral-common`, `npe2`, `pytenable`
      (all pass). `kfactory` fails on `ruamel-yaml-string-0.1.1` lacking `python3.14` support, which
      reproduces on unmodified `nixpkgs-unstable` and is unrelated to these commits.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
      `result/bin/audiness --help` renders the full command tree.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549099
base-commit: 07f13d8618ebf5be49364e1e5799a6cf230b820b
