From: "gauthsvenkat" <gauthsvenkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jellyfin: fix hevc10bit decoding toggle being silently ignored
Date: Thu, 14 May 2026 08:42:16 +0000
Message-ID: <520045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520045
X-GitHub-Login: gauthsvenkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `services.jellyfin.transcoding.hardwareDecodingCodecs.hevc10bit` being silently ignored.

The option was being written as a `<string>hevc10bit</string>` entry inside `<HardwareDecodingCodecs>` in `encoding.xml`, but Jellyfin only treats that element as a list of ffmpeg codec names (h264, hevc, vp9, ...), so the entry was discarded. The actual gate for 10-bit HEVC hardware decoding is the dedicated `<EnableDecodingColorDepth10Hevc>` boolean, which this module never emitted - meaning the upstream default of `true` was always in effect regardless of how the NixOS option was set.

This change mirrors how `hevcRExt10bit` and `hevcRExt12bit` are already handled: exclude `hevc10bit` from the codec string list and emit it as its own XML element.

### Note for reviewers

- The `hevc10bit` option keeps its existing default of `false` which is different from Jellyfin's upstream default of `true`.

- The same shape of bug exists for `EnableDecodingColorDepth10Vp9`, but the corresponding `vp910bit` option doesn't exist on the module today, so adding it is a separate change.

Closes #517352

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520045
base-commit: d6fa8e7c91a615cf63cc3c1450a613d5f7e5ab87
