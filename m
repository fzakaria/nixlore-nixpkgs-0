From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghostty: Failed to create EGL display
Date: Sat, 06 Jun 2026 22:17:04 +0000
Message-ID: <528962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528962
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Ghostty stopped working after update with error `Unable to acquire an OpenGL context for rendering`

### Steps to reproduce

launch ghostty

### Expected behaviour

ghostty to open

### Screenshots

_No response_

### Relevant log output
```console
~ 
❯ ghostty 
info: ghostty version=1.2.2
info: ghostty build optimize=ReleaseFast
info: runtime=apprt.Runtime.gtk
info: font_backend=font.main.Backend.fontconfig_freetype
info: dependency harfbuzz=11.2.1
info: dependency fontconfig=21701
info: renderer=renderer.generic.Renderer(renderer.OpenGL)
info: libxev default backend=io_uring
info(os_locale): setlocale from env result=en_US.UTF-8
info(gtk): GTK version build=4.18.6 runtime=4.18.6
info(gtk): libadwaita version build=1.7.6 runtime=1.7.6
info: reading configuration file path=/home/inferno/.config/ghostty/config
info(config): default shell src=passwd value=/run/current-system/sw/bin/fish
info(config): default working directory src=passwd value=/home/inferno
warning(gtk_ghostty_application): setting GDK_DEBUG=
warning(gtk_ghostty_application): setting GDK_DISABLE=gles-api,vulkan
info(gtk_systemd_cgroup): transient scope created cgroup=/user.slice/user-1000.slice/user@1000.service/app.slice/app-ghostty-transient-22296.scope
info(gtk_ghostty_application): cgroup isolation enabled base=/user.slice/user-1000.slice/user@1000.service/app.slice/app-ghostty-transient-22296.scope
warning(gtk_ghostty_surface): failed to make GL context current: Failed to create EGL display
warning(gtk_ghostty_surface): this error is almost always due to a library, driver, or GTK issue
warning(gtk_ghostty_surface): this is a common cause of this issue: https://ghostty.org/docs/help/gtk-opengl-context
```
### Additional context

_No response_

### System metadata

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.32, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/f78lkqnk63pd0kf52zf2wcx35p1nnalr-source`
```

~ took 5s 
❯ inxi -GSaz
System:
  Kernel: 6.18.32 arch: x86_64 bits: 64 compiler: gcc v: 15.2.0
    clocksource: tsc avail: hpet,acpi_pm
    parameters: BOOT_IMAGE=(hd0,gpt3)//kernels/sifagv75ihl32qn1y8xjl2mx2rsf05fm-linux-6.18.32-bzImage
    init=/nix/store/lviqs5l94496lqgyh2n77habbg0pxz1l-nixos-system-personal-26.05.20260523.2991645/init
    root=fstab loglevel=4 lsm=landlock,yama,bpf
  Desktop: Hyprland v: 0.55.2 tools: hypridle avail: hyprlock vt: 1 dm: Ly
    Distro: NixOS 26.05 (Yarara)
Graphics:
  Device-1: NVIDIA TU117M [GeForce GTX 1650 Mobile / Max-Q]
    vendor: Hewlett-Packard driver: nvidia v: 595.71.05
    alternate: nvidiafb,nouveau,nvidia_drm non-free: 550-580.xx+
    status: current (as of 2025-11; EOL~2026-12-xx) arch: Turing code: TUxxx
    process: TSMC 12nm FF built: 2018-2022 pcie: gen: 1 speed: 2.5 GT/s
    lanes: 8 link-max: gen: 4 speed: 16 GT/s lanes: 16 ports: active: none
    empty: HDMI-A-1 bus-ID: 01:00.0 chip-ID: 10de:1f9d class-ID: 0300
  Device-2: Advanced Micro Devices [AMD/ATI] Cezanne [Radeon Vega Series /
    Radeon Mobile Series] vendor: Hewlett-Packard driver: amdgpu v: kernel
    arch: GCN-5 code: Vega process: GF 14nm built: 2017-20 pcie: gen: 3
    speed: 8 GT/s lanes: 16 ports: active: eDP-1 empty: DP-1 bus-ID: 06:00.0
    chip-ID: 1002:1638 class-ID: 0300 temp: 44.0 C
  Device-3: Chicony HP Wide Vision HD Camera driver: uvcvideo type: USB
    rev: 2.0 speed: 480 Mb/s lanes: 1 mode: 2.0 bus-ID: 1-3:2 chip-ID: 04f2:b735
    class-ID: fe01 serial: <filter>
  Display: wayland server: X.org v: 1.21.1.22 with: Xwayland v: 24.1.11
    compositor: Hyprland v: 0.55.2 driver: gpu: amdgpu display-ID: 1
  Monitor-1: eDP-1 model: BOE Display 0x09f1 built: 2020 res: 1920x1080
    dpi: 137 gamma: 1.2 size: 355x200mm (13.98x7.87") diag: 407mm (16")
    ratio: 16:9 modes: max: 1920x1080 min: 640x480
  API: EGL v: 1.5 hw: drv: nvidia drv: amd radeonsi platforms: device: 0
    drv: nvidia device: 1 drv: radeonsi device: 2 drv: nvidia-drm device: 3
    drv: swrast gbm: drv: radeonsi surfaceless: drv: nvidia wayland:
    drv: radeonsi x11: drv: radeonsi
  API: OpenGL v: 4.6.0 compat-v: 4.6 vendor: amd mesa v: 26.1.1 glx-v: 1.4
    direct-render: yes renderer: AMD Radeon Graphics (radeonsi renoir ACO DRM
    3.64 6.18.32) device-ID: 1002:1638 memory: 500 MiB unified: yes
  Info: Tools: api: eglinfo,glxinfo gpu: nvidia-settings,nvidia-smi
    x11: xprop,xrandr
```
### Notify maintainers

@jcollie
@pluiedev
 @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528962
