From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jactionlint: 2.4.0 -> 2.6.0
Date: Tue, 10 Nov 2026 07:47:10 +0000
Message-ID: <585974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585974
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.5.0 Changelog: https://github.com/jdx/jactionlint/blob/v2.5.0/CHANGELOG.md
2.6.0 Changelog: https://github.com/jdx/jactionlint/blob/v2.6.0/CHANGELOG.md

`jactionlint` 2.4.0 -> 2.6.0.

Replaces #585917, which was closed automatically after a history problem.

ZHF: #584347

## Current failure

2.4.0 no longer builds: its check phase fails since 2026-11-02.

- `TestLinterLintError` lints `testdata/err/*.yaml` and compares the result to golden `.out` files.
- The runner-label rule depends on the current date, and GitHub retired `macos-14` on 2026-11-02.
- The 2.4.0 goldens still list `macos-14`, so `macos_gnu_flags` and `runner_label_concatenation` fail on any later build.
- 2.5.0 regenerates the goldens for the post-retirement label set, so the tests pass again.

## Skipped tests

- `TestLinterLintError/err/runner_label_concatenation` and `.../runner_labels_latest_conflict` list `ubuntu-22.04`, which GitHub retires on 2027-04-17. The linter reads the current date, so they would break the build again then. Skipped as agreed with @airRnot1106 in #585917.
- `TestOwnWorkflowsPlanAndDryRun` is new in 2.5.0 and downloads `jdx/workflows` from `codeload.github.com`, so it is skipped with the other network tests.

Upstream's `_asof_YYYY_MM_DD` fixture naming lints a fixture as of a fixed day. These two fixtures do not use it, so the skips can be dropped once upstream pins them.

AI disclosure: the issue was troubleshooted with LLM assistance (Pi-Bolt). The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585974
base-commit: 7f19607d4bb849da1dcc4282c626a983144db476
