From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kchat: replace AppImage wrapper with direct tarball packaging
Date: Tue, 24 Nov 2026 21:02:57 +0000
Message-ID: <592704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592704
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AppImage wrapper leaves the app without working GPU acceleration: the bundled ANGLE libraries dlopen the system libEGL.so.1, which is not on their RUNPATH, so the GPU process exits. It also has no NIXOS_OZONE_WL opt-in and leaves GSettings schemas unreachable for the app's own gsettings calls.

Switch to the official electron-builder tar.gz artifact and wrap the bundled Electron binary directly (google-chrome / slack pattern; the app cannot run on nixpkgs' Electron because its bundled @jitsi/robotjs prebuild is ABI-pinned to Electron 37 and required top-level at startup):

- NIXOS_OZONE_WL Wayland opt-in flags, as in mattermost-desktop
- wrapGAppsHook3 args forwarded to the wrapper (GSettings schemas, GDK pixbuf loaders, GIO modules) and gsettings on PATH
- appendRunpaths adds libglvnd to every RUNPATH: the EGL dlopen is made from bundled shared libraries, which runtimeDependencies (executables only) does not cover
- register the desktop entry as com.infomaniak.chat with the kchat/ktalk deep-link schemes and a startup WM class
- remove app-update.yml: updates are handled by Nix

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592704
base-commit: 23bf1d665d29b72813d2b60128fde447ed85d398
