From: "devmobasa" <devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wayscriber: 0.9.21 -> 0.9.29, add devmobasa as maintainer
Date: Tue, 03 Nov 2026 18:29:42 +0000
Message-ID: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Wayscriber from 0.9.21 to 0.9.29.

[Release notes](https://github.com/devmobasa/wayscriber/releases/tag/v0.9.29).

Required build changes:

- Since 0.9.22, the default `toolbar-gtk` feature requires GTK4 and gtk4-layer-shell. Add these dependencies, Cairo, Wayland, and `wrapGAppsHook4`.
- The nixpkgs-update bot's attempts to update from 0.9.21 to 0.9.28 failed on the rustc 1.99.1 requirement. Version 0.9.29 lowers `rust-version` to 1.99.0, matching nixpkgs master.
- Version 0.9.29 fixes relaunches rejecting `.wayscriber-wrapped`, the binary name created by GApps wrapping.

The release includes [upstream PR #433](https://github.com/devmobasa/wayscriber/pull/433), which fixes [issue #432](https://github.com/devmobasa/wayscriber/issues/432).

Both `src.hash` and `cargoHash` were set with `nix-update --version 0.9.29 wayscriber`.

The recipe also installs the desktop entry, icons, systemd user unit, and `config.example.toml`. The unit uses Nix paths for its shell and binary. Its PATH includes grim, slurp, and wl-clipboard. The changelog URL now uses `v`-prefixed tags.

Set `doCheck = false`, documenting the suite's requirements: Poppler, dbus-daemon, setsid, installed fonts, and serial execution.

Add `devmobasa`, the upstream maintainer, to the maintainer list and the package's maintainers. Keep `leiserfg`.

Validation against the released source:

- `nix-build ci -A fmt.check` and `nix-build lib/tests/maintainers.nix` pass.
- `nix-build -A wayscriber` succeeds on x86_64-linux with the sandbox enabled. `./result/bin/wayscriber --version` prints `wayscriber 0.9.29`. `result/bin` contains only `wayscriber` (the GApps wrapper) and `.wayscriber-wrapped`.
- In a NixOS VM built from this checkout, the package was added through `environment.systemPackages` and `systemd.packages`. `wayscriber --version` runs, and the desktop entry and icons are installed.
- The user unit loads, and `systemctl --user enable wayscriber.service` works.
- Under headless Sway in the VM, `wayscriber --active` starts the overlay. `wayscriber --daemon` shows it on SIGUSR1.

The VM checks were manual, separate from `passthru.tests` and `nixos/tests`.

aarch64-linux remains untested. The package is Linux-only, so aarch64-darwin was not tested. `nixpkgs-review pr 582779` built `wayscriber` on x86_64-linux at f6c07823b.

The recipe changes, commits, and validation were prepared with Claude Code (`claude-opus-5-5`). All commits carry `Assisted-by:` trailers.

This PR title and body were drafted with Codex CLI (`gpt-6.1-sol`).

I am devmobasa, the upstream maintainer. I reviewed the changes and this text before submission. I take responsibility for the contribution and answer review questions personally.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582779
base-commit: 8e258788b3d81436738feb2410e45aa63b64408e
