From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages: migrate from sha256 to hash
Date: Sun, 30 Aug 2026 16:10:18 +0000
Message-ID: <558095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558095
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes most hashes in python-modules from `sha256` to `hash`, so we can ignore them during the migration to `pyproject` #515974.

I consider hashes to be trivially updateable if there is only a single occurrence of `sha256` within a `src` within a `buildPythonPackage`.

For all of those I did the following:
1. Build `src`, so it can reliably be built locally with `--check` in the next step.
2. Build `src` again, this time with `--check` to determine if it can be fetched in the current state
3. Update the hash, by feeding the old one into `nix hash to-sri --type sha256 <hash>`
4. Build `src` again with `--check`, if the output path had changed this would fail.

If any step fails or the 3 output paths are not identical, the changes to the current file are rolled back if they have already been applied.

All of this has been done automatically with [this script](https://gist.github.com/Ambossmann/f95b2df2ed2cb7097e896c91cdccb8a6).

During this I also found 3 packages where the upstream repo is not available anymore: `jsondate`, `keyutils`, `readlike`

A few packages with `sha256` hashes which did not meet my criteria for being trivially testable, for example by having it in a patch instead of `src` or having multiple occurrences, are left untouched to be done in a later PR with manual testing.

While this does not cause any rebuilds of the changed packages themselves, the derivation paths actually change when going from `sha256` to `hash`. This causes 14 tests to be rebuild that depend on them, mostly through `testers.invalidateFetcherByDrvHash`, see the `nixpkgs-review` report below.

**`nixpkgs-review` report**
## :x: `nixpkgs-review` result for [#558095](https://github.com/NixOS/nixpkgs/pull/558095)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 558095`
Commit: [`e7fb1bb1ce10838c946c8c3599045c33246c9e4c`](https://github.com/NixOS/nixpkgs/commit/e7fb1bb1ce10838c946c8c3599045c33246c9e4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7fb1bb1ce10838c946c8c3599045c33246c9e4c..pull/558095/head))
Merge: [`d182fcfa40413c5c2e9e413d0618421290d68bf8`](https://github.com/NixOS/nixpkgs/commit/d182fcfa40413c5c2e9e413d0618421290d68bf8)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/37310639437/attempts/1

---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- tests.testers.runCommand.bork

  :white_check_mark: 13 packages built:

- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- tests.testers.runCommand.bork

  :white_check_mark: 13 packages built:

- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages still failing to build (also failed on master):

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_12_v4
- tests.testers.runCommand.bork

  :white_check_mark: 10 packages built:

- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v4

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/558095
base-commit: 984d7069200c247265cb2fcfacccf97798a7e420
