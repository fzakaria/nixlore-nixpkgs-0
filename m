From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/niri: pin defaultSession so GDM 50 stops bouncing to gnome-session
Date: Fri, 05 Jun 2026 18:10:00 +0000
Message-ID: <528521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528521
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

GDM 50 falls back to launching `gnome-session` as the user session command when both:

- the user's AccountsService record at `/var/lib/AccountsService/users/$USER` has `Session=` empty, and
- `services.displayManager.defaultSession` is unset.

On a Niri-only machine `gnome-session` isn't installed, so the spawn fails with ENOENT:

```
gdm-wayland-session[…]: Gdm: could not start session: Failed to execute child process "gnome-session" (No such file or directory)
gdm-wayland-session[…]: Unable to run session
```

and the user gets bounced straight back to the greeter, creating a login loop, easy to hit on a fresh install or whenever the AccountsService record gets reset.

GDM 49 hit the same fallback path, but the gnome-session binary happened to be reachable so the greeter survived, and the user's first session pick from the picker got stashed in AccountsService. Subsequent logins read that field and worked. The tighter environment in GDM 50 broke that accidental save.

This patch sets `services.displayManager.defaultSession = lib.mkDefault "niri"` inside the niri module. A Niri-only install now boots straight into the compositor; users running multiple session packages can still override.

Related: #523332

## Things done

- Built locally on `release-26.05` with this change applied to the equivalent place in the release-branch module — boots cleanly into Niri from GDM 50 without any AccountsService manipulation.
- [x] Built on platform(s)
  - [x] x86_64-linux
- [ ] For non-Linux: built on platform(s)
- [ ] Tested, as applicable:
  - [ ] NixOS test(s)
  - [x] manual: GDM 50 + niri only, fresh AccountsService record (`Session=`)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] 26.05 Release Notes (or backporting 25.05 and 25.11 Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking (n/a — this is a default that users can override)
  - [x] (Module updates) Added a release notes entry if the change is significant (n/a — the option already exists, this just sets a sensible default)
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module (n/a)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Backport considerations

Worth backporting to release-26.05 — the regression hits users on the current release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528521
base-commit: aac7828a486522a894e6895ac65495a2807b6848
