From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: fails to load Vulkan ICD (NVIDIA), causing crash and OOM-like behavior + gamemode errors.
Date: Thu, 04 Dec 2025 23:06:00 +0000
Message-ID: <467942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467942
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am using the proprietary NVIDIA driver (580.105.08) and Wayland (KDE Plasma/Niri). I am experiencing a critical failure when attempting to launch WINE/Proton games (Elden Ring, Sekiro) using the Nixpkgs version of `lutris`.

**The problem does NOT occur when using:**
1.  Nixpkgs version of **`bottles`** (WINE manager).
2.  Nixpkgs native **`vkcube`** (Vulkan test utility).
3.  Flatpak version of **`lutris`**.

This indicates the system-level Vulkan configuration is correct, but the **`lutris` package encapsulation in Nixpkgs is faulty.**

### Problem Breakdown (Three-Fold Failure)

#### 1. The Primary Fatal Error (Vulkan):

The log clearly shows that `vulkaninfo` fails because the Vulkan ICD provided by the NVIDIA driver cannot be found within the `lutris` execution environment.

#### 2. The Secondary Fatal Error (Log spam):

WINE process enters a loop where it constantly attempts to load `libgamemode.so` (which is also missing from the `lutris` environment's path).

This generates a massive load of logs output: `gamemodeauto: dlopen failed... libgamemode.so: cannot open shared object file: No such file or directory`

#### 3. The Tertiary Bug: OOM/Crash in Nixpkgs Lutris (The unique failure).




### Steps to reproduce

1.  Use NixOS with NVIDIA Proprietary Driver and Wayland (e.g., KDE, Niri).
2.  Launch `lutris` via `nix run` or `home.packages`.
3.  Launch a WINE game (e.g., Elden Ring, Sekiro) via Nixpkgs `lutris`.

### Expected behaviour

`lutris` should be able to successfully start the WINE environment and correctly use the Vulkan ICD of NVIDIA

### Screenshots

_No response_

### Relevant log output

```console
/run/current-system/sw/bin/ldconfig: Can't open cache file /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/etc/ld.so.cache
: No such file or directory
2025-12-05 05:51:26,616: ['/run/current-system/sw/bin/ldconfig', '-p'] command failed: Command '['/run/current-system/sw/bin/ldconfig', '-p']' returned non-zero exit status 1.
2025-12-05 05:51:27,369: The Battle.net source is unavailable because Google protobuf could not be loaded: Descriptors cannot be created directly.
If this call came from a _pb2.py file, your generated code is out of date and must be regenerated with protoc >= 3.19.0.
If you cannot immediately regenerate your protos, some other possible workarounds are:
 1. Downgrade the protobuf package to 3.20.x or lower.
 2. Set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python (but this will use pure-Python parsing and will be much slower).

More information: https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
2025-12-05 05:51:27,524: Starting Lutris 0.5.19
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/./vulkaninfo.h:573:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
2025-12-05 05:51:27,532: ['vulkaninfo', '--summary'] command failed: Command '['vulkaninfo', '--summary']' returned non-zero exit status 1.
2025-12-05 05:51:27,696: "card1" is NVIDIA Corporation GA106M [GeForce RTX 3060 Mobile / Max-Q] (10de:2560 17aa:3803 nvidia) Driver 580.105.08
2025-12-05 05:51:27,696: i386 libGL.so.1 missing (needed by opengl)
2025-12-05 05:51:27,696: x86_64 libGL.so.1 missing (needed by opengl)
2025-12-05 05:51:27,696: i386 libvulkan.so.1 missing (needed by vulkan)
2025-12-05 05:51:27,696: x86_64 libvulkan.so.1 missing (needed by vulkan)
2025-12-05 05:51:27,696: i386 libgnutls.so.30 missing (needed by gnutls)
2025-12-05 05:51:27,696: x86_64 libgnutls.so.30 missing (needed by gnutls)
2025-12-05 05:51:27,697: Vulkan is not available or your system isn't Vulkan capable

( ... )

utris-wrapper: sekirou
Started initial process 10850 from **gamemoderun** /home/chell/.local/share/lutris/runtime/umu/umu-run /home/chell/wdnmd/sekiro/GAME/Sekiro/sekiro.exe

( ... )

[umu.__main__:78] DEBUG: PKG_CONFIG_PATH=/usr/lib/pkgconfig
[umu.__main__:78] DEBUG: PYTHONNOUSERSITE=1
[umu.__main__:78] DEBUG: NIXPKGS_ALLOW_UNFREE=1
[umu.__main__:78] DEBUG: PKG_CONFIG_PATH=/usr/lib/pkgconfig

( ... )

[umu.umu_run:663] DEBUG: prctl exited with status: 0
pressure-vessel-wrap[10874]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
/nix/store/x70hpiqz3bb7kzs5bblncpxaw32qwzj5-libproxy-0.5.11/lib/libproxy/libpxbackend-1.0.so: undefined symbol: g_strv_builder_unref
Failed to load module: /nix/store/q5046aa23sldd6df18i09d6jhsj1q53a-glib-networking-2.80.1/lib/gio/modules/libgiolibproxy.so
/home/chell/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libgnutls.so.30: version `GNUTLS_3_6_3' not found (required by /nix/store/q5046aa23sldd6df18i09d6jhsj1q53a-glib-networking-2.80.1/lib/gio/modules/libgiognutls.so)
Failed to load module: /nix/store/q5046aa23sldd6df18i09d6jhsj1q53a-glib-networking-2.80.1/lib/gio/modules/libgiognutls.so
/nix/store/q5046aa23sldd6df18i09d6jhsj1q53a-glib-networking-2.80.1/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/q5046aa23sldd6df18i09d6jhsj1q53a-glib-networking-2.80.1/lib/gio/modules/libgiognomeproxy.so
/nix/store/3j2ykpv97m3jw2488xpad5g48wp8x7yd-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/3j2ykpv97m3jw2488xpad5g48wp8x7yd-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/npcl5chry4r5akhrdi5703sv74bg3rkb-gvfs-1.58.0/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_static_name
Failed to load module: /nix/store/npcl5chry4r5akhrdi5703sv74bg3rkb-gvfs-1.58.0/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/npcl5chry4r5akhrdi5703sv74bg3rkb-gvfs-1.58.0/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_static_name
Failed to load module: /nix/store/npcl5chry4r5akhrdi5703sv74bg3rkb-gvfs-1.58.0/lib/gio/modules/libgvfsdbus.so
gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory
gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory

( ... )

wine: Unhandled page fault on read access to 00007007FFAA7320 at address 00006FFFFFF44FBE (thread 0050)


wine: Unhandled page fault on read access to 00007007FFAA7320 at address 00006FFFFFF44FBE (thread 0050)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/467942
