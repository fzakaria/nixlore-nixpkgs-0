From: "coglinks" <coglinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: steam fails to launch x86_64-linux
Date: Tue, 23 Dec 2025 22:29:04 +0000
Message-ID: <473691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473691
X-GitHub-Login: coglinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Steam does not launch when using its package when using nixpkgs-stable. But it works when using the one from nixpkgs-unstable.

It reports that the file`libc.so.6` is missing, which I tried to fix by using the following:

###### Manually adding the path

I looked for a path that contained it by using the `nix-locate` command:
```bash
$ nix-locate 'libc.so.6'
...
glibc.out                                     2,400,760 x /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
...
```
Adding `/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/` to path, and running steam still resulted in the same issue of missing `libc.so.6`.

######  Steam-run

I tried running steam by passing it as an argument to `steam-run`, but that did not make a difference.

###### Adding extra packages

I added `glibc` (tested the 32 bit and 64 bit binaries seperately) and `glib` packages to `nix-ld`'s libraries but that did not change anything either.

===

I confirmed all of the above by repeating it in a [basic NixOS configuration](https://github.com/coglinks/basic-nixos-config).

### Steps to reproduce

The whole configuration used for steam was:
```nix
programs.steam = {
  enable = true;
  package = <Unstable package of steam> # This is commented out when using the stable version
}
```
Before each run of the steam executable after rebuilding my nix configuration, I removed its related directories: `~/.steam`, `~/.steampid`, `~/.steampath`, `~/.local/share/Steam`. I also tested my DISPLAY environment variable and xwayland setup each time. Xwayland was tested using the `xeyes` x11 program using the following command:
```bash
nix-shell -p xeyes --run xeyes
```
Then execute steam.

### Expected behaviour

Steam opens it GUI and runs without failing.

### Screenshots

_No response_

### Relevant log output
```console
steam.sh[101061]: Running Steam on nixos 25.11 64-bit
steam.sh[101061]: STEAM_RUNTIME is enabled automatically
setup.sh[101119]: Steam runtime environment up-to-date!
steam.sh[101061]: warning: SDL_VIDEODRIVER='wayland' does not allow fallback, use 'wayland,x11' instead
steam.sh[101061]: Log already open
steam.sh[101061]: Error: You are missing the following 32-bit libraries, and Steam may not run:
libc.so.6

steam.sh[101061]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
SaveRegistryVDF
SaveRegistryVDF completed successfully
SaveRegistryVDF
SaveRegistryVDF completed successfully
[2025-12-24 00:28:57] Startup - updater built Dec 23 2025 00:47:59
[2025-12-24 00:28:57] Startup - Steam Client launched with: '/home/incogshift/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
12/24 00:28:57 minidumps folder is set to /tmp/dumps
12/24 00:28:57 Init: Installing breakpad exception handler for appid(steam)/version(1766451605)/tid(101479)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
SaveRegistryVDF
SaveRegistryVDF completed successfully
SaveRegistryVDF
SaveRegistryVDF completed successfully
[2025-12-24 00:28:57] Process started with command-line: '/home/incogshift/.local/share/Steam/ubuntu12_32/steam' '-child-update-ui' '-child-update-ui-socket' '8' '-srt-logger-opened'
12/24 00:28:57 minidumps folder is set to /tmp/dumps
[2025-12-24 00:28:57] Using update UI: xwin
12/24 00:28:57 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(101480)
[2025-12-24 00:28:57] Create window
[2025-12-24 00:28:57] Loading cached metrics from disk (/home/incogshift/.local/share/Steam/package/steam_client_metrics.bin)
[2025-12-24 00:28:57] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2025-12-24 00:28:57] Using the following download hosts for Public, Realm steamglobal
[2025-12-24 00:28:57] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-12-24 00:28:57] Checking for update on startup
[2025-12-24 00:28:57] Checking for available updates...
[2025-12-24 00:28:57] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2025-12-24 00:28:57] Manifest download: send request
[2025-12-24 00:28:57] Set percent complete: 0
[2025-12-24 00:28:57] Set status message: Checking for available updates...
[2025-12-24 00:28:57] Set percent complete: -1
[2025-12-24 00:28:57] Manifest download: waiting for download to finish
[2025-12-24 00:28:58] Manifest download: finished
[2025-12-24 00:28:58] Download skipped: /steam_client_ubuntu12 version 1766451605, installed version 1766451605, existing pending version 0
[2025-12-24 00:28:58] Nothing to do
[2025-12-24 00:28:58] Verifying installation...
[2025-12-24 00:28:58] Verifying all executable checksums
[2025-12-24 00:28:58] Set percent complete: -1
[2025-12-24 00:28:58] Set status message: Verifying installation...
[2025-12-24 00:28:58] Verification complete
UpdateUI: skip show logo
dlmopen /home/incogshift/.local/share/Steam/ubuntu12_32/steamui.so failed: /nix/store/59hmshs5ln1c3d4m20srdvq6d020pmsb-util-linux-minimal-2.41.2-lib/lib/libmount.so.1: file too short
dlmopen steamui.so failed: /nix/store/59hmshs5ln1c3d4m20srdvq6d020pmsb-util-linux-minimal-2.41.2-lib/lib/libmount.so.1: file too short
Failed to load steamui.so - dlerror(): (null)
[2025-12-24 00:28:58] Shutdown
[2025-12-24 00:28:58] Destroy window
[2025-12-24 00:28:58] Fatal error: Failed to load steamui.so
SaveRegistryVDF
SaveRegistryVDF completed successfully
```
### Additional context

Related issues: #428938, #108163. They are all closed

### System metadata

fetching path input 'path:/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/incogshift/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/incogshift/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/incogshift/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/incogshift/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/incogshift/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zp4ccr3fvndjx0dznjg7yf49xh68bdzw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source`

### Notify maintainers

@jagajaga  @Atemu  @K900  @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473691
