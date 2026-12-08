From: "justanoobcoder" <justanoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcitx5-areca: 6.0.1 -> 8.3.29
Date: Tue, 08 Dec 2026 01:50:28 +0000
Message-ID: <599046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599046
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xhkzeroone/ArecaIME/releases/tag/v8.3.29
Diff: https://github.com/xhkzeroone/ArecaIME/compare/v6.0.1...v8.3.29

Upstream rewrote the settings app (`areca-settings`): the SDL3/Dear ImGui
binary is replaced by a GTK4 app written in Python. The package changes
accordingly:

- Drop `sdl3` and `fontconfig`, which are no longer used.
- Add `gtk4`, `gdk-pixbuf`, `gobject-introspection`, `wrapGAppsHook4` and a
  Python env with `pygobject3` for the new settings app.
- Patch the upstream launcher script, which runs `python3` from `PATH`, to
  use the Python env from the store.
- Wrap only `bin/areca-settings` (`dontWrapGApps` + `wrapGApp`), so
  `libexec/areca-mouse-monitor` stays unwrapped. Add `fcitx5` to the
  wrapper's `PATH`, because the app calls `fcitx5-remote -r` to reload the
  config.
- Add `libei`, `libportal`, `wayland` and `wayland-scanner` to enable the new
  optional Wayland backends (native libei/portal input and
  virtual-keyboard-unstable-v1). Without them, upstream disables these
  backends at configure time.
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599046
base-commit: 195077c3c01240c61766c4a629d669cf7a3bf8cf
