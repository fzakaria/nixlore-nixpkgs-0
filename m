From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Fri, 07 Nov 2025 17:23:53 +0000
Message-ID: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Waydroid fails to start on the latest nixpkgs unstable. Attempted waydroid session stop and start, sudo waydroid container stop and start. Waydroid was definitely working on previous versions of nixos. If relevant at all , I changed the docker data root to a secondary disk in my nixos configuration.

### Steps to reproduce

1. Enable waydroid module from latest version of nixpkgs unstable
2. attempt to start waydroid

### Expected behaviour

Waydroid starts normally and boots into android window

### Screenshots

_No response_

### Relevant log output

```console
waydroid session start
[01:20:18] RuntimeError: Command failed: % /nix/store/n6p61da5q27rb4k8f22m90lv3249mr5s-waydroid-1.5.4/lib/waydroid/data/scripts/waydroid-net.sh start

nix_configs on  main
❯ waydroid show-full-ui
[01:20:26] Starting waydroid session
[01:20:26] RuntimeError: Command failed: % /nix/store/n6p61da5q27rb4k8f22m90lv3249mr5s-waydroid-1.5.4/lib/waydroid/data/scripts/waydroid-net.sh start

nix_configs on  main
❯ sudo waydroid shell -- ip addr show eth0
[01:20:30] WayDroid container is STOPPED

nix_configs on  main
❯ sudo waydroid container stop

nix_configs on  main
❯ sudo waydroid container start
ERROR: WayDroid container service is already running

nix_configs on  main
❯ sudo /

thread 'main' panicked at src/exec/use_pty/monitor.rs:283:45:
internal error: entered unreachable code
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
sudo-rs: cannot execute '/': Permission denied (os error 13)

nix_configs on  main
❯ sudo /nix/store/n6p61da5q27rb4k8f22m90lv3249mr5s-waydroid-1.5.4/lib/waydroid/data/scripts/waydroid-net.sh start
vnic is waydroid0
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
Failed to setup waydroid-net.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `nat': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.7
iptables v1.8.11 (legacy): can't initialize iptables table `mangle': Table does not exist (do you need to insmod?)
Perhaps iptables or your kernel needs to be upgraded.
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`

fastfetch
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             *@*
          ▜███▙       ▜███▙  ▟███▛             ---------------
           ▜███▙       ▜███▙▟███▛              OS: NixOS 25.11 (Xantusia) x86_64
            ▜███▙       ▜██████▛               Host: Katana 15 B13VFK (REV:1.0)
     ▟█████████████████▙ ▜████▛     ▟▙         Kernel: Linux 6.17.7
    ▟███████████████████▙ ▜███▙    ▟██▙        Uptime: 1 hour, 17 mins
           ▄▄▄▄▖           ▜███▙  ▟███▛        Packages: 6401 (nix-system), 540)
          ▟███▛             ▜██▛ ▟███▛         Shell: fish 4.1.2
         ▟███▛               ▜▛ ▟███▛          Display (CMN154C): 2560x1440 @ 1]
▟███████████▛                  ▟██████████▙    DE: KDE Plasma
▜██████████▛                  ▟███████████▛    WM: KWin (Wayland)
      ▟███▛ ▟▙               ▟███▛             WM Theme: Breeze
     ▟███▛ ▟██▙             ▟███▛              Theme: Breeze (Dark) [Qt], Breez]
    ▟███▛  ▜███▙           ▝▀▀▀▀               Icons: Tela-purple-dark [Qt], Te]
    ▜██▛    ▜███▙ ▜██████████████████▛         Font: Noto Sans (10pt) [Qt], Not]
     ▜▛     ▟████▙ ▜████████████████▛          Cursor: breeze (24px)
           ▟██████▙       ▜███▙                Terminal: WezTerm 0-unstable-2024
          ▟███▛▜███▙       ▜███▙               Terminal Font: Courier Prime
         ▟███▛  ▜███▙       ▜███▙              CPU: 13th Gen Intel(R) Core(TM) z
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              GPU 1: NVIDIA GeForce RTX 4060 M]
                                               GPU 2: Intel UHD Graphics @ 1.50]
                                               Memory: 7.85 GiB / 15.33 GiB (51)
                                               Swap: 1.79 GiB / 7.66 GiB (23%)
                                               Disk (/): 419.08 GiB / 650.17 Gis
                                               Disk (/mnt/*): 563.72 Gis
                                               Local IP (wlo1): 192.168.1.9/24
                                               Battery (BIF0_9): 50% [AC Connec]
                                               Locale: en_SG.UTF-8




### Notify maintainers

@Bot-wxt1221 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459520
