From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.pt2-clone
Date: Tue, 20 Jan 2026 14:10:53 +0000
Message-ID: <481959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481959
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build `nixosTests.pt2-clone`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319532122

### Relevant log output
```console
machine: Last chance to match ProTracker on the window list, which currently contains: zenity, IceDock, IceTopWin, Frame, Container, Error, IceBottom, IceWM 3.8.2 (Linux/x86_64)
!!! Traceback (most recent call last):
!!!   File "<string>", line 7, in <module>
!!!     machine.wait_for_window(r"ProTracker")
!!! 
!!! RequestedAssertionFailed: action timed out after 901.03 seconds (timeout=900)
```
### Additional context

Instead of ProTracker, a zenity window is opened saying that there's no available audio device.

https://github.com/user-attachments/assets/461c8bc3-8af8-46b4-b3f7-9208b19146c1

Clicking OK or dismissing this dialogue doesn't lead to a ProTracker window either. It seems like there needs to be some dummy audio setup in the VM.

This has been borked for more than a year, since 2024-09-06: https://hydra.nixos.org/build/271668162

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 25.11 (Xantusia), 25.11.4137.72ac591e7370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/dhcdr1y1ddf6bply6g310p0xvlak7x8z-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf:/nix/store/dhcdr1y1ddf6bply6g310p0xvlak7x8z-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hpy2frfbn8azc3819gy889pfxfblvicq-lix-2.94.0/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@fgaz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481959
