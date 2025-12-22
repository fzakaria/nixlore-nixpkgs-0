From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: `nova_core` can cause boot loop
Date: Mon, 22 Dec 2025 16:07:06 +0000
Message-ID: <473350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473350
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since kernel 6.18.1 (zen; it was not a problem on 6.18.0), I've started to sometimes see a boot loop. In particular, the GUI doesn't start after this error, and systemd tries it again and again

```
Dec 22 16:49:18 perchun-laptop kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 238
Dec 22 16:49:18 perchun-laptop kernel: NVRM: GPU 0000:01:00.0 is already bound to NovaCore.
Dec 22 16:49:18 perchun-laptop kernel: NVRM: The NVIDIA probe routine was not called for 1 device(s).
Dec 22 16:49:18 perchun-laptop kernel: NVRM: This can occur when another driver was loaded and 
                                       NVRM: obtained ownership of the NVIDIA device(s).
Dec 22 16:49:18 perchun-laptop kernel: NVRM: Try unloading the conflicting kernel module (and/or
                                       NVRM: reconfigure your kernel without the conflicting
                                       NVRM: driver(s)), then try loading the NVIDIA kernel module
                                       NVRM: again.
Dec 22 16:49:18 perchun-laptop kernel: NVRM: No NVIDIA devices probed.
Dec 22 16:49:18 perchun-laptop kernel: nvidia-nvlink: Unregistered Nvlink Core, major device number 238
Dec 22 16:49:18 perchun-laptop (udev-worker)[8512]: nvidia: Process '/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
Dec 22 16:49:18 perchun-laptop (udev-worker)[8512]: nvidia: Process '/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
```

I have solved it by doing `boot.blacklistedKernelModules = [ "nova_core" ]`, so I think it should be a one-line fix [here](https://github.com/NixOS/nixpkgs/blob/7f08d047278a91c242462bb2f2e3a42711979728/nixos/modules/hardware/video/nvidia.nix#L351-L354).

### Steps to reproduce

Cannot reproduce this consistently; however, when it does fail, I need to reboot multiple times so the issue goes away

### System metadata

 - gpu: NVIDIA GeForce RTX 3050 Ti Mobile
 - gpu drivers version: 590.48.01

---

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-zen1, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251222-dev_8f27c09
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/perchun/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/perchun/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/perchun/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/perchun/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nbydnl0xf3kiw7k7j5y77fxqnlr9s70y-lix-2.95.0-pre20251222-dev_8f27c09/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`


### Notify maintainers

I hope @NixOS/cuda-maintainers are the right people to ping

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473350
