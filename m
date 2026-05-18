From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fuse2: drop
Date: Mon, 18 May 2026 11:03:35 +0000
Message-ID: <521536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521536
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR will remove `fuse`, since it points to fuse-2.9.9 - which is unmaintained and deprecated in favor of fuse3. Other distributions have taken similar steps ([1](https://lists.ubuntu.com/archives/ubuntu-devel/2021-July/041531.html)) ([2](https://fedoraproject.org/wiki/Changes/AtomicDesktopDropFuse2)).

This PR does:
- Remove `fuse`(fuse-2.9.9)

Related:
- NixOS/nixpkgs/pull/528369
  - Change `options.programs.fuse.enable = true`; to `false`, by default
    - **THIS WILL LIKELY BREAK MODULES AT RUNTIME**

Help wanted with:
- Migrating modules that use fuse by setting `options.programs.fuse.enable = true`
- Migrating packages to use fuse3 where possible, or if unmaintained and unused -- dropping them
- Building and testing the packages in the checklist below, built off of this branch

If you are the maintainer of one of the packages this PR affects, please test if your package works as intended!

see:
- NixOS/nixpkgs/issues/526161 for checklist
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521536
base-commit: d79bba9a914e3039123d7d9591cb150ad1c732c7
