From: "thomasjcf21" <thomasjcf21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustdesk-flutter: add support for wayland keyboard inhibit
Date: Fri, 23 Oct 2026 15:15:06 +0000
Message-ID: <577915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577915
X-GitHub-Login: thomasjcf21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RustDesk 1.4.6 added support for forwarding system shortcuts (Alt+Tab, Super, etc.) to the remote session on Wayland, using the keyboard-shortcuts-inhibit protocol (rustdesk/rustdesk#14302). Its CMake only enables this when `wayland-client`, `wayland-protocols` and `wayland-scanner` are found via pkg-config, so the current nixpkgs build silently compiles it out.

This adds those inputs to buildInputs. CMake finds `wayland-scanner` via pkg-config and runs it by its absolute store path, so it doesn't need to be on PATH and nativeBuildInputs isn't required.

**Testing** (NixOS, Niri), with a remote session focused:

Before (no output, no inhibitor is requested):
```
$ WAYLAND_DEBUG=1 rustdesk 2>&1 | grep inhibit_shortcuts
```
After:
```
$ WAYLAND_DEBUG=1 rustdesk 2>&1 | grep inhibit_shortcuts
[14:34:17.815621] {Default Queue}  -> zwp_keyboard_shortcuts_inhibit_manager_v1#45.inhibit_shortcuts(new id zwp_keyboard_shortcuts_inhibitor_v1#60, wl_surface#39, wl_seat#27)
[14:34:27.619468] {Default Queue}  -> zwp_keyboard_shortcuts_inhibit_manager_v1#68.inhibit_shortcuts(new id zwp_keyboard_shortcuts_inhibitor_v1#67, wl_surface#39, wl_seat#27)
```
Alt+Tab and Super combinations are now forwarded to the remote machine instead of being handled by the local compositor.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

Diagnosis and PR text drafted with AI assistance; the change was built and tested by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577915
base-commit: a42fa48789273266dcfdaeed910088c29ce4653c
