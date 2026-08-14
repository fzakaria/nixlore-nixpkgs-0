From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] forte: init at 1.1.0
Date: Fri, 14 Aug 2026 08:21:09 +0000
Message-ID: <552583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552583
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Forte](https://github.com/willfish/forte), a desktop music player. Internet radio works out of the box; a local library plus Subsonic and Jellyfin servers are optional. Playback is built on mpv.

Packaged with `buildGoModule` from the `v1.1.0` tag under `pkgs/by-name/fo/forte`.

Changelog: https://github.com/willfish/forte/releases/tag/v1.1.0

`meta.platforms` is Linux + Darwin. GTK4/WebKitGTK, desktop entry, and icons are Linux-only. Darwin still builds the binary and `.app` bundle. Hydra-supported systems: `x86_64-linux`, `aarch64-linux`, `aarch64-darwin`. I am the upstream author and listed maintainer (`willfish`).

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Local x86_64-linux evidence: `nix build -f . forte` (sandbox), package `checkPhase` (`ok github.com/willfish/forte`), `versionCheckHook` (`forte 1.1.0`), `./result/bin/forte --help`, and installed desktop/icon files. Check-time HOME uses `writableTmpDirAsHomeHook` rather than a hand-rolled `HOME=` setup.

### Automation/AI disclosure

xAI Grok using `grok-4.6` assisted with the package expression, commit message, and PR description. I drove the intent and remained actively involved in the decisions and wording. I reviewed the final contribution and established confidence through the sandbox build, package tests, version check, binary smoke tests, and installed-asset checks listed above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552583
base-commit: d23e2536a100b5108d22367a9c28785f48e3e4c8
