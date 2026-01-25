From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xf86-video-amdgpu: undefined symbol: glamor_egl_init_textured_pixmap
Date: Sun, 25 Jan 2026 09:02:40 +0000
Message-ID: <483585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483585
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Just updated to the latest unstable and lost X entirely due to a missing symbol in this package.

### Steps to reproduce

1. Upgrade working system to latest unstable using xorg/amdgpu.
2. display-manager.service fails to start.

### Expected behaviour

xorg should work

### Screenshots

_No response_

### Relevant log output
```console
[    19.027]
X.Org X Server 1.21.1.21
X Protocol Version 11, Revision 0
[    19.027] Current Operating System: Linux caladan.bitgnome.net 6.18.7 #1-NixOS SMP PREEMPT_DYNAMIC Fri Jan 23 10:21:37 UTC 2026 x86_64
[    19.027] Kernel command line: initrd=\EFI\nixos\zslziyv5zb5jm72pjkmgq39k6jzcc7yi-initrd-linux-6.18.7-initrd.efi init=/nix/store/a9hyrd5sdggzy94ldbc056nyxc1ggnq7-nixos-system-caladan-26.05.20260123.c5296fd/init nohibernate loglevel=4 amdgpu.ppfeaturemask=0xfffd7fff lsm=landlock,yama,bpf
[    19.027]
[    19.027] Current version of pixman: 0.46.4
[    19.027]    Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
[    19.027] Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[    19.027] (++) Log file: "/var/log/X.0.log", Time: Sun Jan 25 00:45:40 2026
[    19.028] (++) Using config file: "/nix/store/ba96v3f7jglh188lv1lma41fc47ggk82-xserver.conf"
[    19.028] (==) Using config directory: "/etc/X11/xorg.conf.d"
[    19.028] (==) Using system config directory "/nix/store/4ip8dc15r758m8yc30bycq0vxj8ic6yg-xorg-server-21.1.21/share/X11/xorg.conf.d"
[    19.028] (==) ServerLayout "Layout[all]"
[    19.028] (**) |-->Screen "Screen-amdgpu[0]" (0)
[    19.028] (**) |   |-->Monitor "<default monitor>"
[    19.028] (**) |   |-->Device "Device-amdgpu[0]"
[    19.028] (==) No monitor specified for screen "Screen-amdgpu[0]".
        Using a default monitor configuration.
[    19.028] (**) Option "DontZap" "on"
[    19.028] (**) Option "AllowMouseOpenFail" "on"
[    19.028] (**) Allowing byte-swapped clients
[    19.028] (==) Automatically adding devices
[    19.028] (==) Automatically enabling devices
[    19.028] (==) Automatically adding GPU devices
[    19.028] (==) Automatically binding GPU devices
[    19.028] (==) Max clients allowed: 256, resource mask: 0x1fffff
[    19.028] (WW) The directory "/nix/store/w731b6bsz7l4n18rs1y1ccl7grax2lv2-font-util-1.4.1/share/fonts/X11/misc" does not exist.
[    19.028]    Entry deleted from font path.
[    19.028] (WW) The directory "/nix/store/w731b6bsz7l4n18rs1y1ccl7grax2lv2-font-util-1.4.1/share/fonts/X11/TTF" does not exist.
[    19.028]    Entry deleted from font path.
[    19.028] (WW) The directory "/nix/store/w731b6bsz7l4n18rs1y1ccl7grax2lv2-font-util-1.4.1/share/fonts/X11/OTF" does not exist.
[    19.028]    Entry deleted from font path.
[    19.028] (WW) The directory "/nix/store/w731b6bsz7l4n18rs1y1ccl7grax2lv2-font-util-1.4.1/share/fonts/X11/Type1" does not exist.
[    19.028]    Entry deleted from font path.
[    19.028] (WW) The directory "/nix/store/w731b6bsz7l4n18rs1y1ccl7grax2lv2-font-util-1.4.1/share/fonts/X11/100dpi" does not exist.
[    19.028]    Entry deleted from font path.
[    19.028] (WW) The directory "/nix/store/w731b6bsz7l4n18rs1y1ccl7grax2lv2-font-util-1.4.1/share/fonts/X11/75dpi" does not exist.
[    19.028]    Entry deleted from font path.
[    19.028] (**) FontPath set to:
        /nix/store/l9pi3ngi6sx1qhnf26b4mh3lrygcc6s2-font-cursor-misc-1.0.4/share/fonts/X11/misc,
        /nix/store/rwqvaw4kg9rb7hwcaf6873f3laijd1hi-font-misc-misc-1.1.3/share/fonts/X11/misc,
        /nix/store/p51jnkahpl0aviv1il84qmvrhzjhfgrw-unifont-16.0.03/share/fonts,
        /nix/store/1x0pi2yiiw1xiq6406jjghy72010x7a9-font-adobe-100dpi-1.0.4/share/fonts/X11/100dpi,
        /nix/store/jh304r9is98s8zi1qbwfpn28sahmg2kw-font-adobe-75dpi-1.0.4/share/fonts/X11/75dpi
[    19.028] (**) ModulePath set to "/nix/store/nrvblw5c5axahp02rq077z41nnn2b2wl-xf86-video-amdgpu-25.0.0/lib/xorg/modules,/nix/store/4ip8dc15r758m8yc30bycq0vxj8ic6yg-xorg-server-21.1.21/lib/xorg/modules,/nix/store/av5c7yzpnw1v8mpmjzc78j5nzyalsz5q-xf86-input-evdev-2.11.0/lib/xorg/modules,/nix/store/fa7gv022wa9krmw4iycgcr3rkakqpb31-xf86-input-libinput-1.5.0/lib/xo
rg/modules"
[    19.028] (II) The server relies on udev to provide the list of input devices.
        If no devices become available, reconfigure udev or disable AutoAddDevices.
[    19.028] (II) Module ABI versions:
[    19.028]    X.Org ANSI C Emulation: 0.4
[    19.028]    X.Org Video Driver: 25.2
[    19.028]    X.Org XInput driver : 24.4
[    19.028]    X.Org Server Extension : 10.0
[    19.028] (++) using VT number 1

[    19.028] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[    19.029] (II) xfree86: Adding drm device (/dev/dri/card1)
[    19.029] (II) Platform probe for /sys/devices/pci0000:00/0000:00:01.1/0000:01:00.0/0000:02:00.0/0000:03:00.0/drm/card1
[    19.036] (II) xfree86: Adding drm device (/dev/dri/card0)
[    19.036] (II) Platform probe for /sys/devices/pci0000:00/0000:00:08.1/0000:17:00.0/drm/card0
[    19.038] (--) PCI:*(3@0:0:0) 1002:7550:1458:2424 rev 192, Mem @ 0xf800000000/17179869184, 0xfc00000000/268435456, 0xf6c00000/524288, I/O @ 0x0000f000/256, BIOS @ 0x????????/131072
[    19.038] (--) PCI: (23@0:0:0) 1002:13c0:1458:d000 rev 201, Mem @ 0xfc20000000/268435456, 0xf5e00000/2097152, 0xf6300000/524288, I/O @ 0x0000e000/256
[    19.038] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[    19.038] (II) "glx" will be loaded by default.
[    19.038] (II) LoadModule: "glx"
[    19.038] (II) Loading /nix/store/4ip8dc15r758m8yc30bycq0vxj8ic6yg-xorg-server-21.1.21/lib/xorg/modules/extensions/libglx.so
[    19.039] (II) Module glx: vendor="X.Org Foundation"
[    19.039]    compiled for 1.21.1.21, module version = 1.0.0
[    19.039]    ABI class: X.Org Server Extension, version 10.0
[    19.039] (II) LoadModule: "amdgpu"
[    19.039] (II) Loading /nix/store/nrvblw5c5axahp02rq077z41nnn2b2wl-xf86-video-amdgpu-25.0.0/lib/xorg/modules/drivers/amdgpu_drv.so
[    19.039] (EE) Failed to load /nix/store/nrvblw5c5axahp02rq077z41nnn2b2wl-xf86-video-amdgpu-25.0.0/lib/xorg/modules/drivers/amdgpu_drv.so: /nix/store/nrvblw5c5axahp02rq077z41nnn2b2wl-xf86-video-amdgpu-25.0.0/lib/xorg/modules/drivers/amdgpu_drv.so: undefined symbol: glamor_egl_init_textured_pixmap
[    19.039] (EE) Failed to load module "amdgpu" (loader failed, 0)
[    19.039] (EE) No drivers available.
[    19.039] (EE)
Fatal server error:
[    19.039] (EE) no screens found(EE)
[    19.039] (EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
[    19.039] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[    19.039] (EE)
[    19.039] (EE) Server terminated with error (1). Closing log file.
```
### Additional context

_No response_

### System metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`
```
This is the rolled back to a working state version of my system.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483585
