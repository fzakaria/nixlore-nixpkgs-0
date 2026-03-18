From: "Korny666" <Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mixing-station: init at 2.8.0
Date: Wed, 18 Mar 2026 20:54:12 +0000
Message-ID: <501143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501143
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [Mixing Station](https://mixingstation.app), a proprietary remote control app for digital audio mixers (Behringer XAir/X32, Allen & Heath dLive/SQ, Yamaha, Midas, etc.).

The package fetches the upstream JAR from the vendor's download API and wraps it with the nixpkgs JRE. OpenGL/GLX libraries are provided via `LD_LIBRARY_PATH` (including `/run/opengl-driver/lib` for proprietary NVIDIA drivers). Dialog tools (`zenity`, `yad`) are added as fallback for `tinyfiledialogs` support.

Note: The download URL is versionless (always "latest"), so hash and version require manual maintenance on updates.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501143
base-commit: 00c21043efdc3c6528389fbe154c5100214d840f
