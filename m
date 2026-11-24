From: "iridiae" <iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sioyek: Add wrapGAppsHook3 to avoid crash on GNOME when opening file dialogue
Date: Tue, 24 Nov 2026 14:36:20 +0000
Message-ID: <592599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592599
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem description:

When opening the external file choosing dialogue (by default, pressing `o`) in GNOME or a gtk-based Dialogue-Window, the application crashes with
```
(sioyek:......): GLib-GIO-ERROR **: <time>: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```
## Things done

Added the wrapping Hook for gtk for linux.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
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

## Open Questions

SInce i have no experience with this wrapper, some questions to determine wheter this is a good addition
- I using a wrapGAppsHook hook a suitable solution?
- If so, should 3 be used (instead of 4)?
- Is wrapping need somewhere else, or can it be restricted to be applied only whenever necessary?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592599
base-commit: 33e65b6d4c7d50653fa0a79aad8d4408c757b35f
