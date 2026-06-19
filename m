From: "kexi" <kexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vibe: init at 2.0.0
Date: Fri, 19 Jun 2026 03:29:29 +0000
Message-ID: <533170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533170
X-GitHub-Login: kexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [vibe](https://github.com/kexi/vibe), a fast Git worktree helper CLI
(start / scratch / jump / rename / clean / trust / verify / config / upgrade),
with Copy-on-Write worktree cloning on APFS, Btrfs and XFS.

Built from source with `rustPlatform.buildRustPackage` against the upstream
`v2.0.0` release tag. The Cargo workspace lives in the `rust/` subdirectory
(`cargoRoot` / `buildAndTestSubdir`); only the shipped `vibe` binary crate is
built. The packaging origin is surfaced to the binary via the
`VIBE_BUILD_DISTRIBUTION` / `VIBE_BUILD_ENV` env vars its `build.rs` reads.

- Homepage / changelog: https://github.com/kexi/vibe/releases/tag/v2.0.0
- License: Apache-2.0
- I am the upstream author and am adding myself as maintainer (`kexi`).

## Things done

- Built on platform (aarch64-darwin locally; both Linux arches built on GCP VMs; x86_64-darwin builds/evaluates green in PR CI):
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

> **Automation/AI disclosure:** the `package.nix` and these commits were drafted
> with the assistance of Claude Code (Claude Opus 4.8); each commit carries an
> `Assisted-by:` trailer. This pull request summary was likewise drafted with that
> tool. I (the upstream author) am the responsible person in the loop and have
> reviewed everything before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/533170
base-commit: 47e430774bd383ef1057cb9f8a4c9a58f8dfaf8a
