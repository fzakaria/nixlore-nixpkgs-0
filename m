From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qmake: Searches for qmlcachegen in the wrong directory
Date: Tue, 03 Feb 2026 19:04:03 +0000
Message-ID: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using qmake with qt6, it seems to search for qmlcachegen in the incorrect directory. There is at least one hack in Nixpkgs because of this, and I also observed this.
https://github.com/NixOS/nixpkgs/blob/41965737c1797c1d83cfb0b644ed0840a6220bd1/pkgs/tools/networking/bitmask-vpn/default.nix#L140-L144

### Steps to reproduce

Unsure the exact steps, but it seems it may require enabling `qtquickcompiler` with QT6.

1. Build a QT6 project with qmake
2. Enable qtquickcompiler
3. See output

### Expected behaviour

It finds qmlcachegen

### Screenshots

_No response_

### Relevant log output

```console
...
make[1]: *** No rule to make target '/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/libexec/qmlcachegen', needed by 'main_qml.cpp'.  Stop.
...
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3rn6biqaz1j1pa3430b79ly2kvf79h5p-lix-2.95.0-pre-20260103_d387c9113c73/share`
 - nixpkgs: `/nix/store/d73asqiyrdzcchk6dzw9aq134dlp1yzm-source`

### Notify maintainers

@NickCao @LunNova @outfoxxed 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486645
