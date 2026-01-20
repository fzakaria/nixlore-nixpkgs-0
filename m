From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: ssh-agent doesn't work
Date: Tue, 20 Jan 2026 15:38:49 +0000
Message-ID: <481984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481984
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When `services.desktopManager.cosmic` is enabled `SSH_AUTH_SOCK` is set to `/run/user/<UID>/keyring/ssh` even though not such file exists.

### Steps to reproduce

Start cosmic desktop

Make sure your ssh key is encrypted

Use ssh command e.g `ssh git@github.com`

You will get prompted for the passphrase in the command line rather through gnome keyring.

    Enter passphrase for key '/home/<user>/.ssh/id_ed25519':

### Expected behaviour

SSH auth is handled by agent

### Screenshots

https://github.com/user-attachments/assets/2f68ca22-8ae6-45b4-9958-55bd4ff9d350

### Relevant log output
```console

```
### Additional context

I think `SSH_AUTH_SOCK` is set in https://github.com/pop-os/cosmic-session/blame/master/data/start-cosmic

I wasn't able to override `SSH_AUTH_SOCK` in `environment.extraInit`.

The cosmic desktop NixOS module default enables gnome-keyring, so I assume this is supposed to work without extra steps https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/desktop-managers/cosmic.nix#L172

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260118.77ef7a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jakob/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jakob/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jakob/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jakob/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jakob/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8qngi4l8i4m5zc12r8gr5qchzckf81d9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source`

### Notify maintainers

@NixOS/cosmic

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481984
