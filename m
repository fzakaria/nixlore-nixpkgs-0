From: "nuclear-gumbo" <nuclear-gumbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] moonlight-qt: 6.1.0 -> 6.1.0-unstable-2026-08-06, update to ffmpeg9
Date: Fri, 14 Aug 2026 06:25:46 +0000
Message-ID: <552544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552544
X-GitHub-Login: nuclear-gumbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moonlight-qt 6.1.0 doesn't build against FFmpeg 9. It's currently pinned to ffmpeg_8 to work around that, but this only delays the problem until ffmpeg_8 is removed.

Upstream fixed this a while ago but they haven't tagged a release since 6.1.0 (2 years old) despite still actively developing, so there's no newer version to bump to. This moves to a master snapshot, which builds against current FFmpeg and lets the pin be dropped. The Xcode < 14 patch is upstream now; it's been dropped.

PR #552212 fixes this without overhauling the package. Fmpeg 9 removed AVCodec.pix_fmts and changed the Vulkan queue API. This caused the previous breakage once nixpkgs-unstable bumped Ffmpeg.

@azuwis @zmitchell
## Things done

- Built on platform:
  - [ x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552544
base-commit: 93bd3d5468cf58f1542fc8f9323c4803f503ec90
