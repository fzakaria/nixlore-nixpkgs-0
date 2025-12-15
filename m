From: "nixith" <nixith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: systemd-vmspawn requires OVMF files to function
Date: Mon, 15 Dec 2025 23:13:15 +0000
Message-ID: <471178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471178
X-GitHub-Login: nixith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

systemd-vmspawn currently does not function by default under nixos. It needs OVMF files, which are not provided to systemd-vmspawn. QEMU, however, does have them. Under `"${pkgs.qemu}/share/qemu/firmware`. 

### Steps to reproduce

1`. run `systemd-vmspawn`. No image or extra arguments is needed to reproduce this behavior. For clarity, this is the same issue even when specifying an image to run with

### Expected behaviour

systemd-vmspawn should run out of the box, or perhaps with an option enabled.

### Screenshots

_No response_

### Relevant log output

```console
░ Spawning VM tmp on /tmp.
░ Press Ctrl-] three times within 1s to kill VM.
Failed to find OVMF config: No such file or directory
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-zen1, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/alice/.config/nix/nix.conf:/nix/store/d4nkr5pq65n87ynk1hkfdyqis8drk8hm-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/alice/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/alice/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/alice/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alice/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`

### Notify maintainers

@flokli @ElvishJerricco @LordGrimmauld @aanderse @arianvp 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471178
