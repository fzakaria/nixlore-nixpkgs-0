From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [26.05] python3Packages.wandb: 0.27.0 -> 0.29.0
Date: Wed, 16 Sep 2026 21:41:47 +0000
Message-ID: <564033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564033
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport `python3Packages.wandb` from 0.27.0 to the first fixed upstream release, 0.29.0, to address CVE-2026-91771 on the 26.05 channels. The vulnerability allows a malicious or compromised W&B backend to supply traversal or absolute paths to file downloads and write outside the requested destination.

This carries the six already-merged wandb updates in order, preserving each original commit with `cherry-pick -x`:

- https://github.com/NixOS/nixpkgs/pull/527863 (`0.27.0 -> 0.27.1`)
- https://github.com/NixOS/nixpkgs/pull/528938 (`0.27.1 -> 0.27.2`)
- https://github.com/NixOS/nixpkgs/pull/534536 (`0.27.2 -> 0.28.0`)
- https://github.com/NixOS/nixpkgs/pull/542692 (`0.28.0 -> 0.28.1`)
- https://github.com/NixOS/nixpkgs/pull/551779 (`0.28.1 -> 0.28.2`)
- https://github.com/NixOS/nixpkgs/pull/557826 (`0.28.2 -> 0.29.0`, wandb commit only)

## Stable-specific adaptations

- Keep `release-26.05`'s `opentelemetry-api` 1.34.0 and relax only wandb's declared `>=1.43.0` lower bound. Wandb 0.29.0 only imports `SeverityNumber`, which exists in 1.34.0, and its complete Python 3.13 and 3.14 test suites pass with that version. This avoids a broad OpenTelemetry update and its rebuild risk.
- Exclude tests for the optional `sandbox` extra. Those tests require `cwsandbox >=1.0`, while `release-26.05` carries 0.23.0. The cwsandbox update from the original 0.29.0 PR is intentionally not included because the extra is not part of wandb's normal runtime dependency set.
- Do not include the unrelated spaCy test adjustment from the original 0.29.0 PR.

## Compatibility

This is a pre-1.0 minor-version update and includes more than the security fix. Upstream's 0.28 and 0.29 releases drop support for older W&B Server versions, remove deprecated APIs and legacy artifact fallbacks, adjust artifact-path and media behavior, and require macOS 13 or later. Reviewers should weigh those stable-channel compatibility changes against shipping a supported upstream release containing the security fix.

Changelogs:

- https://github.com/wandb/wandb/blob/v0.28.0/CHANGELOG.md
- https://github.com/wandb/wandb/blob/v0.28.1/CHANGELOG.md
- https://github.com/wandb/wandb/blob/v0.28.2/CHANGELOG.md
- https://github.com/wandb/wandb/blob/v0.29.0/CHANGELOG.md

## Validation

- Built `python313Packages.wandb` on x86_64-linux: 3240 passed, 209 skipped, 5 xfailed, 4 xpassed.
- Built `python314Packages.wandb` on x86_64-linux: 3237 passed, 209 skipped, 5 xfailed, 4 xpassed.
- Both package builds ran native Rust and Go component tests and their version checks.
- Confirmed `wandb --version` reports 0.29.0.
- Directly confirmed `validate_fspath` rejects parent traversal, nested traversal, POSIX absolute paths, and Windows absolute paths while accepting a nested relative path.
- `nixpkgs-review` identified 57 affected x86_64-linux packages: 54 built, one pre-marked broken package was skipped, and `python313Packages.skrl` aborted in JAX compilation on the remote builder. Rebuilding the identical `skrl` derivation locally passed all 182 selected tests, indicating a builder/resource-sensitive failure rather than a wandb API regression.
- Evaluated `pkgsRocm.python3Packages.wandb` successfully. Its build was not run because the dry-run required a 5.3 GiB ROCm download and 13.1 GiB unpacked closure.
- Darwin was not tested locally.

Fixes https://github.com/NixOS/nixpkgs/issues/563863

Upstream security fix: https://github.com/wandb/wandb/commit/e52558f3a6a94ea816af74969a13a35e5904cad6

## Automation disclosure

This backport, its stable-specific adaptation, validation, and PR summary were prepared with assistance from OpenAI Codex (`gpt-5.6-sol`). The six version-update commits themselves are unchanged cherry-picks of the previously merged commits apart from the standard `-x` provenance trailers. Responsible-person manual review of the exact diff remains required before this draft is marked ready.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs. Manual review remains pending while this is a draft.
- [x] Follows [the automation/AI policy]. Responsible-person manual review remains pending while this is a draft.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[the automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564033
base-commit: 087cd22e10f173d1a43fec9d19364de37b0c5f91
