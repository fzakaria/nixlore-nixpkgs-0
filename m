From: "ruiiiijiiiiang" <ruiiiijiiiiang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/niri: add nautilus to systemPackages"
Date: Tue, 02 Dec 2025 18:17:05 +0000
Message-ID: <467223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467223
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit [ac518ed16b15a950c61d6d12bfa8036b80901401](https://github.com/NixOS/nixpkgs/commit/ac518ed16b15a950c61d6d12bfa8036b80901401).

### Why revert?

The original commit introduces an unexpected and intrusive side effect: enabling a non-GNOME desktop (such as Niri) causes the GNOME file manager (Nautilus) to be added globally to `environment.systemPackages`.

This occurs even when:

- the user does not use GNOME
- the user has no mention of Nautilus in their config
- the user has no gvfs, GTK stack, or GNOME components enabled

This behavior violates the NixOS module design principle; modules should not inject arbitrary applications into `environment.systemPackages` by default. Niri is a window manager, not a desktop environment. Enabling a window manager should *not* install unrelated GUI applications.  It also breaks the expectation of minimalism and explicitness.


- Built on platform:
  - [X] ~~x86_64-linux~~ N/A
  - [X] ~~aarch64-linux~~ N/A
  - [X] ~~x86_64-darwin~~ N/A
  - [X] ~~aarch64-darwin~~ N/A
- Tested, as applicable:
  - [X] ~~[NixOS tests] in [nixos/tests].~~ N/A
  - [X] ~~[Package tests] at `passthru.tests`.~~ N/A
  - [X] ~~Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.~~ N/A
- [X] ~~Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].~~ N/A
- [X] ~~Tested basic functionality of all binary files, usually in `./result/bin/`.~~ N/A
- Nixpkgs Release Notes
  - [X] ~~Package update: when the change is major or breaking.~~ N/A
- NixOS Release Notes
  - [X] ~~Module addition: when adding a new NixOS module.~~ N/A
  - [X] ~~Module update: when the change is significant.~~ N/A
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/467223
base-commit: 485d50996724833a61cc524e39de19886a3cfd7d
