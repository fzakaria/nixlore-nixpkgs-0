From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: steam just won't launch sometimes
Date: Sat, 16 May 2026 20:40:40 +0000
Message-ID: <521087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521087
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

For the longest time, I was having extreme inconsistencies with launching steam. However, today, it finally got to a point where none of my past fixes (clearing gtk themes, clearing htmlcache, updating nvidia drivers, just clearing out all of the impermanent steam files) worked. I did a little ai chatting, and it suggested moving off of the open kernel modules, which finally got steam to launch. I don't have any conclusive information about whether it's specifically the open modules, why that would cause this behavior if it is the open modules, or whether this is even a nixos problem. I just figure this is a good starting point.

Steam would go through the update process, but then the actual app wouldn't launch. I'm pretty sure it specifically breaks when trying to run steamwebhelper.

### Steps to reproduce

1. `programs.steam.enable = true`
2. enable nvidia graphics with `hardware.nvidia.open = true`
3. run steam from the command-line or using the desktop item
4. see failure

### Expected behaviour

steam should. yknow. run

### Screenshots

_No response_

### Relevant log output

```console
steam.sh[25546]: Running Steam on nixos 26.05 64-bit
steam.sh[25546]: STEAM_RUNTIME is enabled automatically
setup.sh[25602]: Steam runtime environment up-to-date!
steam.sh[25546]: Log already open
steam.sh[25546]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-05-16 16:10:45] Startup - updater built May  8 2026 22:40:27
[2026-05-16 16:10:45] Startup - Steam Client launched with: '/home/devin/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
05/16 16:10:45 minidumps folder is set to /tmp/dumps
05/16 16:10:45 Init: Installing breakpad exception handler for appid(steam)/version(1778281814)/tid(25658)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-05-16 16:10:45] Process started with command-line: '/home/devin/.local/share/Steam/ubuntu12_32/steam' '-child-update-ui' '-child-update-ui-socket' '8' '-srt-logger-opened'
05/16 16:10:45 minidumps folder is set to /tmp/dumps
[2026-05-16 16:10:45] Using update UI: xwin
05/16 16:10:45 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(25659)
[2026-05-16 16:10:45] Create window
[2026-05-16 16:10:56] Loading cached metrics from disk (/home/devin/.local/share/Steam/package/steam_client_metrics.bin)
[2026-05-16 16:10:56] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2026-05-16 16:10:56] Using the following download hosts for Public, Realm steamglobal
[2026-05-16 16:10:56] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2026-05-16 16:10:56] Checking for update on startup
[2026-05-16 16:10:56] Checking for available updates...
[2026-05-16 16:10:56] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2026-05-16 16:10:56] Manifest download: send request
[2026-05-16 16:10:56] Set percent complete: 0
[2026-05-16 16:10:56] Set status message: Checking for available updates...
[2026-05-16 16:10:56] Set percent complete: -1
[2026-05-16 16:10:57] Manifest download: waiting for download to finish
[2026-05-16 16:10:57] Manifest download: finished
[2026-05-16 16:10:57] Download skipped: /steam_client_ubuntu12 version 1778281814, installed version 1778281814, existing pending version 0
[2026-05-16 16:10:57] Nothing to do
[2026-05-16 16:10:57] Verifying installation...
[2026-05-16 16:10:57] Verifying all executable checksums
[2026-05-16 16:10:57] Set percent complete: -1
[2026-05-16 16:10:57] Set status message: Verifying installation...
[2026-05-16 16:10:58] Verification complete
UpdateUI: skip show logo
[2026-05-16 16:10:58] Destroy window
[2026-05-16 16:10:58] Shutdown

Steam logging initialized: directory: /home/devin/.local/share/Steam/logs

XOpenIM() failed, LANG = en_US.UTF-8
XOpenIM() failed, LANG = en_US.UTF-8XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf1c08840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf1c07040
05/16 16:10:58 minidumps folder is set to /tmp/dumps
05/16 16:10:58 Init: Installing breakpad exception handler for appid(steamsysinfo)/version(1778281814)/tid(25855)
Running query: 1 - GpuTopology
Response: gpu_topology {
  gpus {
    id: 1
    name: "NVIDIA GeForce RTX 4090"
    vram_size_bytes: 25757220864
    driver_id: k_EGpuDriverId_NvidiaProprietary
    driver_version_major: 595
    driver_version_minor: 71
    driver_version_patch: 5
    luid: 0
  }
  gpus {
    id: 2
    name: "llvmpipe (LLVM 21.1.8, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 26
    driver_version_minor: 1
    driver_version_patch: 0
    luid: 0
  }
  gpus {
    id: 3
    name: "llvmpipe (LLVM 21.1.8, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 26
    driver_version_minor: 1
    driver_version_patch: 0
    luid: 0
  }
  default_gpu_id: 1
}

Exit code: 0
Saving response to: /tmp/steamAkAlah - 159 bytes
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
steamwebhelper.sh[25859]: Starting steamwebhelper under bootstrap steamrt steam runtime via: /home/devin/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/_v2-entry-point
steamwebhelper.sh[25859]: Starting steamwebhelper with steamrt steam runtime at /home/devin/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/_v2-entry-point
pressure-vessel-wrap[25859]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[25859]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[25859]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[25859]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
/home/devin/.local/share/Steam/steam.sh: line 966: 25658 Segmentation fault         (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
exec ./steamwebhelper -nocrashdialog -lang=en_US -cachedir=/home/devin/.local/share/Steam/config/htmlcache -steampid=25658 -buildid=1778281814 -steamid=0 -logdir=/home/devin/.local/share/Steam/logs -uimode=7 -startcount=0 -steamuniverse=Public -realm=Global -clientui=/home/devin/.local/share/Steam/clientui -steampath=/home/devin/.local/share/Steam/ubuntu12_32/steam -launcher=0 -use_xcomposite_workaround --valve-initial-threadpool-size=20 --valve-enable-site-isolation --enable-smooth-scrolling --disable-gpu-compositing --disable-gpu --password-store=basic --log-file=/home/devin/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --disable-component-update --gaia-url=http://disabled.invalid --disable-features=WinRetrieveSuggestionsOnlyOnDemand,SpareRendererForSitePerProcess,DcheckIsFatal,BlockPromptsIfIgnoredOften,ValveFFmpegAllowLowDelayHEVC
```

### Additional context

As shown in the gpu topology in the logs, I'm using an RTX 4090. I'm just using the drivers that nixpkgs enables by default, which is the "stable" branch (595.71). Also, I have made sure to `hardware.graphics.enable32Bit = true`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

@Atemu
@k900 (hello again :3)
@mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521087
