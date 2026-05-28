From: "ariariarias" <ariariarias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Thu, 28 May 2026 08:19:53 +0000
Message-ID: <525140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525140
X-GitHub-Login: ariariarias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated sunshine to 2026.516.143833 to resolve #524668, patching vulnerability [GHSA-ph75-mgxh-mv57](https://github.com/LizardByte/Sunshine/security/advisories/GHSA-ph75-mgxh-mv57).

Changelog: https://github.com/LizardByte/Sunshine/releases/tag/v2026.516.143833

Breaking changes:
- ViGEmBus is no longer installed automatically
- CSRF protection added to the web-ui with new setting `csrf_allowed_origins`
  - This means only localhost will be able to connect to the web-ui by default

---

Initial version-bump done with `nix-shell maintainers/scripts/update.nix --argstr package sunshine`.

[Before](https://github.com/LizardByte/Sunshine/blob/v2025.924.154138/cmake/dependencies/common.cmake) Sunshine was setting `FFMPEG_PREPARED_BINARIES` to `${CMAKE_SOURCE_DIR}/third-party/build-deps/dist/${CMAKE_SYSTEM_NAME}-${CMAKE_SYSTEM_PROCESSOR}"`, which was a [submodule](https://github.com/LizardByte/build-deps/tree/c38829d6b8c35b64b3ff7a569f51978ed72c4292) containing precompiled vendored FFmpeg libraries that nix patched with `autoPatchelfHook`.

[Now](https://github.com/LizardByte/Sunshine/blob/v2026.516.143833/cmake/dependencies/ffmpeg.cmake) if `FFMPEG_PREPARED_BINARIES` isn't set, the submodule tries to download its vendored FFmpeg from github releases. Hence, I am fetching this release manually and pointing `FFMPEG_PREPARED_BINARIES` at it.

**These vendored FFmpeg [releases](https://github.com/LizardByte/build-deps/releases/tag/v2026.516.30821) are tagged by architecture and platform, and I am currently using `Linux_x86_64` regardless of platform.** Its unclear to me if Nix on Darwin would need the Darwin release since its being patched by `autoPatchelfHook`, and this almost definitely breaks ARM. I will fix this if given information or when Darwin CI tests come back.

Finally, I added a number of new dependencies and compiler flags, and updated some string substitutions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/525140
base-commit: a2c6938835fca96e4a10c8561d461efd2f91d04f
