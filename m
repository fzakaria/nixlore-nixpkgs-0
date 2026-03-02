From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tvheadend: re-add package and NixOS module
Date: Mon, 02 Mar 2026 08:50:14 +0000
Message-ID: <495752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495752
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reintroduce tvheadend (and its NixOS module) after removal in #336395.

The previous packaging was stuck on an old tvheadend version that required EOL FFmpeg 4 (see the removal note in `nixos/modules/rename.nix`); this PR modernizes the package so it builds against current nixpkgs `ffmpeg` (8.x).

### Rationale / notable decisions
- Track upstream master snapshot `7c4011de1087da5d43bf1c7537163f871fd161e4` (`4.3-unstable-2026-02-25`) since there is no recent tagged release.
- Use nixpkgs `ffmpeg` (no FFmpeg 4 pin) and avoid bundled/static third-party builds to keep the derivation pure.
- Avoid network during build (`--disable-dvbscan`) and rely on packaged scan tables (`dtv-scan-tables`), patching the default `/usr/share/dvb` path.
- Patch config backup helper to use `${gnutar}/bin/tar` instead of FHS paths, and wrap `bzip2` for `tar -j`.
- Fix helper scripts (`tvhmeta`, `tv_meta_*.py`) to use a Nix-provided python (incl. `requests`) instead of relying on `/usr/bin/env python3`.
- NixOS service runs in foreground (no `-f`) and does not enable `--firstrun` by default (it creates a blank admin); exposed as `services.tvheadend.firstRun`.
- Use a regular system user (dynamic persistent ids via NixOS) rather than `DynamicUser`: tvheadend commonly needs stable ownership for data outside systemd state dirs (recordings, mounts) and device access. `services.tvheadend.extraGroups` covers tuner/video access.

### What’s included
- Package: `pkgs/by-name/tv/tvheadend/package.nix`
- Module: `nixos/modules/services/networking/tvheadend.nix`
- Test: `nixos/tests/tvheadend.nix`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] (`nix build .#nixosTests.tvheadend`)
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

### Disclosure
This PR was authored with assistance from an AI coding tool (OpenCode) using model `openai/gpt-5.2`. All changes were reviewed and built/tested locally.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495752
base-commit: 9fd1dee73d0f34d00df2110488fb5cef3ea00761
