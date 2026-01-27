From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit: polkit 127 fails to authenticate with howdy
Date: Tue, 27 Jan 2026 08:52:03 +0000
Message-ID: <484314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484314
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

polkit authentication dialog failed to authenticate on my system after polkit127  was merged into master https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3798662039

the facial recognize hardware didn't flash led and there was no time to enter password.

### Steps to reproduce

1. find a device with howdy supported hardware
2. configure
```
  services.howdy.enable = true;
  services.howdy.control = "sufficient";
  services.linux-enable-ir-emitter.enable = config.services.howdy.enable;
  security.pam.services.sddm.howdy.enable = false; # we need password to unlock zfs home
  security.pam.services.login.howdy.enable = false; # we need password to unlock zfs home
```
3. use ego -u <user> where ego is a package in nixpkgs that utilize polkit authentication dialog. ego is like sudo with gui apps support. I used a version of ego not in nixpkgs master https://github.com/NixOS/nixpkgs/pull/478036 https://github.com/mio-19/nurpkgs/tree/main/pkgs/ego

### Expected behaviour

the facial recognization hardware would flash led. howdy would scan the face. if howdy fails I would authenticate with my password.

### Screenshots

TODO

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - host os: `Linux 6.18.7-cachyos, NixOS, 26.05 (Yarara), 26.05.20260123.c5296fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/rmrqljy3va1j69swrj0704kqxag8visa-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/33xakj0fspqi6r77cimxr5k2ipz31khv-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/c6sqjqyk2hmwcfyr2bd1ap32pdx63ccq-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jfjg3jxpa1gcf32nnljwm7fmirl16yj4-lix-2.93.3/share`
 - nixpkgs: `/nix/store/8hx8jwa24q6rkzhca9iqy5ckk9rbphi1-source`

### Notify maintainers

howdy @fufexan
polkit @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484314
