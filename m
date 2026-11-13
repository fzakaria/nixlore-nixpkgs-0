From: "JonnyDeates" <JonnyDeates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] space-wallpaper: init at 0.1.1
Date: Fri, 13 Nov 2026 22:45:52 +0000
Message-ID: <587871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587871
X-GitHub-Login: JonnyDeates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [space-wallpaper](https://github.com/JonnyDeates/nix-space-wallpaper), an animated space
wallpaper for Wayland compositors with layer-shell support. It is a GLSL shader drawn by `shaderbg`
on each monitor: a slowly drifting starfield and background sky, with a new scene every half hour
(black hole, gas giant, moonscape, nebulae, meteor shower, ...). The package provides:

- `space-wallpaper-launch <output>`: runs the wallpaper on one output (meant for a systemd user
  unit). Each scene runs as its own `shaderbg` process with only that scene compiled in, which keeps
  the GPU driver's shader compile to a few seconds.
- `space-wallpaper-preview <scene|sky> [output] [seconds] [seed]`: shows one scene on demand.
- `space-wallpaper-toggle`: starts/stops `space-wallpaper.target`.
- `space-wallpaper-pauser`: Hyprland only (`withPauser ? true`); freezes a monitor's wallpaper while
  a window is open on it.

It also ships systemd user units in `lib/systemd/user` (`space-wallpaper@.service` per output,
`space-wallpaper.target`, `space-wallpaper-pauser.service`), so it works without any module:
`systemd.packages = [ pkgs.space-wallpaper ];` on NixOS, or link the units and run
`systemctl --user enable --now space-wallpaper@DP-1.service`.

Settings (`fps`, `scenePeriod`, `plainSkyShare`, `previewOutput`, `withPauser`) are package
arguments for `.override`. A Home Manager module that sets them will follow in home-manager once this
is in.

It builds `shaderbg` with two small patches from the source repository: rendering at the output's
scale on HiDPI outputs (upstream renders at the logical size, so a 2x output gets an upscaled,
blurry shader), and a `SHADERBG_EPOCH` environment variable so several shaderbg processes share one
clock.

I'm the author of the package and add myself as maintainer.

Assisted-by: Claude Code (Claude Opus 5.5), reviewed by @JonnyDeates

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested on Hyprland with three monitors (one a 4K output at scale 2): the launcher under systemd user
units across scene swaps, the preview for each scene, the toggle, and the pauser.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587871
base-commit: 244a318e93b7f24b1336de548c0f5406b7993664
