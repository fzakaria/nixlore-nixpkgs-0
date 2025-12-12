From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: other than ubuntu container, all other containers will fail to start when told to utilise nvidia-container-toolkit, and nvidia prime offload does not work in "working" ubuntu container distrobox
Date: Fri, 12 Dec 2025 14:01:38 +0000
Message-ID: <470157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470157
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Currently, creating a distrobox with nvidia-container-toolkit utilised results in a distrobox that fails to start, unless the image used is, as far as I know, specifically ubuntu:latest, in which case it appears to work fine. But even in the resulting ubuntu distrobox, only nvidia-smi specifically will run fine, and all other nvidia related commands will not exist, and nvidia prime offloading does not work at all.

### Steps to reproduce

1. Attempt to create a distrobox with `distrobox create -H -n maya -i almalinux:latest --additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all" --init && distrobox enter maya` or `distrobox create -H -n maya -i archlinux:latest --additional-flags "--device nvidia.com/gpu=all --gpus all" --init && distrobox enter maya`
2. Create a distrobox with `distrobox create -H -n ubuntu -i ubuntu:latest --additional-flags "--device nvidia.com/gpu=all" --init && distrobox enter ubuntu`

### Expected behaviour

A distrobox is set up normally and succesfully, with most nvidia commands present, and nvidia prime offloading or app rendering functional.

### Screenshots

_No response_

### Relevant log output

```console
~ via 🌙 v5.2.4
❯ distrobox create -H -n maya -i almalinux:latest --additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all" --init && distrobox enter maya
Creating 'maya' using image almalinux:latest     [ OK ]
Distrobox 'maya' successfully created.
To enter, run:

distrobox enter maya

Successfully copied 2.56kB to /tmp/maya.os-release
 Error: could not start entrypoint.
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh: symbol lookup error: /lib64/libc.so.6: undefined symbol: __rtld_global_ro_memset_non_temporal_threshold, version GLIBC_PRIVATE

distrobox create -H -n maya -i almalinux:latest --additional-flags "--device n
vidia.com/gpu=all" --init && distrobox enter maya
Creating 'maya' using image almalinux:latest     [ OK ]
Distrobox 'maya' successfully created.
To enter, run:

distrobox enter maya

Successfully copied 2.56kB to /tmp/maya.os-release
Starting container...                            [ OK ]
Installing basic packages...                     Error: An error occurred

distrobox create -H -n ubuntu -i ubuntu:latest --additional-flags "--device nvidia.com/gpu=all" --init && distrobox enter ubuntu
Image ubuntu:latest not found.
Do you want to pull the image now? [Y/n]: Y
latest: Pulling from library/ubuntu
20043066d3d5: Pull complete
Digest: sha256:c35e29c9450151419d9448b0fd75374fec4fff364a27f176fb458d472dfc9e54
Status: Downloaded newer image for ubuntu:latest
docker.io/library/ubuntu:latest
Creating 'ubuntu' using image ubuntu:latest      [ OK ]
Distrobox 'ubuntu' successfully created.
To enter, run:

distrobox enter ubuntu

Successfully copied 2.05kB to /tmp/ubuntu.os-release
Starting container...                            [ OK ]
Installing basic packages...                     [ OK ]
Setting up devpts mounts...                      [ OK ]
Setting up read-only mounts...                   [ OK ]
Setting up read-write mounts...                  [ OK ]
Setting up host's sockets integration...         [ OK ]
Integrating host's themes, icons, fonts...       [ OK ]
Setting up distrobox profile...                  [ OK ]
Setting up sudo...                               [ OK ]
Setting up user groups...                        [ OK ]
Setting up user's group list...                  [ OK ]
Setting up existing user...                      [ OK ]
Ensuring user's access...                        [ OK ]
Setting up init system...                        [ OK ]
Firing up init system...                         [ OK ]

Container Setup Complete!
⚠️  First time user password setup ⚠️
New password:
Retype new password:
passwd: password updated successfully
fish: Unknown command: starship
~/.config/fish/config.fish (line 10):
starship init fish | source
^~~~~~~^
from sourcing file ~/.config/fish/config.fish
        called during startup
Welcome to fish, the friendly interactive shell
📦[ryann@ubuntu ryann]> nvidia-smi
Fri Dec 12 13:55:12 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.105.08             Driver Version: 580.105.08     CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4060 ...    On  |   00000000:01:00.0 Off |                  N/A |
| N/A   45C    P8            588W /   80W |     194MiB /   8188MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
📦[ryann@ubuntu ryann]> nvidia-settings
fish: Unknown command: nvidia-settings

📦[ryann@ubuntu ryann]> sudo apt install vulkan-tools
[sudo] password for ryann:
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following NEW packages will be installed:
  vulkan-tools
0 upgraded, 1 newly installed, 0 to remove and 0 not upgraded.
Need to get 298 kB of archives.
After this operation, 1609 kB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu noble/universe amd64 vulkan-tools amd64 1.3.275.0+dfsg1-1 [298 kB]
Fetched 298 kB in 1s (227 kB/s)
Selecting previously unselected package vulkan-tools.
(Reading database ... 30333 files and directories currently installed.)
Preparing to unpack .../vulkan-tools_1.3.275.0+dfsg1-1_amd64.deb ...
Unpacking vulkan-tools (1.3.275.0+dfsg1-1) ...
Setting up vulkan-tools (1.3.275.0+dfsg1-1) ...
Processing triggers for man-db (2.12.0-4build2) ...
📦[ryann@ubuntu ryann]> __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia vkcube
Selected GPU 0: Intel(R) Graphics (RPL-P), type: IntegratedGpu
^C⏎                                                                                                                                                                              📦[ryann@ubuntu ryann]> sudo apt install nvidia-prime
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following NEW packages will be installed:
  nvidia-prime
0 upgraded, 1 newly installed, 0 to remove and 0 not upgraded.
Need to get 10.4 kB of archives.
After this operation, 50.2 kB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu noble/main amd64 nvidia-prime all 0.8.17.2 [10.4 kB]
Fetched 10.4 kB in 1s (16.4 kB/s)
Selecting previously unselected package nvidia-prime.
(Reading database ... 30341 files and directories currently installed.)
Preparing to unpack .../nvidia-prime_0.8.17.2_all.deb ...
Unpacking nvidia-prime (0.8.17.2) ...
Setting up nvidia-prime (0.8.17.2) ...
📦[ryann@ubuntu ryann]> prime-offload vkcube
/usr/bin/prime-supported: 38: cannot create /var/log/prime-supported.log: Permission denied
/usr/sbin/prime-offload: 29: cannot create /var/log/prime-offload.log: Permission denied
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.69 MiB download, 10.02 MiB unpacked):
  /nix/store/paj6a1lpzp57hz1djm5bs86b7ci221r0-file-5.45
  /nix/store/1kzclixw4c13wxin0b6cij1zykvwp0wb-gnu-config-2024-01-01
  /nix/store/3fmzbq9y4m9nk235il7scmvwn8j9zy3p-gnumake-4.4.1
  /nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux
  /nix/store/l2xk4ac1wx9c95kpp8vymv9r9yn57fvh-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/paj6a1lpzp57hz1djm5bs86b7ci221r0-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/1kzclixw4c13wxin0b6cij1zykvwp0wb-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/3fmzbq9y4m9nk235il7scmvwn8j9zy3p-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l2xk4ac1wx9c95kpp8vymv9r9yn57fvh-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251205.f61125a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source`

❯ fastfetch
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             *@*
          ▜███▙       ▜███▙  ▟███▛             ---------------
           ▜███▙       ▜███▙▟███▛              OS: NixOS 26.05 (Yarara) x86_64
            ▜███▙       ▜██████▛               Host: Katana 15 B13VFK (REV:1.0)
     ▟█████████████████▙ ▜████▛     ▟▙         Kernel: Linux 6.18.0
    ▟███████████████████▙ ▜███▙    ▟██▙        Uptime: 10 hours, 49 mins
           ▄▄▄▄▖           ▜███▙  ▟███▛        Packages: 6424 (nix-system), 5410 (nix-user), 10 (flatpak-system), 83 (flatpak-user)
          ▟███▛             ▜██▛ ▟███▛         Shell: fish 4.2.1
         ▟███▛               ▜▛ ▟███▛          Display (CMN154C): 2560x1440 @ 1.5x in 16", 165 Hz [Built-in]
▟███████████▛                  ▟██████████▙    DE: KDE Plasma
▜██████████▛                  ▟███████████▛    WM: KWin (Wayland)
      ▟███▛ ▟▙               ▟███▛             WM Theme: Breeze
     ▟███▛ ▟██▙             ▟███▛              Theme: Breeze (Dark) [Qt], Breeze-Dark [GTK2], Breeze [GTK3/4]
    ▟███▛  ▜███▙           ▝▀▀▀▀               Icons: Tela-purple-dark [Qt], Tela-purple-dark [GTK2/3/4]
    ▜██▛    ▜███▙ ▜██████████████████▛         Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
     ▜▛     ▟████▙ ▜████████████████▛          Cursor: breeze (24px)
           ▟██████▙       ▜███▙                Terminal: WezTerm 0-unstable-2025-10-14
          ▟███▛▜███▙       ▜███▙               Terminal Font: Courier Prime
         ▟███▛  ▜███▙       ▜███▙              CPU: 13th Gen Intel(R) Core(TM) i7-13620H (16) @ 4.90 GHz
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              GPU 1: NVIDIA GeForce RTX 4060 Max-Q / Mobile [Discrete]
                                               GPU 2: Intel UHD Graphics @ 1.50 GHz [Integrated]
                                               Memory: 9.92 GiB / 15.33 GiB (65%)
                                               Swap: 7.22 GiB / 7.66 GiB (94%)
                                               Disk (/): 433.98 GiB / 650.17 GiB (67%) - btrfs
                                               Disk (/mnt/Lexar_SSD): 549.27 GiB / 953.85 GiB (58%) - btrfs
                                               Local IP (wlo1): 192.168.1.9/24
                                               Battery (BIF0_9): 60% [AC Connected]
                                               Locale: en_*.UTF-8




### Notify maintainers

@AtilaSaraiva @cpcloud @christoph-heiss @ereslibre 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470157
