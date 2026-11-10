From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jactionlint: 2.4.0 -> 2.5.0
Date: Tue, 10 Nov 2026 05:14:44 +0000
Message-ID: <585917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585917
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/jactionlint/blob/v2.5.0/CHANGELOG.md

`jactionlint` 2.4.0 -> 2.5.0.

ZHF: #584347

## Current Failure

2.4.0 no longer builds: its check phase fails since 2026-11-02.

- `TestLinterLintError` lints `testdata/err/*.yaml` and compares the result to golden `.out` files.
- The runner-label rule depends on the current date, and GitHub retired `macos-14` on 2026-11-02.
- The 2.4.0 goldens still list `macos-14`, so `macos_gnu_flags` and `runner_label_concatenation` fail on any later build.
- 2.5.0 regenerates the goldens for the post-retirement label set, so the tests pass again.

`TestOwnWorkflowsPlanAndDryRun` is new in 2.5.0 and downloads `jdx/workflows` from `codeload.github.com`, so it is skipped with the other network tests.

## Open question

@airRnot1106: the golden tests still depend on the clock, so future failures are likely with no change here. What's your preference in handling these tests - the next breakage likely isn't till 2027-04-17.

- **Upstream already has a clock fixture.** A fixture named `..._asof_YYYY_MM_DD` is linted as of that day. The fixtures that broke in 2.4.0 were not using it, and neither is 2.5.0's `runner_label_concatenation`.
- **Current state:** passes today, because the goldens were regenerated after the retirement in the upstream release pin.
- **Future breakage:** that fixture still lists `ubuntu-22.04`, which per the 2.4.0 retirement table retires on 2027-04-17, so the build will probably fail again then.

Would you rather:

1. skip the date-sensitive fixtures here (for example `TestLinterLintError/err/runner_label_concatenation`), or
2. keep this as is and wait for upstream to pin them with `_asof_` or add the skip then?

I can report it upstream either way.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585917
base-commit: 8dfa64a4c67cb6c6c3782cba310fff3decebf089
