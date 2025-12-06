From: "BackflipPenguin" <BackflipPenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: proton fails to start
Date: Sat, 06 Dec 2025 19:21:41 +0000
Message-ID: <468504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468504
X-GitHub-Login: BackflipPenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Proton crashes with error: `AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'`
I tried multiple games and external proton versions like proton-ge and proton-cachyos and they have the same issue (maybe there's a problem with the steam wrapper?)
Native games work just fine and regular wine works.

### Steps to reproduce

1. Launch steam
2. Try to run windows game using proton

### Expected behaviour

Proton should try to run the game

### Screenshots

_No response_

### Relevant log output
```console
steam.sh[11629]: Running Steam on nixos 25.11 64-bit
steam.sh[11629]: STEAM_RUNTIME is enabled automatically
setup.sh[11685]: Steam runtime environment up-to-date!
steam.sh[11629]: Log already open
steam.sh[11629]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-12-06 16:02:39] Startup - updater built Nov 22 2025 07:00:25
[2025-12-06 16:02:39] Startup - Steam Client launched with: '/home/user/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
12/06 16:02:39 minidumps folder is set to /tmp/dumps
12/06 16:02:39 Init: Installing breakpad exception handler for appid(steam)/version(1763795278)/tid(11727)
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-12-06 16:02:39] Process started with command-line: '/home/user/.local/share/Steam/ubuntu12_32/steam' '-child-update-ui' '-child-update-ui-socket' '8' '-srt-logger-opened'
12/06 16:02:39 minidumps folder is set to /tmp/dumps
[2025-12-06 16:02:39] Using update UI: xwin
12/06 16:02:39 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(11728)
[2025-12-06 16:02:39] Create window
[2025-12-06 16:02:39] Loading cached metrics from disk (/home/user/.local/share/Steam/package/steam_client_metrics.bin)
[2025-12-06 16:02:39] Using the following download hosts for Public, Realm steamglobal
[2025-12-06 16:02:39] 1. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2025-12-06 16:02:39] 2. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 400, source = 'update_hosts_cached.vdf'
[2025-12-06 16:02:39] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-12-06 16:02:39] Verifying installation...
[2025-12-06 16:02:39] Verifying file sizes only
[2025-12-06 16:02:39] Verification complete
UpdateUI: skip show logo

Steam logging initialized: directory: /home/user/.local/share/Steam/logs

[2025-12-06 16:02:39] ProcessNextMessage: socket disconnected
[2025-12-06 16:02:39] No more messages are expected - exiting
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf6359830
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf6358000
12/06 16:02:39 minidumps folder is set to /tmp/dumps
12/06 16:02:39 Init: Installing breakpad exception handler for appid(steamsysinfo)/version(1763795278)/tid(11736)
Running query: 1 - GpuTopology
Response: gpu_topology {
  gpus {
    id: 1
    name: "NVIDIA GeForce RTX 3070"
    vram_size_bytes: 8847884288
    driver_id: k_EGpuDriverId_NvidiaProprietary
    driver_version_major: 580
    driver_version_minor: 95
    driver_version_patch: 5
    luid: 0
  }
  gpus {
    id: 2
    name: "NVIDIA GeForce RTX 3070"
    vram_size_bytes: 8847884288
    driver_id: k_EGpuDriverId_NvidiaProprietary
    driver_version_major: 580
    driver_version_minor: 95
    driver_version_patch: 5
    luid: 0
  }
  gpus {
    id: 3
    name: "llvmpipe (LLVM 21.1.2, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 25
    driver_version_minor: 2
    driver_version_patch: 6
    luid: 0
  }
  gpus {
    id: 4
    name: "llvmpipe (LLVM 21.1.2, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 25
    driver_version_minor: 2
    driver_version_patch: 6
    luid: 0
  }
  default_gpu_id: 1
}

Exit code: 0
Saving response to: /tmp/steammcCGid - 205 bytes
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
steamwebhelper.sh[11740]: Starting steamwebhelper under bootstrap steamrt steam runtime via: /home/user/.local/share/Steam/steamrt64/steam-runtime-steamrt/_v2-entry-point
steamwebhelper.sh[11740]: Starting steamwebhelper with steamrt steam runtime at /home/user/.local/share/Steam/steamrt64/steam-runtime-steamrt/_v2-entry-point
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 11843
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
pressure-vessel-wrap[11740]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[11740]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
exec ./steamwebhelper -nocrashdialog -lang=en_US -cachedir=/home/user/.local/share/Steam/config/htmlcache -steampid=11727 -buildid=1763795278 -steamid=0 -logdir=/home/user/.local/share/Steam/logs -uimode=7 -startcount=0 -steamuniverse=Public -realm=Global -clientui=/home/user/.local/share/Steam/clientui -steampath=/home/user/.local/share/Steam/ubuntu12_32/steam -launcher=0 -use_xcomposite_workaround --valve-initial-threadpool-size=4 --valve-enable-site-isolation --enable-smooth-scrolling --disable-gpu-compositing --disable-gpu --password-store=basic --log-file=/home/user/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --disable-component-update --gaia-url=http://disabled.invalid --disable-features=WinRetrieveSuggestionsOnlyOnDemand,SpareRendererForSitePerProcess,DcheckIsFatal,BlockPromptsIfIgnoredOften,ValveFFmpegAllowLowDelayHEVC
Desktop state changed: desktop: { pos:    0,   0 size: 4000,2191 } primary: { pos: 1440,1024 size: 2560,1080 }
Caching cursor image for default, size 32x32, serial 27, cache size = 0
pressure-vessel-wrap[12111]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[12111]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Traceback (most recent call last):
  File "/home/user/.local/share/Steam/compatibilitytools.d/proton-cachyos-10.0-20251126-slr-x86_64_v3/proton", line 7, in <module>
    import fnmatch
  File "/usr/lib/python3.9/fnmatch.py", line 14, in <module>
    import re
  File "/usr/lib/python3.9/re.py", line 125, in <module>
    import sre_compile
  File "/usr/lib/python3.9/sre_compile.py", line 66, in <module>
    TYPE_FLAGS=sre_parse.TYPE_FLAGS):
AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'
pressure-vessel-wrap[12330]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[12330]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
reaping pid: 11728 -- steam
Traceback (most recent call last):
  File "/home/user/.local/share/Steam/compatibilitytools.d/proton-cachyos-10.0-20251126-slr-x86_64_v3/proton", line 7, in <module>
    import fnmatch
  File "/usr/lib/python3.9/fnmatch.py", line 14, in <module>
    import re
  File "/usr/lib/python3.9/re.py", line 125, in <module>
    import sre_compile
  File "/usr/lib/python3.9/sre_compile.py", line 66, in <module>
    TYPE_FLAGS=sre_parse.TYPE_FLAGS):
AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'
pressure-vessel-wrap[12507]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[12507]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Traceback (most recent call last):
  File "/nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool/proton", line 7, in <module>
    import fnmatch
  File "/usr/lib/python3.9/fnmatch.py", line 14, in <module>
    import re
  File "/usr/lib/python3.9/re.py", line 125, in <module>
    import sre_compile
  File "/usr/lib/python3.9/sre_compile.py", line 66, in <module>
    TYPE_FLAGS=sre_parse.TYPE_FLAGS):
AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'
pressure-vessel-wrap[12704]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[12704]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Traceback (most recent call last):
  File "/nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool/proton", line 7, in <module>
    import fnmatch
  File "/usr/lib/python3.9/fnmatch.py", line 14, in <module>
    import re
  File "/usr/lib/python3.9/re.py", line 125, in <module>
    import sre_compile
  File "/usr/lib/python3.9/sre_compile.py", line 66, in <module>
    TYPE_FLAGS=sre_parse.TYPE_FLAGS):
AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'
pressure-vessel-wrap[12913]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[12913]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Traceback (most recent call last):
  File "/home/user/.local/share/Steam/compatibilitytools.d/proton-cachyos-10.0-20251126-slr-x86_64_v3/proton", line 7, in <module>
    import fnmatch
  File "/usr/lib/python3.9/fnmatch.py", line 14, in <module>
    import re
  File "/usr/lib/python3.9/re.py", line 125, in <module>
    import sre_compile
  File "/usr/lib/python3.9/sre_compile.py", line 66, in <module>
    TYPE_FLAGS=sre_parse.TYPE_FLAGS):
AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'
chdir "/home/user/.local/share/Steam/steamapps/common/Risk of Rain 2"
ERROR: ld.so: object '/home/user/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/user/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/user/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/user/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/user/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Game Recording - would start recording game 632360, but recording for this game is disabled
Adding process 13273 for gameID 632360
Adding process 13274 for gameID 632360
Adding process 13275 for gameID 632360
pressure-vessel-wrap[13274]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[13274]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Adding process 13454 for gameID 632360
Traceback (most recent call last):
  File "/home/user/.local/share/Steam/compatibilitytools.d/proton-cachyos-10.0-20251126-slr-x86_64_v3/proton", line 7, in <module>
    import fnmatch
  File "/usr/lib/python3.9/fnmatch.py", line 14, in <module>
    import re
  File "/usr/lib/python3.9/re.py", line 125, in <module>
    import sre_compile
  File "/usr/lib/python3.9/sre_compile.py", line 66, in <module>
    TYPE_FLAGS=sre_parse.TYPE_FLAGS):
AttributeError: module 'sre_parse' has no attribute 'TYPE_FLAGS'
Game Recording - game stopped [gameid=632360]
Removing process 13454 for gameID 632360
Removing process 13275 for gameID 632360
Removing process 13274 for gameID 632360
Removing process 13273 for gameID 632360
```
### Additional context

I'm using flakes for my system configuration, I tried both the 25.11 stable channel and the unstable channel and the issue persists.
Steam configuration is:
`programs.steam = {
    enable = true;
    protontricks.enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };`
but I also tried just `programs.steam.enable = true;` to no avail.
I also tried both wayland and xorg and got the same error with both.
Protontricks reports that i must launch a game at least once before it can find it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-zen1, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468504
