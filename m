From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Tue, 15 Sep 2026 22:24:35 +0000
Message-ID: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces the [Rhine](https://codeberg.org/Sivecano/rhine/src/branch/main/build.zig) window manager for the [river](https://codeberg.org/river/river) wayland compositor. It also introduces a input management tool called river-channel which helps rhine manage input devices.

River has recently taken a new direction by removing wm logic and merely allowing itself to act as a generic wayland compositor, thus reducing the barrier to entry for hobby window managers. So long as the wm in question implements a generic set of protocols that river provides as the base compositor.

Rhine is one such window manager, and I've gotten it to build and run using nix.

In order to get rhine to work, you must enter a nix environment where, minimally, river, rhine and foot (for the minimal configuration that rhine provides) are present. `nix-shell -p river rhine foot` is a good start.

Next, you must have an init script located either at `$XDG_CONFIG_HOME/river/init` or `~/.config/river/init`. River calls this file to launch any long running programs. Rhine should be executed from this script.
``` bash
# ~/.confg/river/init
# this is all you need to launch rhine using river
exec rhine
```
This file should be a simple executable (`chmod +x`). Bash is the assumed interpreter, so you can avoid using any shebangs and merely write out the above script.

With  all of this in place, you can call `river` and launch the session from a tty or a terminal emulator or at login using something like this in your  bash profile
``` bash
if [ -z "$WAYLAND_DISPLAY" ] && [ $(tty) = "/dev/tty1" ]; then
  exec river
fi
```
This is what river recommends doing in their [wiki](https://codeberg.org/river/wiki), but I'm sure there's a more nix-forward way of doing this.

Regardless, this is all sufficient to get both the compositor and the wm to launch, and it is suitable for testing.

Rhine expects a `.rh` config file located at `$XDG_CONFIG_HOME/river/config.rh` or `~/.config/river/config.rh`. If one is not available, it falls back to a minimal config. In the minimal, you can launch foot using alt+enter. This is probably the easiest way to get started with rhine.

The rhine repo README does a pretty good job explaining the allowed values. There are currently no manpages for rhine, though I think it would benefit from having some.

AI was not used in the creation of this PR nor in testing, reviewing, or building this preamble :P

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563730
base-commit: 90c4a04b157712daa992582278b434f0cbf69476
