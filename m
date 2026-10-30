From: "Kalkaro" <Kalkaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: fix H.264 stream decoding on Linux
Date: Fri, 30 Oct 2026 19:28:09 +0000
Message-ID: <581099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581099
X-GitHub-Login: Kalkaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Watching an H.264 Go Live stream on Linux loads forever while audio works.

`discord_desktop_core` hardcodes `libopenh264-2.5.1-linux64.7.so` as the OpenH264 path for the voice engine, but the web client downloads `libopenh264-2.7.0-linux64.8.so` and deletes all other files in `~/.config/discord/discord_asset_cache/openh264` on startup. The decoder then fails on every keyframe:

```
(h264_decoder_impl.cpp:408): avcodec_open2 error: -1313558101
(decoder_database.cc:156): Failed to initialize decoder.
```

Latest stable (1.0.167) still hardcodes 2.5.1, so a bump does not help. This rewrites the name in `core.asar` to the file the client keeps; both names have the same length, so asar offsets are unchanged.

Tested on x86_64-linux with a clean asset cache: the patched build loads `libopenh264-2.7.0-linux64.8.so` and streams play.

This change and PR description were prepared with assistance from Cursor (Claude Opus 5.5) and reviewed and tested by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581099
base-commit: 3eb8e5b25a6275136404124d769bfa0071c9544a
