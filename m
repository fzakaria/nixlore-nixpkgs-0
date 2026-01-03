From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCad: Error loading global library symbols
Date: Sat, 03 Jan 2026 19:31:17 +0000
Message-ID: <476677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476677
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

There seems to be a mismatch between the internal global library representation and the actual library repository installed.
In [this symbol library commit](https://gitlab.com/kicad/libraries/kicad-symbols/-/commit/32ea689e7960495b96196880f13f0298b4a3258a) the symbol library for WCH MCUs has been merged. After installing the new merged library is present, but kicad is still looking for the old library files. I'm not sure if this is an upstream issue, but considering the packaging done for nixos I thought I'd start here.
```
Errors loading symbols:
Error loading symbol library MCU_WCH_CH32V2.
Library file '/nix/store/1mq5q38kxqdcgljl5i351c7dq4fbz7vs-kicad-symbols-e92aabf81d/share/kicad/symbols/MCU_WCH_CH32V2.kicad_sym' not found.
Error loading symbol library MCU_WCH_CH32V0.
Library file '/nix/store/1mq5q38kxqdcgljl5i351c7dq4fbz7vs-kicad-symbols-e92aabf81d/share/kicad/symbols/MCU_WCH_CH32V0.kicad_sym' not found.
Error loading symbol library MCU_WCH_CH32V3.
Library file '/nix/store/1mq5q38kxqdcgljl5i351c7dq4fbz7vs-kicad-symbols-e92aabf81d/share/kicad/symbols/MCU_WCH_CH32V3.kicad_sym' not found.
Error loading symbol library MCU_WCH_CH32X0.
Library file '/nix/store/1mq5q38kxqdcgljl5i351c7dq4fbz7vs-kicad-symbols-e92aabf81d/share/kicad/symbols/MCU_WCH_CH32X0.kicad_sym' not found.
```
### Steps to reproduce

open kicad, start a new project and add a symbol

### Expected behaviour

global libraries to load properly

### Screenshots

https://github.com/user-attachments/assets/dfb88923-2de7-4ce2-ad0c-076e4c38bf9f

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05pre921484.fb7944c166a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/ldnrclg8c4m8iggkm0qcfhg21bjrh26i-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/pghc4b78i4wxncxgb4kya393z8hm9ih1-lix-2.94.0/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@korken89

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476677
