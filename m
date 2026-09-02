From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lix: 2.95.2 -> 2.95.3
Date: Wed, 02 Sep 2026 15:47:29 +0000
Message-ID: <559191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559191
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Lix to [2.95.3](https://docs.lix.systems/manual/lix/stable/release-notes/rl-2.95.html), which fixes the upgrade command losing access to the daemon. `lix`, `lixPackageSets.stable`, and `lixPackageSets.latest` continue to select the 2.95 series.

Adds a 2.95-series `updateScript` that refreshes the source and Cargo hashes, addressing the [failed automated update](https://nixpkgs-update-logs.nix-community.org/lix/2026-08-28.log). Version, source, and Cargo definitions for 2.94, 2.95, and the development snapshot are in separate files so the 2.95 updater cannot replace a shared hash in another version. Scope construction, patches, and aliases remain in `default.nix`. Adds `tyceherrman` maintainer.

Validation of the version-file refactor (PR head `6cf20e6351ed`, compared with `e37fc35b7fa6`):

- Evaluated Lix and `nix-eval-jobs` in the 2.94, 2.95, and development-snapshot sets on aarch64-darwin, aarch64-linux, and x86_64-linux. All 18 derivation paths and their output paths are unchanged, as are source/Cargo values, aliases, maintainers, and updater commands. Only expected source-location metadata changed.
- Ran the exposed `nix-update` 1.16.0 command in a disposable clone from 2.95.2 with the same deliberately stale Cargo hash in both the 2.95 and snapshot files, targeting 2.95.3. Only `2.95.nix` changed, producing the expected source/Cargo hashes; the snapshot retained its fixture hash. A second run made no changes. Nine release-filter cases passed.
- Verified each of the three rewritten commits independently evaluates with the same 18 derivation paths and the expected updater/maintainer metadata at that stage. Formatting, whitespace, and history review passed.

The package build results below predate this refactor. Package builds were not repeated because their derivation paths are unchanged.

Validation on aarch64-darwin:

- Built `lixPackageSets.lix_2_95.lix` and `lixPackageSets.lix_2_95.nix-eval-jobs` with the existing check settings. Lix: 6/6 build-time test groups passed; install checks: 72 passed, 8 skipped, 0 failed, including 1,101 passing `functional2` subtests.
- Verified `nix --version` reports 2.95.3 and basic evaluation returns 42. `nix-eval-jobs` successfully evaluated `hello` and links to the built Lix 2.95.3 library; it does not implement `--version`.
- Confirmed the 2.94 and development-snapshot derivation paths for both packages match the pre-PR base, and neither release set has an updater.
- Built the source and Cargo vendor derivations; the Cargo hash remains unchanged.
- Ran the exposed updater in a disposable checkout from 2.95.2 with a deliberately stale Cargo hash. It produced the expected 2.95.3 recipe, changed no other tracked files, and made no changes on a second run.
- Checked the release filter against other series and prereleases, alias/maintainer metadata, patch applicability, formatting, and whitespace.


Validation on aarch64-linux (OrbStack NixOS, PR head `e37fc35b7fa6`):

- Built both packages with Nix sandboxing enabled and the existing check settings. Lix: 6/6 build-time test groups passed; install checks: 78 passed, 2 skipped, 0 failed, including 1,118 passing `functional2` subtests.
- Verified Lix reports 2.95.3 and basic evaluation returns 42. The matching `nix-eval-jobs` successfully evaluated `hello` for aarch64-linux and references the built Lix 2.95.3 output.
- After source-download TLS failures, imported the content-addressed source and Cargo staging inputs from the Darwin store through a local binary cache with normal hash verification; both Linux packages were then built in the guest.

Validation on x86_64-linux (`nixpkgs-review-gha`, PR head `e37fc35b7fa6`):

- [`nixpkgs-review` run 34231441506](https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/34231441506) built `lixPackageSets.lix_2_95.lix` and `lixPackageSets.lix_2_95.nix-eval-jobs` successfully.

NixOS tests were not run.

Prepared with Codex (`gpt-5.6-sol`); version-file refactor and history rewrite assisted by Codex (GPT-6). Refactor verification used Nix evaluation, Python assertions, the repository formatter wrapper, and `nix-update` 1.16.0.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559191
base-commit: 5e359750fb1810d0131e19c6cfc7655548dacec6
