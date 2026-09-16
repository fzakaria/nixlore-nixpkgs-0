From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netlogo: 6.4.0 -> 7.0.4
Date: Wed, 16 Sep 2026 13:10:01 +0000
Message-ID: <563888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563888
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update NetLogo from 6.4.0 to 7.0.4.

NetLogo 7 changed its distribution layout and runtime stack:
- Downloads moved to `downloads.netlogo.org` and the archive now extracts to a `NetLogo 7.0.4/` directory.
- The app now ships JavaFX (21) + JOGL 3D natives and launches `org.nlogo.app.App` from `lib/app/netlogo-7.0.4.jar` instead of the old `-jar` entry point.
- A bundled JRE (`lib/runtime`) is included upstream; it is discarded so the package keeps using the nixpkgs `jre`.

## Fixes

- **GSettings crash (`GLib-GIO-ERROR: No GSettings schemas are installed`)** that aborted NetLogo at startup and made dialogs fail to open: the wrapper now adds `gsettings-desktop-schemas` and `gtk3` schemas to `XDG_DATA_DIRS`, plus `dconf` and `glib-networking` GIO modules.
- **Missing popups / broken Open button**: added the JavaFX/JOGL runtime closure to `LD_LIBRARY_PATH` (GTK/GLib, X11, fontconfig, OpenGL, alsa, ffmpeg, libstdc++).
- The desktop icon now ships from the release tarball (`icons/NetLogo.png`) instead of a separate web fetch.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563888
base-commit: 88142f2dc8f2727eec89047694ec8000f92ce542
