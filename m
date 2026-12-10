From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lomiri.lomiri: No inputs recognised until switching ttys
Date: Thu, 10 Dec 2026 23:03:43 +0000
Message-ID: <600544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600544
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/commit/721887edc010e7dfefb22c5f38a13fa40ffb031a

I was hoping that this was just limited to the (already not supported by upstream) VM configuration, but now that 26.11 carries this change and I can dogfood it (I should find some spare device to do NixOS unstable testing on…), I'm also running into this on the Lomiri greeter.

https://github.com/NixOS/nixpkgs/blob/b00af9b244b853add69ffe8c24a14bb7641d6929/nixos/tests/lomiri.nix#L205-L213

The image is not stuck (clock still updates), but no inputs get recognised (neither mouse nor keyboard) until the tty is switched away & back to the greeter/session (at which point inputs are re-initialised).

### Steps to reproduce

1. Set up Lomiri to be your graphical greeter, or an available desktop environment.
  see **Minimal reproducer** for the former
2. Boot into either the greeter or the full desktop environment.
3. Observe that neither keyboard inputs nor mouse inputs work. They will only start to work when switching to a different tty and back.

### Minimal reproducer

```nix
# do not demand of me to be running flakes. flakes must be phased out IMO.

# configuration snippet for Lomiri as DE

{
  services.desktopManager.lomiri.enable = true;
}

# configuration for Lomiri as a graphical greeter

{
  services.xserver.displayManager.lightdm = {
    enable = true;
    greeters = {
      lomiri.enable = true;
    };
  };
}
```

### Expected behaviour

Keyboard and mouse inputs should work without further fiddling.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/8i3fm0w5dflbk6p8lkly16d4a3z5inhb-gnome-settings-daemon-51.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ii0lk8zs0fglgj2vmv3g0yl0cvmay6a6-lix-2.95.4/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-26.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@OPNA2608 (me)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600544
