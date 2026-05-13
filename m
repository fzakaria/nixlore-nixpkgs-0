From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: stops unit on update that isn't directly linked
Date: Wed, 13 May 2026 08:21:27 +0000
Message-ID: <519691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519691
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Recently when switching to a new generation systemd units that aren't directly started by a dependency but a separate program instead get stopped. (In my case my window manager which is started as a systemd unit by sddm gets stopped).

### Steps to reproduce

1. have a window manager (like niri) be started by sddm
2. have said WMs unit be updated
3. run a nixos-rebuild-switch
4. switch-to-configuration-ng will stop that unit

### Expected behaviour

Units without explicit X-Restart/Reload etc are untouched unless they are completely removed instead of just having been updated

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think this might be a regression of https://github.com/NixOS/nixpkgs/pull/507588 but i have not verified that yet

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/zimward/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/zimward/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/zimward/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/zimward/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w4h7bmb9w6igc7zh13qbdj7gs4didlb7-lix-2.94.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source

### Notify maintainers

@jmbaur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519691
