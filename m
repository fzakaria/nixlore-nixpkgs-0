From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pipewire: 1.4.9 -> 1.5.84
Date: Sat, 06 Dec 2025 00:12:43 +0000
Message-ID: <468269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468269
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/1.5.84

## Things done

- Updated finalAttrs.version from `1.4.9` -> `1.5.84` and the hashes accordingly,
- Renamed meson option `systemd` -> `libsystemd` to match upstream changes,
- Disabled meson option `bluez5-codec-ldac-dec`(not previously enabled, requires separate library; `libldac`),
- Disabled meson option `bluez5-plc-spandsp`(not previously enabled, however, `spandsp` is in nixpkgs but wasn't used before),
- Disabled meson option `onnxruntime` (not previously enabled)

- Tested with:
    - `./result/bin/pipewire --version` ("Compiled with libpipewire 1.5.84 Linked with libpipewire 1.5.84")
    - `nix-build --attr pipewire.passthru.tests` passed 23/24.
    The failing test `spa-benchmark-aec.test` requires sample files. Debian also skips this test (1.5.81). Should it be disabled in Nix as well?

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468269
base-commit: a252c0d6487d82a79f35582bbe5eb0b21a58f8aa
