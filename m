From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wails3: fix evaluation on darwin
Date: Sat, 05 Dec 2026 11:33:24 +0000
Message-ID: <597898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597898
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk_6_0` is marked broken on darwin. `wails3` lists it unconditionally in `buildInputs` and `depsTargetTargetPropagated`, so `wails3` and `netbird-ui` (which has `wails3` in `nativeBuildInputs`) fail to evaluate on darwin:
```
error: Refusing to evaluate package 'webkitgtk-2.54.3+abi=6.0' … because it is marked as broken
```
On darwin, wails uses WebKit from the Apple SDK, so this makes `webkitgtk_6_0` and `wrapGAppsHook4` Linux-only. `pkg-config` stays on all platforms.

Linux is not affected: the `drvPath`s of `wails3`, `netbird-ui` and `netbird` on x86_64-linux and aarch64-linux are identical before and after this change (`netbird` is the only package that uses `wails3`). On aarch64-darwin, `wails3` and `netbird-ui` now build, and `otool -L` on `netbird-ui` shows WebKit, Cocoa and AppKit from `/System/Library/Frameworks`. I also started `netbird-ui` against a running NetBird daemon on macOS: the tray icon came up, and the UI showed the connection status, profiles and exit nodes. Notifications are disabled because the binary is not in an app bundle. That is unrelated to this change.

I used Claude Code to investigate this and to draft the change and this description. I reviewed and tested the change myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597898
base-commit: 6047662b5e9c14305de942300120933769e4bf82
