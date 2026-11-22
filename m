From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] spotifast: 0.17.1 -> 0.17.2
Date: Sun, 22 Nov 2026 23:49:57 +0000
Message-ID: <591910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591910
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `spotifast` from 0.17.1 to 0.17.2 ([changelog](https://github.com/crmne/spotifast/releases/tag/v0.17.2)).

This supersedes #591700. It carries the same r-ryantm update commit unchanged, plus one commit that fixes the `aarch64-darwin` build failure reported by `nixpkgs-review-gha` on that PR. I'm a maintainer of the package but cannot push to the bot's branch, hence the separate PR.

The failure is in the check phase: the test `soloist::owned::tests::a_child_dies_with_its_killed_parent`, which is new in 0.17.2 (absent in 0.17.1), panics with "the child outlived its killed parent" in the Darwin sandbox. It is skipped on Darwin only, like the existing orphan-soloist test is skipped everywhere. 1800 other tests pass on Darwin. `nixpkgs-review` via `nixpkgs-review-gha` now builds the package on x86_64-linux, aarch64-linux and aarch64-darwin (sandbox = true); see the report below.

This PR was prepared with the assistance of Claude Code (Claude Sonnet 5.5). All changes were reviewed and are understood by me before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591910
base-commit: c9fe170dd9c4838afd930162c88663e67616755e
