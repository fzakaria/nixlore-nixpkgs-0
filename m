From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tlp: causes abnormal rebooting
Date: Wed, 04 Mar 2026 23:58:38 +0000
Message-ID: <496727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496727
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Setting `services.tlp.enable = true` causes the system to reboot abnormally, especially when the laptop is running on battery. I observe this problem since the NixOS 25.11 upgrade.

### Steps to reproduce

To prevent data loss, it is recommended to try to reproduce the problem in a live environment. Even so, one should take caution because I am not sure whether this damages the battery or any other hardware.

Write this to `iso.nix`:
```nix
{ modulesPath, ... }: {
  imports = [ "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix" ];
  services.tlp.enable = true;
}
```
Build the ISO file:
```shell
nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix
```
Write `result/iso/nixos-minimal-*.iso` to a disk and then boot the live OS in it on a battery-powered laptop. To reproduce the problem more reliably, run some simple CPU stress tasks such as `yes > /dev/null`.

### Expected behaviour

The system should run as usual without rebooting on itself.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

You cannot examine logs immediately before the reboot when you are on a live OS because it is not persistent data. After I reproduced this problem in a system with persistent data, I inspected the output of `journalctl -b -1 -e`, but there were no interesting errors. It seems like everything is working fine until being suddenly shut off.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260225.1267bb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulysses/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulysses/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ulysses/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulysses/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulysses/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - nixpkgs: `/nix/store/2fmdx1a2b9hkss7i43az0xfslhkd7hm4-source`

### Notify maintainers

@lovesegfault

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496727
