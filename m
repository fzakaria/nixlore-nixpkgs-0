From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wemeet: drop wemeet-wayland-screenshare in favor of native screen sharing
Date: Fri, 16 Oct 2026 15:24:51 +0000
Message-ID: <574875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574875
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WeMeet 3.26.10 supports screen sharing on Wayland natively through xdg-desktop-portal and PipeWire. [xuwd1/wemeet-wayland-screenshare](https://github.com/xuwd1/wemeet-wayland-screenshare) was archived on 2025-09-12 with a notice asking users to uninstall it, and preloading its `libhook.so` now results in a black screen when sharing. Screen sharing is only tested on KDE plasma.

Findings from inspecting the 3.26.10.401 binaries:

- The native implementation lives in `bin/modules/screen_share/libscreen_share_module.so`. Its `IsUseXDGDesktopPortal()` is `getenv("WEMEET_XWAYLAND") == "1"`, and nothing else in the package reads that variable. The bundled `wemeetapp.sh` (through `x11-wayland/x11-ext.sh`) exports `WEMEET_XWAYLAND=1` in Wayland sessions, so both wrappers now do the same. The check runs before `wemeet-xwayland` overrides `XDG_SESSION_TYPE`.
- `libpipewire-0.3.so.0` is `dlopen()`ed, not linked. The hook used to pull it into the process; now `pipewire` is on `LD_LIBRARY_PATH` instead.
- `opencv4WithoutCuda` was only on `LD_LIBRARY_PATH` for the hook. Nothing in the package links it, so it is dropped together with the hook derivation.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574875
base-commit: 626845905d3474c5c3b58dcc9f90c533ff7655b5
