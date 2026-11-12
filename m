From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3Packages.clr-loader: fix build; python3Packages.pythonnet: 3.0.5 -> 3.2.1
Date: Thu, 12 Nov 2026 21:38:54 +0000
Message-ID: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> **Draft, for my own testing only: I'm checking whether this passes CI. Not ready for review — please don't spend review time on it yet.** I'll mark it ready (or close it) once CI has run.

`python3Packages.clr-loader` has failed to build on master since the 0.2.10 -> 0.3.1 bump in f3e70dd9854b ([Hydra](https://hydra.nixos.org/build/352463999)), and `python3Packages.pythonnet` fails with it ([Hydra](https://hydra.nixos.org/build/352483550)). Both also show up as failures in the dotnet nixpkgs-review runs (e.g. #586420).

**clr-loader: fix build**
- Drop two `postPatch` substitutions that no longer match: 0.3.1 already targets `net10.0` and moved the test fixtures to `tests/conftest.py`.
- Regenerate `deps.json`: `netfx_loader` now targets `net461`.
- Set `passthru.skipBulkUpdate`: the 0.3.1 bump came from `update-python-libraries`, which only changes version and hash and so left `deps.json` and `postPatch` stale.

**pythonnet: 3.0.5 -> 3.2.1** ([changelog](https://github.com/pythonnet/pythonnet/releases/tag/v3.2.1))
- 3.0.5 requires `clr-loader<0.3.0`; 3.2.1 requires `clr_loader>=0.3.1,<0.4.0`.
- Add `pyproject-parser` and `packaging` to `build-system` (needed by the new `setup.py`).
- Drop the `pyproject.toml` version substitution: upstream reads `version.txt`.
- Drop the `RunAnalyzers` workaround (NonCopyableAnalyzer is no longer referenced upstream) and the `Python.Test.csproj` substitution (upstream targets `net10.0`).
- Use `dependencies` instead of `propagatedBuildInputs`.
- Regenerate `deps.json`.
- Set `passthru.skipBulkUpdate` for the same reason as clr-loader.

**Follow-up fixes (separate commits)**
- clr-loader: use `build-system` / `dependencies`; drop `wheel` (not in upstream's build-system).
- clr-loader: drop the `test_coreclr_properties` substitution; it added a fixture parameter the 0.3.1 test never uses, and the tests pass without it.
- pythonnet: drop `pycparser` from `dependencies`; upstream doesn't declare it (only a developer script imports it).
- clr-loader, pythonnet: enable on Python 3.14. pythonnet's cap mirrored 3.0.5's `requires-python <3.14`; 3.2.1 declares `>=3.11,<3.16`, and clr-loader has no upper bound. Since `python3` is Python 3.14, this is what makes `python3Packages.clr-loader` / `python3Packages.pythonnet` themselves usable.

Nothing else in nixpkgs depends on pythonnet.

Test results (x86_64-linux, `checkPhase`), same on Python 3.13 and 3.14: clr-loader 4 passed / 3 skipped; pythonnet 497 passed / 12 skipped.

AI disclosure: I used Claude Code (Claude Opus 5.5) to investigate the failures, make the changes and draft this description. The commits carry `Assisted-by:` trailers.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587386
base-commit: 089ef5468ab159d2b903f2e6d2733d0d576a5489
