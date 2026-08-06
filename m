From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gstreamer: 1.28.5 -> 1.28.6
Date: Thu, 06 Aug 2026 15:04:32 +0000
Message-ID: <549902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549902
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://gstreamer.freedesktop.org/releases/1.28/#1.28.6
- remove the pin to ffmpeg_8 introduced in bf3686205021724fa601041ac8205ceb4b23c293, as 1.28.6 adds support for ffmpeg 9

Edit: Most of the changes below were moved to #551819 and #551844. This PR now only includes the update to 1.28.6 itself and the mesonFlags refactoring for `gst-plugins-{base,good}`.

Contains some additional refactoring:
- ~~Fix packaging issues in rtmpdump and tinyalsa to enable using them in gst-plugins-bad~~
- ~~Refactor `gst-plugins-{base,good,bad}` to run the test suite (with some ugly hacks because meson doesn't support something like `disabledTests` yet)~~
- Refactor `gst-plugins-{base,good}` to use `lib.mesonEnable` more consistently
- ~~Enable support for some other additional plugins in gst-plugins-bad and update outdated comments: including `teletext`, `vulkan`, `gs`, `onnx`, `voamrwbenc`~~
- ~~Remove not applicable `meta.mainProgram` in `gst-plugins-bad`~~

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549902
base-commit: 2f6368fbc5da225f544d17179c18dad1902cf3e3
