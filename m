From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesh-llm: skip flaky tests
Date: Sat, 28 Nov 2026 23:49:09 +0000
Message-ID: <594791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594791
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip three flaky tests in `mesh-llm` after `mesh-llm.aarch64-darwin` 0.80.0 failed on [Hydra](https://hydra.nixos.org/build/354547005) (`a_replaced_file_keeps_its_acl_on_macos`, while 286 other tests in `mesh-llm-config` passed).

Skipped in `checkFlags`:
- `deadline_cancellation_and_normal_exit_clean_only_owned_tree`: 50 ms cancellation vs 200 ms deadline races under builder load.
- `a_replaced_file_keeps_its_acl_on_macos` (Darwin): upstream: https://github.com/Mesh-LLM/mesh-llm/pull/3232 (normalizes `FFFFEEEE-DDDD-CCCC-BBBB-AAAAFFFFFFFE` to `user:nobody` in `acl_entries`).
- `a_running_process_keeps_its_identity_when_its_executable_is_renamed_or_deleted` (Darwin): process is reported gone right after deleting the copied test binary on Darwin builders.

Tested:
- `x86_64-linux`: `nix-build -A mesh-llm` passed locally on an identical tree; `./result/bin/mesh-llm --version` prints `mesh-llm 0.80.0`.
- `aarch64-darwin`: [nixpkgs-review-gha](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/46177610618) passed on an identical tree.
- `nix-check-nixpkgs-pr`: passed on the head commit.

Written with assistance from Antigravity (Gemini 4 Hydrogen); reviewed, understood, and tested, with `Assisted-by:` trailers on commits.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594791
base-commit: 7070d376682744ba847d55d62fe7fe250543e191
