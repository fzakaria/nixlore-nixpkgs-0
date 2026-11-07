From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jellyfin-ffmpeg: fix build on Darwin; stremio-service: fix build on Darwin
Date: Sat, 07 Nov 2026 16:30:23 +0000
Message-ID: <584563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584563
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was seeing failed builds on aarch64-darwin, specifically brought up in https://github.com/NixOS/nixpkgs/pull/572724

Fix `jellyfin-ffmpeg` on case-insensitive filesystems by renaming FFmpeg's `VERSION` file and updating its build-system reference.

This follows the workaround already used by Jellyfin FFmpeg's MSYS2 build scripts: https://github.com/jellyfin/jellyfin-ffmpeg/blob/v8.1.3-2/msys2/buildarm64.sh#L37-L40 and https://github.com/jellyfin/jellyfin-ffmpeg/blob/v8.1.3-2/msys2/build.sh#L37-L40

I considered gating the patch on just darwin but I think it's a fine change generally as it'll work on both. The rebuild count is low but I could gate it on darwin to lower the rebuild count if we're worried about it.

`nixpkgs-review` was also noting that `stremio-service` was failing to build. It was missing zstd which is required for the build to succeed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584563
base-commit: abfaba84d0a30eebb02124cf19802409f3442b0c
