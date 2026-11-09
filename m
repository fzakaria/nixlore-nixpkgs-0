From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flatpak-builder: 1.4.10 -> 1.4.12
Date: Mon, 09 Nov 2026 06:01:30 +0000
Message-ID: <585274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585274
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flatpak/flatpak-builder/releases/tag/1.4.12 (also covers 1.4.11): 1.4.11 hardens sources (a source can no longer escape base_dir in sandboxed mode, invalid checksum strings abort, URLs of bzr/svn sources are validated, git hooks are disabled when applying patches, a locale migration fix) and 1.4.12 adds an appstream-compose image format option and test fixes. Build changes: fix-paths.patch is rebased because upstream added `-c core.hooksPath=/dev/null` to the git calls in builder-source-patch.c (hunk context only, the patched paths are the same).

Adds `versionCheckHook`, so the build checks that the binary prints the new version. Second commit: adds me as maintainer (the package had none).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. nix-build -A flatpak-builder on x86_64-linux (about 15 s); versionCheckHook ran `flatpak-builder --version` -> `flatpak-builder-1.4.12`; the wrapped binary still references the store path of git-minimal. Not run: the installed tests (nixosTests.installed-tests.flatpak-builder, VM test).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Result on x86_64-linux: 1 built, 0 failed (flatpak-builder).
  - [x] Version check in `installCheckPhase` (`versionCheckHook`).
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

This change was prepared with help from an AI assistant (Claude Code); I reviewed and tested it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585274
base-commit: 6b93cd12c87540c01762ba068f30928f4f916954
