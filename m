From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/etc/etc: Specified symlinks not put in /etc bindmount
Date: Tue, 31 Mar 2026 21:59:14 +0000
Message-ID: <505475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505475
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Adding a symlink to the bindmount etc via `environment.etc` does not result in that symlink being added to `/etc`, but it is in `/run/current-system/etc`

### Steps to reproduce

1. Add a symlink to `/etc`, for example
```nix
  environment.etc = {
    "nixos/nixpkgs".source = builtins.storePath pkgs.path;
  };
```
2. Have `system.etc.overlay.enable = true;`
3. Rebuild
4. Check `/etc/nixos`
5. Symlink does not exist
6. Check `/run/current-system/etc/nixos`
7. Symlink does exist

### Expected behaviour

The symlink should exist

### Screenshots

https://github.com/user-attachments/assets/2ce8325d-d4d9-4cc3-a0ae-fa2a65294f46

https://github.com/user-attachments/assets/e2fed814-dd23-4d2e-80f3-7f130438f185

### Relevant log output
```console

```
### Additional context

https://github.com/RossSmyth/nixos/blob/42c0d5783f5048601b969e5ce7a6a484ccdb3796/nixos/bootloader.nix#L19

https://github.com/RossSmyth/nixos/blob/42c0d5783f5048601b969e5ce7a6a484ccdb3796/nixos/nix.nix#L35-L38

Saw this issue on both of my native nixos computers.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05pre969196.46db2e09e1d3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lrzia01mmzysk2v63982xismdly8ri5i-lix-2.96.0-pre-20260317_96db7c79cf2a/share`
 - nixpkgs: `not found`

### Notify maintainers

@nikstur @r-vdp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505475
