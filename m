From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamescope: MangoHud overlay positioned according to nested resolution
Date: Sat, 30 May 2026 21:55:16 +0000
Message-ID: <526142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526142
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

This was working fine on `nixpkgs-25.11`, but broke when I updated to `26.05` today.

I want to use a nested `gamescope` instance to upscale *Elden Ring* 2x linearly, and show a `mangohud` overlay in the top-right corner. However, the overlay actually appears in the top-right corner *of the top-left quadrant* of the screen.

### Steps to reproduce

1. Put this in your NixOS system config:
```
programs = {
  gamescope.enable = true;
  steam.enable = true;
}
```
2. Open Steam and install *Elden Ring* if it isn't already.
3. In Steam, right-click on *Elden Ring,* and click on *Properties.*
4. Under *General => Launch Options,* type this: `MANGOHUD_CONFIG="position=top-right" gamescope --mangoapp -W 3840 -H 2160 -w 1920 -h 1080 -f -- %command%`.
5. Launch *Elden Ring*.

### Expected behaviour

The MangoHud overlay should be in the top-right corner of the screen.

### Screenshots

Here's what it looks like
https://github.com/user-attachments/assets/d76a8448-dc56-486c-b2a3-89e892c4c830

It's supposed to, and it did used to, look basically the same as what I see when I use `-W 3840 -H 2160 -w 3840 -h 2160`.
Here's what that looks like
https://github.com/user-attachments/assets/6bde025e-f89b-4671-8729-9f998900de71

### Relevant log output

Full Steam run
```console
$ steam steam://rungameid/1245620
steam.sh[9271]: Running Steam on nixos 26.05 64-bit
steam.sh[9271]: STEAM_RUNTIME is enabled automatically
setup.sh[9351]: Steam runtime environment up-to-date!
steam.sh[9271]: Log already open
steam.sh[9271]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-05-30 18:01:20] Startup - updater built May 27 2026 21:21:12
[2026-05-30 18:01:20] Startup - Steam Client launched with: '~/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened' 'steam://rungameid/1245620'
05/30 18:01:20 minidumps folder is set to /tmp/dumps
05/30 18:01:20 Init: Installing breakpad exception handler for appid(steam)/version(1779918128)/tid(9399)
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-05-30 18:01:20] Process started with command-line: '~/.local/share/Steam/ubuntu12_32/steam' '-child-update-ui' '-child-update-ui-socket' '8' '-srt-logger-opened' 'steam://rungameid/1245620'
05/30 18:01:20 minidumps folder is set to /tmp/dumps
[2026-05-30 18:01:20] Using update UI: xwin
05/30 18:01:20 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(9400)
[2026-05-30 18:01:20] Create window
[2026-05-30 18:01:20] Loading cached metrics from disk (~/.local/share/Steam/package/steam_client_metrics.bin)
[2026-05-30 18:01:20] Using the following download hosts for Public, Realm steamglobal
[2026-05-30 18:01:20] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 400, source = 'update_hosts_cached.vdf'
[2026-05-30 18:01:20] 2. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2026-05-30 18:01:20] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2026-05-30 18:01:20] Verifying installation...
[2026-05-30 18:01:20] Verifying file sizes only
[2026-05-30 18:01:20] Verification complete
UpdateUI: skip show logo

Steam logging initialized: directory: ~/.local/share/Steam/logs

[2026-05-30 18:01:20] ProcessNextMessage: socket disconnected
[2026-05-30 18:01:20] No more messages are expected - exiting
XOpenIM() failed, LANG = en_CA.UTF-8
XOpenIM() failed, LANG = en_CA.UTF-8XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf3261840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf3260040
05/30 18:01:20 minidumps folder is set to /tmp/dumps
05/30 18:01:20 Init: Installing breakpad exception handler for appid(steamsysinfo)/version(1779918128)/tid(9414)
Running query: 1 - GpuTopology
Response: gpu_topology {
  gpus {
    id: 1
    name: "NVIDIA GeForce GTX 1660 SUPER"
    vram_size_bytes: 6700400640
    driver_id: k_EGpuDriverId_NvidiaProprietary
    driver_version_major: 595
    driver_version_minor: 71
    driver_version_patch: 5
    luid: 0
  }
  gpus {
    id: 2
    name: "Intel(R) UHD Graphics 630 (CFL GT2)"
    vram_size_bytes: 12468762624
    driver_id: k_EGpuDriverId_MesaIntel
    driver_version_major: 26
    driver_version_minor: 1
    driver_version_patch: 1
    luid: 0
  }
  gpus {
    id: 3
    name: "Intel(R) UHD Graphics 630 (CFL GT2)"
    vram_size_bytes: 12468762624
    driver_id: k_EGpuDriverId_MesaIntel
    driver_version_major: 26
    driver_version_minor: 1
    driver_version_patch: 1
    luid: 0
  }
  gpus {
    id: 4
    name: "llvmpipe (LLVM 21.1.8, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 26
    driver_version_minor: 1
    driver_version_patch: 1
    luid: 0
  }
  gpus {
    id: 5
    name: "llvmpipe (LLVM 21.1.8, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 26
    driver_version_minor: 1
    driver_version_patch: 1
    luid: 0
  }
  default_gpu_id: 1
}

Exit code: 0
Saving response to: /tmp/steamddaEHL - 279 bytes
Fontconfig warning: line 5: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 80: saw unknown, expected number
Fontconfig warning: "/etc/fonts/conf.d/10-sub-pixel-none.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-yes-antialias.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/11-lcdfilter-default.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/48-spacing.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/50-user.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
steamwebhelper.sh[9427]: Starting steamwebhelper under bootstrap steamrt steam runtime via: ~/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/_v2-entry-point
steamwebhelper.sh[9427]: Starting steamwebhelper with steamrt steam runtime at ~/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/_v2-entry-point
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 9631
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
pressure-vessel-wrap[9427]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[9427]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[9427]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[9427]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
exec ./steamwebhelper -nocrashdialog -lang=en_US -cachedir=~/.local/share/Steam/config/htmlcache -steampid=9399 -buildid=1779918128 -steamid=0 -logdir=~/.local/share/Steam/logs -uimode=7 -startcount=0 -steamuniverse=Public -realm=Global -clientui=~/.local/share/Steam/clientui -steampath=~/.local/share/Steam/ubuntu12_32/steam -launcher=0 -use_xcomposite_workaround --valve-initial-threadpool-size=4 --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=~/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --disable-component-update --gaia-url=http://disabled.invalid --enable-features=PlatformHEVCDecoderSupport --disable-features=WinRetrieveSuggestionsOnlyOnDemand,SpareRendererForSitePerProcess,DcheckIsFatal,BlockPromptsIfIgnoredOften,ValveFFmpegAllowLowDelayHEVC
reaping pid: 9400 -- steam
Desktop state changed: desktop: { pos:    0,   0 size: 6400,2160 } primary: { pos: 2560,   0 size: 3840,2160 }
Caching cursor image for , size 64x64, serial 3, cache size = 0
pressure-vessel-wrap[10004]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[10004]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[10004]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[10004]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
ProtonFixes[10193] WARN: Skipping fix execution. We are probably running a unit test.
Proton: Upgrading prefix from GE-Proton10-29 to GE-Proton10-34 (~/.local/share/Steam/steamapps/compatdata/0/)
Proton: Prefix has an invalid version?! You may want to back up user files and delete this prefix.
ProtonFixes[10193] WARN: Skipping fix execution. We are probably running a unit test.
fsync: up and running.
pressure-vessel-wrap[10209]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[10209]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[10209]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[10209]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
fsync: up and running.
chdir "~/.local/share/Steam/steamapps/common/ELDEN RING/Game"
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Game Recording - would start recording game 1245620, but recording for this game is disabled
Adding process 10602 for gameID 1245620
[gamescope] [Info]  console: gamescope version 3.16.23 (gcc 15.2.0)
No CAP_SYS_NICE, falling back to regular-priority compute and threads.
Performance will be affected.
[gamescope] [Info]  scriptmgr: Loading scripts from: '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts'
[gamescope] [Info]  scriptmgr: Loading scripts from: '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope'
[gamescope] [Info]  scriptmgr: Loading scripts from: '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/common'
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/common/inspect.lua' (id: 0)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/common/modegen.lua' (id: 1)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/common/util.lua' (id: 2)
[gamescope] [Info]  scriptmgr: Loading scripts from: '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays'
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/asus.rogally.lcd.lua' (id: 3)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/deckhd.steamdeck.deckhd-lcd.lua' (id: 4)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/gpd.win4.lcd.lua' (id: 5)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/lenovo.legiongo.lcd.lua' (id: 6)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/lenovo.legiongos.lcd.lua' (id: 7)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/onexplayer.f1.oled.lua' (id: 8)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/valve.steamdeck.lcd.lua' (id: 9)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/valve.steamdeck.oled.lua' (id: 10)
[gamescope] [Info]  scriptmgr: Running script file '/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/share/gamescope/scripts/00-gamescope/displays/zotac.zone.oled.lua' (id: 11)
[gamescope] [Info]  scriptmgr: Loading scripts from: '/etc/gamescope/scripts'
[gamescope] [Warn]  scriptmgr: Directory '/etc/gamescope/scripts' does not exist
[gamescope] [Info]  scriptmgr: Loading scripts from: '~/.config/gamescope/scripts'
[gamescope] [Warn]  scriptmgr: Directory '~/.config/gamescope/scripts' does not exist
[gamescope] [Info]  vulkan: selecting physical device 'NVIDIA GeForce GTX 1660 SUPER': queue family 2 (general queue family 0)
[gamescope] [Info]  vulkan: physical device supports DRM format modifiers
Fossilize INFO: Overriding serialization path: "~/.local/share/Steam/steamapps/shadercache/1245620/fozpipelinesv6/steamapprun_pipeline_cache".
[gamescope] [Info]  wlserver: [backend/headless/backend.c:67] Creating headless backend
[gamescope] [Info]  xdg_backend: Seat name: seat0
[gamescope] [Info]  xdg_backend: Initted Wayland backend
[gamescope] [Error] vulkan: vkGetPhysicalDeviceFormatProperties2 returned zero modifiers for DRM format 0x38344241 (VkResult: 0)
[gamescope] [Error] vulkan: vkGetPhysicalDeviceFormatProperties2 returned zero modifiers for DRM format 0x38344258 (VkResult: 0)
[gamescope] [Info]  vulkan: supported DRM formats for sampling usage:
[gamescope] [Info]  vulkan:   AR24 (0x34325241)
[gamescope] [Info]  vulkan:   XR24 (0x34325258)
[gamescope] [Info]  vulkan:   AB24 (0x34324241)
[gamescope] [Info]  vulkan:   XB24 (0x34324258)
[gamescope] [Info]  vulkan:   RG16 (0x36314752)
[gamescope] [Info]  vulkan:   NV12 (0x3231564E)
[gamescope] [Info]  vulkan:   AB4H (0x48344241)
[gamescope] [Info]  vulkan:   XB4H (0x48344258)
[gamescope] [Info]  vulkan:   AB30 (0x30334241)
[gamescope] [Info]  vulkan:   XB30 (0x30334258)
[gamescope] [Info]  vulkan:   AR30 (0x30335241)
[gamescope] [Info]  vulkan:   XR30 (0x30335258)
[gamescope] [Info]  wlserver: Using explicit sync when available
[gamescope] [Info]  wlserver: Running compositor on wayland display 'gamescope-0'
[gamescope] [Info]  wlserver: [backend/headless/backend.c:17] Starting headless backend
[gamescope] [Info]  wlserver: Successfully initialized libei for input emulation!
[gamescope] [Error] wlserver: [xwayland/sockets.c:64] Failed to bind socket @/tmp/.X11-unix/X0: Address already in use
[gamescope] [Info]  wlserver: [xwayland/server.c:107] Starting Xwayland on :1
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Adding process 10625 for gameID 1245620
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Multiple symbols for level 1/group 1 on key <FK23>
>                   Using F23, ignoring XF86TouchpadOff
> Warning:          Symbol map for key <FK23> redefined
>                   Using last definition for conflicting fields
> Warning:          Symbol map for key <FK24> redefined
>                   Using last definition for conflicting fields
Errors from xkbcomp are not fatal to the X server
[gamescope] [Info]  pipewire: stream state changed: connecting
[gamescope] [Info]  pipewire: stream state changed: paused
[gamescope] [Info]  pipewire: stream available on node ID: 87
[gamescope] [Info]  xdg_backend: uMaxContentLightLevel: 80
[gamescope] [Info]  xdg_backend: HDR INFO
[gamescope] [Info]  xdg_backend:   cv_hdr_enabled: false
[gamescope] [Info]  xdg_backend:   uMaxLum: 80, uRefLum: 80
[gamescope] [Info]  xdg_backend:   bExposeHDRSupport: false
[gamescope] [Info]  xdg_backend: uMaxContentLightLevel: 200
[gamescope] [Info]  xdg_backend: HDR INFO
[gamescope] [Info]  xdg_backend:   cv_hdr_enabled: false
[gamescope] [Info]  xdg_backend:   uMaxLum: 200, uRefLum: 200
[gamescope] [Info]  xdg_backend:   bExposeHDRSupport: false
[gamescope] [Info]  edid: Patching res 800x1280 -> 1920x1080
[gamescope] [Info]  vblank: Using timerfd.
[gamescope] [Info]  xdg_backend: Post-Initted Wayland backend
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Adding process 10627 for gameID 1245620
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Adding process 10631 for gameID 1245620
Adding process 10633 for gameID 1245620
Adding process 10634 for gameID 1245620
[2026-05-30 18:01:48.076] [MANGOHUD] [error] [overlay_params.cpp:791] Unknown option 'gamepad_battery'
[2026-05-30 18:01:48.090] [MANGOHUD] [warning] [gpu_fdinfo.cpp:428] Intel i915 gt dir: failed to open /sys/bus/pci/devices/0000:00:02.0/drm/card2/gt/gt0/throttle_reason_status
Adding process 10635 for gameID 1245620
Adding process 10636 for gameID 1245620
[2026-05-30 18:01:48.116] [MANGOHUD] [info] [cpu.cpp:636] hwmon: using input: /sys/class/hwmon/hwmon5/temp1_input
05/30 18:01:48 minidumps folder is set to /tmp/dumps
05/30 18:01:48 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(20260527212129)/tid(10656)
05/30 18:01:48 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(10656)
Adding process 10637 for gameID 1245620
Fontconfig warning: line 5: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 80: saw unknown, expected number
Fontconfig warning: "/etc/fonts/conf.d/10-sub-pixel-none.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-yes-antialias.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/11-lcdfilter-default.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/48-spacing.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/50-user.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
pressure-vessel-wrap[10636]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[10636]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[10636]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[10636]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
ProtonFixes[10832] INFO: Running protonfixes on "GE-Proton10-34", build at 2026-03-23 03:55:11+00:00.
ProtonFixes[10832] INFO: Running checks
ProtonFixes[10832] INFO: All checks successful
ProtonFixes[10832] INFO: Using early stage global defaults for "ELDEN RING" (1245620)
ProtonFixes[10832] INFO: Using early stage global protonfix for "ELDEN RING" (1245620)
Adding process 10832 for gameID 1245620
ProtonFixes[10832] INFO: Running protonfixes on "GE-Proton10-34", build at 2026-03-23 03:55:11+00:00.
ProtonFixes[10832] INFO: Running checks
ProtonFixes[10832] INFO: All checks successful
ProtonFixes[10832] INFO: Using main stage global defaults for "ELDEN RING" (1245620)
ProtonFixes[10832] INFO: Using main stage global protonfix for "ELDEN RING" (1245620)
Adding process 10835 for gameID 1245620
fsync: up and running.
Adding process 10843 for gameID 1245620
Adding process 10844 for gameID 1245620
Adding process 10845 for gameID 1245620
Adding process 10848 for gameID 1245620
Adding process 10851 for gameID 1245620
Adding process 10854 for gameID 1245620
Adding process 10866 for gameID 1245620
Adding process 10871 for gameID 1245620
Adding process 10886 for gameID 1245620
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
Fossilize INFO: Overriding serialization path: "~/.local/share/Steam/shader_cache_temp_dir_d3d11_64/fozpipelinesv6/steamapprun_pipeline_cache".
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
Adding process 10949 for gameID 1245620
Adding process 10959 for gameID 1245620
Adding process 10969 for gameID 1245620
Adding process 10976 for gameID 1245620
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
Adding process 10982 for gameID 1245620
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
[gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ERROR: ld.so: object '~/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported maximum keycode 709, clipping.
>                   X11 cannot support keycodes above 255.
> Warning:          Virtual modifier Hyper multiply defined
>                   Using 0, ignoring 0
> Warning:          Virtual modifier ScrollLock multiply defined
>                   Using 0, ignoring 0
Errors from xkbcomp are not fatal to the X server
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
[gamescope] [Info]  xdg_backend: Changed refresh to: 143.999hz
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
Adding process 11006 for gameID 1245620
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
Fossilize INFO: Overriding serialization path: "~/.local/share/Steam/steamapps/shadercache/1245620/fozpipelinesv6/steamapprun_pipeline_cache".
pressure-vessel-wrap[11009]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11009]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[11009]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11009]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
ProtonFixes[11284] WARN: Skipping fix execution. We are probably running a unit test.
ProtonFixes[11284] WARN: Skipping fix execution. We are probably running a unit test.
fsync: up and running.
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
Fossilize WARN: Graphics pipeline handle 0x00005555877e16c0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
05/30 18:01:55 minidumps folder is set to /tmp/dumps
05/30 18:01:55 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(20260527212129)/tid(11407)
05/30 18:01:55 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(11407)
Fontconfig warning: line 5: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 80: saw unknown, expected number
Fontconfig warning: "/etc/fonts/conf.d/10-sub-pixel-none.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-yes-antialias.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/11-lcdfilter-default.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/48-spacing.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/50-user.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
Fossilize INFO: Overriding serialization path: "~/.local/share/Steam/shader_cache_temp_dir_d3d12_64/fozpipelinesv6/steamapprun_pipeline_cache".
pressure-vessel-wrap[11449]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11449]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[11449]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11449]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Proton: Upgrading prefix from GE-Proton10-34 to GE-Proton10-29 (~/.local/share/Steam/steamapps/compatdata/0/)
Proton: Prefix has an invalid version?! You may want to back up user files and delete this prefix.
ProtonFixes[11642] WARN: Skipping fix execution. We are probably running a unit test.
fsync: up and running.
Fossilize WARN: Graphics pipeline handle 0x00007585bc000c80 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Graphics pipeline handle 0x00007585bc00ad80 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN:  ... warning spam detected at fossilize_errors.hpp:163, silencing.
Fossilize INFO: Overriding serialization path: "~/.local/share/Steam/shader_cache_temp_dir_d3d11_64/fozpipelinesv6/steamapprun_pipeline_cache".
pressure-vessel-wrap[11801]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11801]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[11801]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11801]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
ProtonFixes[11993] WARN: Skipping fix execution. We are probably running a unit test.
fsync: up and running.
Fossilize INFO: Overriding serialization path: "~/.local/share/Steam/shader_cache_temp_dir_d3d12_64/fozpipelinesv6/steamapprun_pipeline_cache".
pid 10846 != 10845, skipping destruction (fork without exec?)
[gamescope] [Info]  launch: Primary child shut down!
[gamescopereaper] [Info]  reaper: Parent of gamescopereaper was killed. Killing children.
(EE) failed to read Wayland events: Broken pipe
Game Recording - game stopped [gameid=1245620]
Removing process 11006 for gameID 1245620
Removing process 10982 for gameID 1245620
Removing process 10976 for gameID 1245620
Removing process 10969 for gameID 1245620
Removing process 10959 for gameID 1245620
Removing process 10949 for gameID 1245620
Removing process 10886 for gameID 1245620
Removing process 10871 for gameID 1245620
Removing process 10866 for gameID 1245620
Removing process 10854 for gameID 1245620
Removing process 10851 for gameID 1245620
Removing process 10848 for gameID 1245620
Removing process 10845 for gameID 1245620
Removing process 10844 for gameID 1245620
Removing process 10843 for gameID 1245620
Removing process 10835 for gameID 1245620
Removing process 10832 for gameID 1245620
Removing process 10637 for gameID 1245620
Removing process 10636 for gameID 1245620
Removing process 10635 for gameID 1245620
Removing process 10634 for gameID 1245620
Removing process 10633 for gameID 1245620
Removing process 10631 for gameID 1245620
Removing process 10627 for gameID 1245620
Removing process 10625 for gameID 1245620
Removing process 10602 for gameID 1245620
[2026-05-30 18:02:37] Shutdown
```
Also, if I run the game in Feral Game Mode (`gamemoderun gamescope ... -- %command%`), then when I exit the game, I get a desktop notification: */nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/bin/gamescopereaper (part of Steam) has encountered a fatal error and was closed.*

Here's the crash dump it shows
```
           PID: 18621 (gamescopereaper)
           UID: 1000 (<redacted>)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Sat 2026-05-30 18:29:43 EDT (4s ago)
  Command Line: /nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/bin/gamescopereaper --respawn -- mangoapp
    Executable: /nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/bin/gamescopereaper
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-steam@46a955e7910d4d298ee9b8c749bc9fb9.service
          Unit: user@1000.service
     User Unit: app-steam@46a955e7910d4d298ee9b8c749bc9fb9.service
         Slice: user-1000.slice
     Owner UID: 1000 (<redacted>)
       Boot ID: 3b154962a3f34c0db9a7e6c96409d509
    Machine ID: 918e9332218a412f9b2316acb385b039
      Hostname: r2nixos
       Storage: /var/lib/systemd/coredump/core.gamescopereaper.1000.3b154962a3f34c0db9a7e6c96409d509.18621.1780180183000000.zst (present)
  Size on Disk: 155.3K
       Message: Process 18621 (gamescopereaper) of user 1000 dumped core.
                
                Module /nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/bin/gamescopereaper without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGLdispatch.so.0.0.0 without build-id.
                Module /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/0hjbb0k3zn1y8fqm5sn0zfr2h5874qg1-libxdmcp-1.1.5/lib/libXdmcp.so.6.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/l1im0bii1ld332kcgg0gr72k6xla2dq1-libxext-1.3.7/lib/libXext.so.6.4.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGLX.so.0.0.0 without build-id.
                Module /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib/libstdc++.so.6.0.34 without build-id.
                Module /nix/store/0nrv9x54jzw1pyqz8kd53a6zckhc1zhn-libxau-1.0.12/lib/libXau.so.6.0.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGL.so.1.7.0 without build-id.
                Module /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module libgamemode.so.0 without build-id.
                Module libgamemodeauto.so.0 without build-id.
                Stack trace of thread 18621:
                #0  0x000076e193e9fdcc __pthread_kill_implementation (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x9fdcc)
                #1  0x000076e193e4265e raise (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x4265e)
                #2  0x000076e193e29350 abort (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x29350)
                #3  0x000076e1926e3eea _dbus_abort.cold (/nix/store/ndadbpc4s7b5j2l9vsm2jw8pzfyn8r0v-dbus-1.16.2-lib/lib/libdbus-1.so.3.38.3 + 0x10eea)
                #4  0x000076e192709d01 _dbus_warn_check_failed (/nix/store/ndadbpc4s7b5j2l9vsm2jw8pzfyn8r0v-dbus-1.16.2-lib/lib/libdbus-1.so.3.38.3 + 0x36d01)
                #5  0x000076e194040721 gamemode_request (libgamemode.so.0 + 0x2721)
                #6  0x000076e19461724c gamemode_request_end (libgamemodeauto.so.0 + 0x124c)
                #7  0x000076e194628022 _dl_call_fini (ld-linux-x86-64.so.2 + 0x2022)
                #8  0x000076e19462c36e _dl_fini (ld-linux-x86-64.so.2 + 0x636e)
                #9  0x000076e193e450d1 __run_exit_handlers (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x450d1)
                #10 0x000076e193e451ae exit (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x451ae)
                #11 0x000076e193e2b28c __libc_start_call_main (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x2b28c)
                #12 0x000076e193e2b338 __libc_start_main@@GLIBC_2.34 (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x2b338)
                #13 0x00005a09f1b1e8b5 _start (/nix/store/s7v9wjxdnp2p6bcb1gdic61hwrv8m40g-gamescope-3.16.23/bin/gamescopereaper + 0x38b5)
                ELF object binary architecture: AMD x86-64
```
### Additional context

I'm running KDE Plasma, Wayland, and an Nvidia GSP GPU with Nvidia's own drivers and the open kernel modules.

### System metadata
```
fetching path input 'path:/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <snip>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p2hwi96xf5iwc719jspcn1c0dh3sn7rp-lix-2.95.2/share`
```
### Notify maintainers

@PedroHLC @Scrumplex @zhaofengli @K900 @Gliczy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526142
