From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] x265: enable multibitdepth on aarch64-linux
Date: Wed, 25 Feb 2026 00:45:12 +0000
Message-ID: <493861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493861
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `multibitdepthSupport` parameter currently excludes aarch64-linux:
```nix
multibitdepthSupport ? (
  stdenv.hostPlatform.is64bit && !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux)
),
```
This exclusion was added with the original multibitdepth support in #92052 (2020), back when x265 3.x didn't have 10-bit or 12-bit aarch64 assembly primitives. The `PFX` macro would expand to symbols like `x265_12bit_pixel_satd_4x4_neon` that didn't exist, causing link failures (see #154347 for details).

x265 has had working aarch64 HBD support since 4.0 ([release notes](https://x265.readthedocs.io/en/master/releasenotes.html#version-4-0)).

Without multibitdepth, the only supported pixel format on aarch64 is `yuv420p` (8-bit). Any 10-bit input, which is common from modern cameras, causes ffmpeg's libx265 encoder to fail with:
```
[libx265] Invalid video pixel format: -1
```
I hit this running Home Assistant's `stream` component on a Raspberry Pi 5. Camera streams using HEVC would crash in PyAV's `avcodec_open2(libx265)` call.

This PR removes the aarch64-linux exclusion so `multibitdepthSupport` is just `stdenv.hostPlatform.is64bit`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493861
base-commit: f4b10445c094552b9b21a5e509e703b0e8c44dce
