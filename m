From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-comp: Xwayland cursor size not applied, xrdb missing from PATH
Date: Sun, 20 Sep 2026 04:09:59 +0000
Message-ID: <565127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565127
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`cosmic-comp` sets the cursor theme and size for X11 clients by spawning `xrdb -merge` on the Xwayland display (`src/xwayland.rs`, added upstream in pop-os/cosmic-comp#1976). The nixpkgs package does not put `xrdb` on the compositor's `PATH`, so at Xwayland start cosmic-comp logs

```
`xrdb` not found, cannot update Xresources.
```

and no `Xcursor.size` / `Xcursor.theme` resource is ever set (`xrdb -query` against the Xwayland display returns nothing). X11 clients that use libXcursor (Steam, Wine/Proton games, Electron apps under Xwayland) then fall back to libXcursor's screen-derived default size, which on a 1440p output is ~32–48 px instead of the compositor's 24 px — visibly oversized cursors whenever an X11 client sets its own cursor.

The stock package is affected: the `cosmic-comp-1.8.0` output served from cache.nixos.org has no `PATH` entry in its wrapper script and no `xrdb` anywhere in `nix-store -qR`. Pop!_OS only avoids this because `x11-xserver-utils` is installed by its desktop meta-package (cosmic-comp's own `debian/control` does not declare it either); the `nixos-cosmic` flake's package has the same gap.

### Steps to reproduce

1. NixOS unstable with `services.desktopManager.cosmic.enable = true;` and `services.displayManager.cosmic-greeter.enable = true;` (Xwayland enabled, the default).
2. Log in to COSMIC and start any X11 client, e.g. Steam.
3. `journalctl --user -b | grep xrdb`
4. `DISPLAY=:1 nix-shell -p xrdb --run "xrdb -query"` (use the display number Xwayland was started on; `ps -C Xwayland -o args` shows it).
5. Hover parts of the Steam UI that set their own cursor (links, resize edges), or open a Wine/Proton game menu, and compare the cursor size with the compositor's cursor over a Wayland window.

### Expected behaviour

No `xrdb not found` warning; `xrdb -query` shows `Xcursor.size` and `Xcursor.theme` matching the compositor; X11 clients' cursors are the same size as the compositor's.

### Screenshots

_No response_

### Relevant log output

```console
Sep 20 10:30:37.529390 mordred cosmic-comp[2140]: `xrdb` not found, cannot update Xresources.
Sep 20 10:30:37.540901 mordred cosmic-comp[2140]: `xrdb` not found, cannot update Xresources.
```

### Additional context

Cause: `pkgs/by-name/co/cosmic-comp/package.nix` wraps the binary via `libcosmicAppHook` but adds nothing to `PATH`. The same class of fix was merged for `cosmic-greeter` in #448844 (`--prefix PATH : ${lib.makeBinPath [ cosmic-randr ]}` in `preFixup`); `megasync` does the same for `xrdb`. I intend to open a PR adding `xrdb` to the wrapper's `PATH`.

Related, not duplicate: #437281 (Steam cursor theme not passed through via `programs.steam` — a different mechanism).

Verified on cosmic-comp 1.8.0: with `xrdb` on the wrapper's `PATH` the warning is gone and `xrdb -query` on the Xwayland display shows `Xcursor.size`/`Xcursor.theme`; without it (stock `cosmic-comp-1.8.0` from the binary cache: no `PATH` entry in the wrapper, no `xrdb` in the closure) the warning and the oversized cursors reproduce.

Automation disclosure: this report was drafted with Claude Code (Claude Opus 5) from my own logs and reviewed by me.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260916.b1b8759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source`

### Notify maintainers

@NixOS/cosmic

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565127
