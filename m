From: "cesarandreu" <cesarandreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yacreader: use libarchive decompression backend for RAR5 support
Date: Thu, 18 Jun 2026 00:33:58 +0000
Message-ID: <532829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532829
X-GitHub-Login: cesarandreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yacreader derivation forces DECOMPRESSION_BACKEND=unarr on all platforms. libunarr 1.1.x does not support RAR5, so RAR5-compressed .cbr archives fail to open.
YACReader 10.0.0 supports a libarchive backend, and nixpkgs already provides libarchive with RAR5 read support compiled into core. Upstream restricts the libarchive backend to Linux, so Darwin should retain unarr.

Flathub made a similar change when upgrading yacreader:
https://github.com/flathub/com.yacreader.YACReader/pull/21

Using libunarr creates a lot of complaints for Linux users of YACReader, for example see this Reddit thread where someone mentions the issue to the lead developer of YACReader:
https://www.reddit.com/r/comicbooks/comments/1t0yp4e/comment/ojezxms/

AI disclosure:
I prepared these changes and this PR description with help from Claude Opus 4.8

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532829
base-commit: 1e1a620f26992da3bc2116713b857c21a28a9d0f
