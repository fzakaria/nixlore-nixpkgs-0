From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlit-tui: add missing pytz dependency, fix UI test exclusion
Date: Thu, 13 Aug 2026 11:42:48 +0000
Message-ID: <552261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552261
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes two checkPhase failures (observed on aarch64-darwin):

- test_timezone_aware_datetime: duckdb imports pytz lazily when converting timezone-aware datetimes, and pytz was not declared. Added to dependencies rather than nativeCheckInputs because the same lazy import fires at runtime on any tz-aware duckdb result.
- tests/ui/.../test_yank_to_line_end_y_dollar: the "tests/ui/" entry in disabledTests never matches — disabledTests feeds pytest -k, a name expression, and a path is not a test name — so the UI suite ran anyway ("UI tests fail in the sandbox" per the existing comment) and a 0.15 s timer-based test races widget teardown. Moved to disabledTestPaths, which deselects the path as intended.

With both: 1488 passed, 693 skipped, 0 failed (was 2 failed), and the UI suite is excluded at collection (checkPhase 69 s vs 178 s).

Diagnosis, patch, and this summary were prepared with assistance from Claude Code (Claude Fable 5); I reproduced the failure, reviewed the change, and built and tested it locally on aarch64-darwin.


## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552261
base-commit: 8b6cdb6b288aae3225aba86ea59ae122ce0ecb6c
