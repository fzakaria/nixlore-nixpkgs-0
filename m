From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] photoview: init at 2.4.0
Date: Mon, 09 Feb 2026 21:55:10 +0000
Message-ID: <488876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488876
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package and NixOS module for [Photoview](https://photoview.github.io/), a self-hosted photo gallery.

Request: #217236
NUR package: https://github.com/nix-community/nur-combined/tree/main/repos/0x4A6F/pkgs/photoview-api
Old stale PR: #240207

I decided against continuing with the old PR because enough has changed in the program to justify a from-scratch rewrite.

Package:
  - Go backend built with `buildGoModule`.
  - React frontend with `buildNpmPackage`, exposed via `passthru.ui`
  - Binary wrapped with runtime dependencies (exiftool, darktable, ffmpeg)
  - Face recognition models bundled in `$out/share/photoview/data/models`

NixOS module:
  - SQLite (default), MySQL, or PostgreSQL database backends
  - Systemd units adapted with hardening from those in the source repo
  - Options for toggling face recognition, video encoding, and RAW processing

Manually tested, but I was unable to run `nixpkgs-review` on my machine.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/488876
base-commit: 5da3a561efdfb6369941522a60e264f618e64657
