From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] luaPackages.lgi, awesome: Backport fix for GLib 2.86
Date: Mon, 06 Oct 2025 10:58:43 +0000
Message-ID: <449097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449097
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc https://github.com/NixOS/nixpkgs/pull/440720

Background:

https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4792#note_2550562
https://gitlab.gnome.org/GNOME/glib/-/issues/3744

Test:

https://github.com/bobby285271/test-awesome-wm-glib-2-86

This should work with old (2.84) and new (2.86) glib so master should be fine.

- To test with glib 2.86: `nix run github:bobby285271/test-awesome-wm-glib-2-86 --override-input nixpkgs 'github:bobby285271/nixpkgs/upd/awesome'`
- To test with glib 2.84: `nix run github:bobby285271/test-awesome-wm-glib-2-86/glib-2-84 --override-input nixpkgs 'github:bobby285271/nixpkgs/upd/awesome'`

... and it will start a VM, login with username and password `test`. As long as you can start awesome the testing is done.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/449097
base-commit: a05080bebaf793417c98541387a14925957833e8
