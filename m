From: "im-secret-star" <im-secret-star@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Add alternative init system backends and NixOS compatibility toggles for FreeBSD systems
Date: Wed, 16 Sep 2026 20:23:38 +0000
Message-ID: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes NixOS's modular service system (`system.services`) work with init systems other than systemd, and adds
opt-in compatibility layers for software that expects GNU/FHS/foreign-package conventions. Everything is additive:
default behavior (systemd, glibc, GNU coreutils, no FHS layer) is unchanged.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [ ] [Package tests] at `passthru.tests`.
    - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [x] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
  - [ ] Follows the [automation/AI policy].

  [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
  [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
  [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

  [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
  [automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
  [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
  [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
  [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
  [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/nixos/../pkgs/README.md
  [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

  ## Notes

  - Testing: `lib/services/test.nix` (eval) plus custom eval checks under `nixos/modules/system/service/*-eval-check.
nix` cover the portable API, the systemd translation, all four backends, the `system.initSystem` toggle, and the
compatibility layers. The s6-rc database, FHS rootfs, foreign-package chroot flow, and systemd shims were additionally
verified with real `nix-build` builds. No formal [NixOS tests] were added yet.
  - These changes are experimental: the non-systemd backends do not yet integrate with stage-2/init boot switching, and
only *translation* of `system.services` is provided.
  - This PR was developed with AI assistance; please review the diff accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564014
base-commit: b0a239e167ff502014b1285587ef82bb5c3c6577
