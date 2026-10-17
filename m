From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg_9: add patches for CVE-2026-107675, CVE-2026-107676, CVE-2026-107677, CVE-2026-107696
Date: Sat, 17 Oct 2026 19:10:23 +0000
Message-ID: <575362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575362
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Target branch: `staging` (5001+ rebuilds, as earlier `ffmpeg` PRs).

This change adds the upstream fixes for CVE-2026-107675, CVE-2026-107676, CVE-2026-107677 and CVE-2026-107696 to `ffmpeg_9` (9.0.2) with `fetchpatch2`. The `release/9.0` branch does not contain them yet. Remove the patches when a 9.0.x release includes them.

## Behavior change

With the CVE-2026-107675 fix, the `sftp` protocol (`libssh`) verifies the SSH host key of the server against the `known_hosts` file before it authenticates. It refuses a server that is not in the file, or whose key is different from the recorded key. Before this change, it accepted all servers. The new `verify` option (default 1) controls this check. To get the old behavior, set `-verify 0`.

## Upstream commits

- CVE-2026-107675: https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/2b822b7fb6ed195546bc9fd9bdb794e98222bdce (`avformat/libssh`: verify the SSH server host key, PR 24384)
- CVE-2026-107676: https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/2c2f6e96e31795ae95a8f8323a493ffbc493111f (`avutil/hdr_dynamic_metadata`: fix uninitialized bytes, PR 24590)
- CVE-2026-107677: https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/ed27bfcbbbc0872c0195eaf4dd2c0c93b9f1778e (`avutil/avstring`: fix infinite loop in `av_strireplace`) and https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/403dd2ee396dbafc727fc7bf552ff41233811316 (`avformat/dashdec`), both from PR 24592
- CVE-2026-107696: https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/f5d4fd186c68913240c4f6e9cda98443e1518b34 (`avformat/rtsp`: limit the number of redirects, PR 24902)

## Not examined

I did not examine if `ffmpeg_4`, `ffmpeg_6`, `ffmpeg_7` or `ffmpeg_8` are also affected. This change patches only major version 9.

## Verification

Staging is not in the binary cache, thus I built `ffmpeg` and `ffmpeg-headless` on a `master` base (5f02ea8e996e) with this commit applied. The package files are the same on `staging` and on that base.

I built only on x86_64-linux, from a `master` base. I did not run `nixpkgs-review` or the NixOS tests.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Claude (an LLM) found the upstream fix commits and wrote the change and this description. The submitter examined and approved the change before this PR was opened.

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575362
base-commit: 77543b70184aae72c49dbdef0e7f4e718cd65060
