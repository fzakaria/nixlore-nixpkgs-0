From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt6.qtwebengine: add pipewire and pciutils to the runtime path
Date: Sat, 03 Oct 2026 14:39:30 +0000
Message-ID: <569858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569858
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtWebEngine loads `libpipewire-0.3.so.0` for portal screen capture and `libpci.so.3` for GPU identification, but neither directory survives in `libQt6WebEngineCore`'s RUNPATH. Applications currently need to provide these libraries themselves.

Add both paths after `shrink-rpath`. Remove qutebrowser's duplicate PipeWire path and its wrapper-only `pipewireSupport` option. The old libpci/libudev source substitutions no longer match the bundled Chromium.

The removed `systemd` function argument was only referenced by the obsolete libudev substitution. Libudev remains a normal linked dependency: `libQt6WebEngineCore` already has `libudev.so.1` in `DT_NEEDED` and the systemd library directory in its RUNPATH.

With QtWebEngine 6.11.2, the patched core initializes both libraries, reports GPU IDs `1002:7550` instead of `0:0`, and returns a video track from `getDisplayMedia`. Rebuilt qutebrowser without its PipeWire wrapper path and tested it with that patched core on x86_64-linux.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

AI-assisted investigation and review.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569858
base-commit: 7b33a7d6d68985a385f35959fdaf96c486c8f663
