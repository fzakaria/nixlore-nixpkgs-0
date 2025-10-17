From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fna3d: fix CMake 4.0 incompatibility by upgrading to 25.10
Date: Fri, 17 Oct 2025 14:52:44 +0000
Message-ID: <452952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452952
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building some steam related FHSEnv I noticed that fna3d was broken due to the CMake 4.0 upgrade (see #445447). I've updated it to a version that includes a fix making it compatible again. The fix was introduced in 25.05. It switched to building against SDL3 by default in version 25.03. I've opted to still build it against SDL2 by default in nixpkgs, to avoid a breaking? change for now.

I have not yet had the chance to test its functionality, but the release notes indicate no further breaking changes to my understanding.
See https://github.com/FNA-XNA/FNA3D/releases.

In the process of this I've also attempted to clean up the package nix file a bit, fixing the `license` and `mainProgram` meta attributes, and removing the unnecessarily? specialised install phase (just using the `cmakeInstallPhase`).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452952
base-commit: 8080efc89904a27d42f67029d7351537067f8fa0
