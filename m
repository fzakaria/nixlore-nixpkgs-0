From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] highscore: 0-unstable-2026-02-01 -> 0-unstable-2026-12-02, match upstream's cores
Date: Thu, 03 Dec 2026 17:16:52 +0000
Message-ID: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Highscore and makes the packages match upstream's Flatpak: same cores, same versions and same core build options, as of 2026-12-03.

I know about the removal request in #518423. This PR doesn't try to settle that: if you prefer to follow upstream's wish, #518504 drops the packages instead. If they stay, this is the fixed set.

Changes:

- Updated Highscore, `libhighscore` (moved to Codeberg) and all cores. They have to be updated together, which is why the update bot's PRs fail.
- Added melonDS, Genesis Plus GX and PicoDrive.
- Dropped blastem, desmume and gearsystem, which upstream replaced.
- Fixed Nintendo 64, which was missing its plugins. It now also works on aarch64-linux.
- Added the GStreamer plugins that Highscore now needs for sound.
- Fixed the bsnes update script.

Genesis Plus GX and PicoDrive are non-commercial, so they are marked as unfree and only included when unfree packages are allowed. Upstream ships these two separately as well.

The melonDS, GLideN64 and parallel-rsp/rdp packages are from @chuangzhu's #518503, thank you!

Supersedes #533348, #533349, #530253 and #536194.

cc @chuangzhu @Aleksanaa

Assisted-by: Claude Code (claude-opus-5-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597118
base-commit: b01aed709e218ba166e6a933efd73e340abf99c4
