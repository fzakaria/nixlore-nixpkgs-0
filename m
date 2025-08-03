From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: random moments where screen gets locked
Date: Sun, 03 Aug 2025 19:17:53 +0000
Message-ID: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After some minutes the lock-screen pops up even after unlocking it which is getting annoying.

### Steps to reproduce

This is in my dotfiles:
```nix
{ pkgs, ... }:
{
  config = {
    users.users.main.packages = with pkgs; [
      wl-clipboard
    ];

    services = {
      desktopManager.cosmic.enable = true;
      displayManager.cosmic-greeter.enable = true;
    };
  };
}
```
Now just simply start using cosmic.

### Expected behaviour

The lock-screen doesn't pop up randomly

### Screenshots

_No response_

### Relevant log output

```console
cosmic-greeter[27351]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
```

### Additional context

Everytime the lock screen popped up I saw the given log output with `journalctl -e`. So I think that has something to do with it?
Also I tried to find some other clues in the source code but I can't really find the place where it happens.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250726.13e8d35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tornax/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tornax/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/tornax/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tornax/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tornax/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4f9qb2n517wwvi6mf7gi0lxfk9jgvvkx-lix-2.91.3/share`
 - nixpkgs: `/nix/store/vjk8x60zj28wj5n07276s0cj7594bncn-source`


### Notify maintainers

@NixOS/cosmic 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430719
