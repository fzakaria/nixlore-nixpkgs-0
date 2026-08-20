From: "alexneargarder" <alexneargarder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluebubbles: 1.15.7 -> 2.1.1
Date: Thu, 20 Aug 2026 04:10:19 +0000
Message-ID: <554585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554585
X-GitHub-Login: alexneargarder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BlueBubblesApp/bluebubbles-app/releases/tag/v2.1.1%2B91

2.x is a rewrite of the app. It needs flutter 3.44. Bumped objectbox and the prebuilt objectbox-c to 5.3.1.

The rewrite added a forked ffmpeg_kit plugin that downloads a prebuilt ffmpeg bundle at configure time, so I prefetch it and pass it in through the plugin's `FFMPEGKIT_LOCAL_DIR`. On aarch64 there is no bundle and the plugin builds without native ffmpeg, same as upstream's own aarch64 release.

Added lgpl3Only for the ffmpeg bundle and unfree for the objectbox core blob to license. 1.15.7 already fails to eval with `allowUnfree = false` because of objectbox. Narrowed platforms to x86_64/aarch64 since that's all objectbox-c is built for.

Tested against a real server. Settings and database migrate from 1.15.7 fine, message sync works.

@zacharyweiss

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality
- [ ] Ran [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review#usage) on this PR
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module
  - [ ] Module update: when the change is significant
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554585
base-commit: 34ddcf210f7d1146901e40147d0c8b43cb308cb8
