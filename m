From: "zenitraM" <zenitraM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop: binary dumps core on desktop lock
Date: Mon, 09 Mar 2026 22:37:05 +0000
Message-ID: <498374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498374
X-GitHub-Login: zenitraM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `bitwarden` binary on the `bitwarden-desktop` package dumps core every time the screen gets locked, causing a delay of a few seconds with high CPU usage until it is responsive again.

The crash seems to be intentional, as per https://github.com/bitwarden/clients/issues/18463#issuecomment-4027151791, Bitwarden crashes in a controlled way the underyling Electron session as a way to clean up memory on lock. How it's worked around is that, on their official wrapper script, core dumps are disabled: https://github.com/bitwarden/clients/blob/fab31619d98187b60a406c846562d67828370a60/apps/desktop/resources/linux-wrapper.sh#L3-L4

However the reason seems to be that this ulimit disable is not present on the wrapper on nixpkgs.

### Steps to reproduce

- Open and setup bitwarden-desktop, to lock on screen lock
- Lock the screen
- Inmediately unlock the screen, a coredump is taken and bitwarden is unresponsive until it completes.

### Expected behaviour

A core dump should not happen and bitwarden should inmediately be responsive on unlock.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/zenitram/.config/nix/nix.conf:/home/zenitram/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/zenitram/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/zenitram/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/zenitram/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/zenitram/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

@amarshall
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
GitHub: https://github.com/NixOS/nixpkgs/issues/498374
