From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: fails to install if you have multiple system profiles
Date: Mon, 14 Jul 2025 17:49:11 +0000
Message-ID: <425158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425158
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As title says, limine fails to install if you have multiple system profiles (running `nixos-rebuild` with the `-p` option.

### Steps to reproduce

Run `sudo nixos-rebuild boot -p test` on a configuration that has limine enabled

### Expected behaviour

Limine installs

### Screenshots

_No response_

### Relevant log output
```console
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Traceback (most recent call last):
  File "/nix/store/dkqd1xxiindys80fl86pgz1xfb57gg6j-limine-install.py", line 499, in <module>
    main()
    ~~~~^^
  File "/nix/store/dkqd1xxiindys80fl86pgz1xfb57gg6j-limine-install.py", line 488, in main
    install_bootloader()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/dkqd1xxiindys80fl86pgz1xfb57gg6j-limine-install.py", line 321, in install_bootloader
    for (profile, gens) in profiles:
        ^^^^^^^^^^^^^^^
ValueError: too many values to unpack (expected 2)
Failed to install bootloader
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/nynjxhwbnlcmpc77yb86vfxc7j3gxyvf-nixos-system-WinMax2-25.11.20250706.1fd8bad/bin/switch-to-configuration boot' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/toast/.config/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/home/toast/.config/kdedefaults/nix/nix.conf:/nix/store/cm7m328wk06p262wwd0pif06z5k92imp-plasma-workspace-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/y0x9wnjf2cqfkjd24ddmnk294nxxv4df-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/toast/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/toast/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/toast/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/toast/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/toast/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1gdkx2ppnfdi23ik1z6073qn9rradma8-lix-2.94.0-dev-pre20250707-fc3261c/share`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

@JohnRTitor
@lzcunt
@phip1611
@Prince213
@programmerlexi
@surfaceflinger
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425158
