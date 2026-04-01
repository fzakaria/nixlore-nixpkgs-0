From: "realcprogramer" <realcprogramer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: the 64-bit client can't start games
Date: Wed, 01 Apr 2026 21:25:56 +0000
Message-ID: <505824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505824
X-GitHub-Login: realcprogramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The Steam 64-bit client runs but the games themselves fail.

### Steps to reproduce

1. install the Steam package
2. enter Steam
3. click the Steam icon
4. go to "Interface"
5. set "Client Beta Participation" to "Steam Beta Update"
6. restart
7. go back to "Interface"
8. enable the option "Use experimental SteamRT3 Steam Client"
9. restart again
10. try running any game

### Expected behaviour

Ability to run any game like the 32-bit client like on other distros.

### Screenshots

https://github.com/user-attachments/assets/ddc62f53-a1fb-491d-a4de-927f3edc5d73

### Relevant log output
```console
steam.sh[46341]: Starting SteamRT3 Steam
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
CheckSteamRTRequirements: '/home/shiba/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/pressure-vessel/bin/steam-runtime-check-requirements' failed with exit code: 127
CheckSteamRTRequirements: failed with an unexpected nonzero exit status. Trying to continue
StartSteamRTAuxillaryProcesses: system does not meet steamrt requirements
RunPlatformEarlySetupLinux: Failed to start steamrt auxillary proccesses
Failed to run early setup - proceeding anyways

Starting program with command-launcher service.

To run commands alongside the Steam client, use a command like:

steam-runtime-launch-client \
	--bus-name=com.steampowered.PressureVessel.LaunchAlongsideSteam \
	-- \
	bash

bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
[2026-04-01 23:21:54] Startup - updater built Mar 27 2026 01:49:55
[2026-04-01 23:21:54] Startup - Steam Client launched with: '/home/shiba/.local/share/Steam/steamrt64/steam' '-srt-logger-opened'
[2026-04-01 23:21:54] Opted in to client beta 'publicbeta' via beta file
You are in the 'publicbeta' client beta.
04/01 23:21:54 minidumps folder is set to /tmp/dumps
04/01 23:21:54 Init: Installing breakpad exception handler for appid(steam)/version(1774577504)/tid(46368)
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-04-01 23:21:54] Process started with command-line: '/home/shiba/.local/share/Steam/steamrt64/steam' '-child-update-ui' '-child-update-ui-socket' '9' '-srt-logger-opened'
04/01 23:21:54 minidumps folder is set to /tmp/dumps
[2026-04-01 23:21:54] Using update UI: xwin
04/01 23:21:54 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(46377)
[2026-04-01 23:21:54] Create window
[2026-04-01 23:21:54] Loading cached metrics from disk (/home/shiba/.local/share/Steam/package/steam_client_metrics.bin)
[2026-04-01 23:21:54] Using the following download hosts for Public, Realm steamglobal
[2026-04-01 23:21:54] 1. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2026-04-01 23:21:54] 2. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 400, source = 'update_hosts_cached.vdf'
[2026-04-01 23:21:54] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2026-04-01 23:21:54] Verifying installation...
[2026-04-01 23:21:54] Verifying file sizes only
[2026-04-01 23:21:54] Set percent complete: 0
[2026-04-01 23:21:54] Set percent complete: -1
[2026-04-01 23:21:54] Set status message: Verifying installation...
[2026-04-01 23:21:54] Verification complete
UpdateUI: skip show logo
srt-logger: disabled, already open
ReexecToLauncher: opted into beta
ReexecToLauncher: opted into steamrt3 client
ReexecToLauncher: don't have a valid steamrt64/steam executable
ReexecToLauncher: proceeding in current environment
[2026-04-01 23:21:54] Shutdown
ReexecSteamLinux: received re-exec request with code: 67 steamrt: 0
ReexecSteamLinux: re-launching steam in SteamRT runtime
[2026-04-01 23:21:54] ProcessNextMessage: socket disconnected
[2026-04-01 23:21:54] No more messages are expected - exiting
pressure-vessel-wrap[46393]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[46393]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[46393]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pv-adverb[46551]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[46551]: W: Recovering by keeping our previous LD_LIBRARY_PATH
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-04-01 23:21:55] Startup - updater built Mar 27 2026 01:49:55
[2026-04-01 23:21:55] Startup - Steam Client launched with: '/home/shiba/.local/share/Steam/steamrt64/steam' '-srt-logger-opened'
[2026-04-01 23:21:55] Opted in to client beta 'publicbeta' via beta file
You are in the 'publicbeta' client beta.
04/01 23:21:55 minidumps folder is set to /tmp/dumps
04/01 23:21:55 Init: Installing breakpad exception handler for appid(steam)/version(1774577504)/tid(46586)
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2026-04-01 23:21:55] Process started with command-line: '/home/shiba/.local/share/Steam/steamrt64/steam' '-child-update-ui' '-child-update-ui-socket' '8' '-srt-logger-opened'
04/01 23:21:55 minidumps folder is set to /tmp/dumps
[2026-04-01 23:21:55] Using update UI: console
04/01 23:21:55 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(46588)
[2026-04-01 23:21:55] Create window
[2026-04-01 23:21:55] Loading cached metrics from disk (/home/shiba/.local/share/Steam/package/steam_client_metrics.bin)
[2026-04-01 23:21:55] Using the following download hosts for Public, Realm steamglobal
[2026-04-01 23:21:55] 1. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2026-04-01 23:21:55] 2. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 400, source = 'update_hosts_cached.vdf'
[2026-04-01 23:21:55] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2026-04-01 23:21:55] Verifying installation...
[2026-04-01 23:21:55] Verifying file sizes only
[2026-04-01 23:21:55] Set percent complete: 0
[2026-04-01 23:21:55] Set percent complete: -1
[2026-04-01 23:21:55] Set status message: Verifying installation...
[----] Verifying installation...
[2026-04-01 23:21:55] Verification complete
UpdateUI: skip show logo
ReexecToLauncher: opted into beta
ReexecToLauncher: opted into steamrt3 client
ReexecToLauncher: don't have a valid steamrt64/steam executable
ReexecToLauncher: proceeding in current environment
[2026-04-01 23:21:55] Destroy window

Steam logging initialized: directory: /home/shiba/.local/share/Steam/logs

[2026-04-01 23:21:55] ProcessNextMessage: socket disconnected
[2026-04-01 23:21:55] No more messages are expected - exiting
XOpenIM() failed, LANG = en_US.UTF-8
XOpenIM() failed, LANG = en_US.UTF-8ERROR: unsafe call to unsetenv count:1 var:'DESKTOP_STARTUP_ID'
steam-runtime-launcher-service[46369]: I: Running spawn command lspci
XRRGetOutputInfo Workaround: initialized with override: 0 real: (nil)
Error: XRRGetOutputInfo() is not available
04/01 23:21:55 minidumps folder is set to /tmp/dumps
04/01 23:21:55 Init: Installing breakpad exception handler for appid(steamsysinfo)/version(1774577504)/tid(46607)
Running query: 1 - GpuTopology
Response: gpu_topology {
  gpus {
    id: 1
    name: "AMD Radeon RX 6700 XT (RADV NAVI22)"
    vram_size_bytes: 12868124672
    driver_id: k_EGpuDriverId_MesaRadv
    driver_version_major: 26
    driver_version_minor: 0
    driver_version_patch: 99
    luid: 0
  }
  gpus {
    id: 2
    name: "llvmpipe (LLVM 21.1.8, 256 bits)"
    vram_size_bytes: 3221225472
    driver_id: k_EGpuDriverId_MesaLLVMPipe
    driver_version_major: 26
    driver_version_minor: 0
    driver_version_patch: 99
    luid: 0
  }
  default_gpu_id: 1
}

Exit code: 0
Saving response to: /tmp/steamjfDDFo - 115 bytes
steam-runtime-launcher-service[46369]: I: Running spawn command lspci
Error: XRRGetOutputInfo() is not available
04/01 23:21:55 minidumps folder is set to /tmp/dumps
[0401/232155.679783:ERROR:context.cc(107)] The browser_subprocess_path directory (./steamwebhelper) is not an absolute path. Defaulting to empty.
[0401/232155.679934:ERROR:check.cc(376)] Check failed: false. NOTREACHED log messages are omitted in official builds. Sorry!
[0401/232155.694084:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[0401/232155.694113:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1774576197
[0401/232155.694115:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[0401/232155.694116:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[0401/232155.694117:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
[0401/232155.712085:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[0401/232155.712123:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1774577504
[0401/232155.712125:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[0401/232155.712126:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[0401/232155.712127:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
[0401/232155.712281:ERROR:check.cc(376)] Check failed: false. NOTREACHED log messages are omitted in official builds. Sorry!
[0401/232155.712912:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[0401/232155.712952:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1774577504
[0401/232155.712954:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[0401/232155.712955:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[0401/232155.712956:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
[0401/232155.713116:ERROR:check.cc(376)] Check failed: false. NOTREACHED log messages are omitted in official builds. Sorry!
MESA-LOADER: failed to open dri: /usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu/gbm:/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/gbm, suffix _gbm)
[0401/232155.880841:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[0401/232155.880877:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1774577504
[0401/232155.880878:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[0401/232155.880880:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[0401/232155.880881:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
[0401/232155.881020:ERROR:check.cc(376)] Check failed: false. NOTREACHED log messages are omitted in official builds. Sorry!
[46627:46736:0401/232155.894337:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[46627:46736:0401/232155.894526:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[46627:46736:0401/232155.894708:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[46627:46627:0401/232156.919931:ERROR:atom_cache.cc(229)] Add STEAM_GAME to kAtomsToCache

ProtonFixes[21182] WARN: Skipping fix execution. We are probably running a unit test.
ProtonFixes[21182] WARN: Skipping fix execution. We are probably running a unit test.
Fossilize INFO: Overriding serialization path: "/home/shiba/.local/share/Steam/shader_cache_temp_dir_d3d12_64/fozpipelinesv6/steamapprun_pipeline_cache".
[20416:16:0401/225009.988148:ERROR:ffmpeg_common.cc(959)] Unsupported pixel format: -1
chdir "/home/shiba/.local/share/Steam/steamapps/common/Counter-Strike Global Offensive"
ERROR: ld.so: object '/home/shiba/.local/share/Steam/steamrt32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
/usr/bin/steam-runtime-launch-client: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
Game Recording - would start recording game 730, but recording for this game is disabled
Adding process 21442 for gameID 730
Game Recording - game stopped [gameid=730]
Removing process 21442 for gameID 730
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10-cachyos, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`
```
### Notify maintainers

@Atemu
@K900
@mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505824
