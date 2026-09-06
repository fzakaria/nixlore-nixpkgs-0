From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Sun, 06 Sep 2026 18:31:31 +0000
Message-ID: <544808.c5561271020@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5561271020
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin Weird, I just checked it again and it builds and runs correctly on my machine.

```
nixpkgs git:(fastmail/1.5.1) export NIXPKGS_ALLOW_UNFREE=1
➜  nixpkgs git:(fastmail/1.5.1) nix-build -A fastmail-desktop
/nix/store/xskgizpkmk2jl2npgigb1z9lvgpd69ma-fastmail-desktop-1.7.0
➜  nixpkgs git:(fastmail/1.5.1) ./result/bin/fastmail
[2026-09-06T18:12:26.478Z] [info] Checking for cached environment config...
[2026-09-06T18:12:26.478Z] [info] Found cached config.
[2026-09-06T18:12:26.479Z] [info] Attempting to fetch remote config...
[2026-09-06T18:12:26.505Z] [error] (node:166794) [SharpElectronLinux] Warning: Binaries provided by Electron for use on Linux may be incompatible with sharp - see https://sharp.pixelplumbing.com/install#electron-and-linux
(Use `electron --trace-warnings ...` to show where the warning was created)
[2026-09-06T18:12:26.707Z] [info] dbus monitor process for org.freedesktop.portal.Settings exited with code -2
[166837:0906/151226.819480:ERROR:ui/ozone/platform/wayland/gpu/wayland_surface_factory.cc:249] '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
[166794:0906/151226.984998:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:277] Unable to set image transfer function.
[166794:0906/151226.985011:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:195] Failed to populate image description for color space {primaries:BT709, transfer:SRGB, matrix:RGB, range:FULL}
[2026-09-06T18:12:27.104Z] [info] Successfully fetched and cached new config.
[2026-09-06T18:12:27.104Z] [info] Current version: 1.7.0
[2026-09-06T18:12:27.104Z] [info] Min version: 0.0.1

nixpkgs git:(fastmail/1.5.1) LD_DEBUG=libs ./result/bin/fastmail 2>&1 | grep libstdc++
    168094:	find library=libstdc++.so.6 [0]; searching
    168094:	  trying file=/nix/store/fs6ingdw7raizv9byqk5cl4nvh8f40w4-llvm-21.1.8-lib/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/3cfcygkbamw4b9snazj1xl4x5snhf62c-elfutils-0.195/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/2gkqj0v0msfcagwf5ix199rf1lnwf2a1-expat-2.8.3/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/5qg70j0rzbxqlxlzrq87k4ksgzdwrwr6-libdrm-2.4.134/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/3vlnkr6z7hh86rrn087df45s4cfjxy65-libx11-1.8.13/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/j5ml0bwadkmxc6185ilixlw85ywagxgv-libxcb-1.17.0/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/qlagp5jfymn4mnmqq938cyc4fwcwim7z-libxshmfence-1.3.3/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/n4hapkgxwv4rfs0ar9zjkl9i8cf39cnb-lm-sensors-3.6.2/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/xcwclh5qgw2x6qc39x6ixara06xczzlw-zstd-1.5.7/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84/lib/libstdc++.so.6
    168094:	  trying file=/nix/store/0vqb1mcas5j8dv6bhbrshinlgsg6bvgi-gcc-15.3.0-lib/lib/libstdc++.so.6
    168094:	calling init: /nix/store/0vqb1mcas5j8dv6bhbrshinlgsg6bvgi-gcc-15.3.0-lib/lib/libstdc++.so.6
    168142:	find library=libstdc++.so.6 [0]; searching
    168142:	  trying file=/nix/store/2gkqj0v0msfcagwf5ix199rf1lnwf2a1-expat-2.8.3/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/rvnndr8z6j9ybgc7bfbrvbhylyf3wi5j-libdisplay-info-0.4.0/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/5qg70j0rzbxqlxlzrq87k4ksgzdwrwr6-libdrm-2.4.134/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/3vlnkr6z7hh86rrn087df45s4cfjxy65-libx11-1.8.13/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/j5ml0bwadkmxc6185ilixlw85ywagxgv-libxcb-1.17.0/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/qlagp5jfymn4mnmqq938cyc4fwcwim7z-libxshmfence-1.3.3/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/4hlgp6r4j5p6b2b9sxw01cba0x3fjxd6-systemd-minimal-libs-261.2/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/vjcwhp0milwa1jqy1inpjxrsh8hjrgwc-wayland-1.26.0/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/wj6zfk5xjqn27ix9n1adi23bkx4npg2z-libxcb-keysyms-0.4.1/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/xcwclh5qgw2x6qc39x6ixara06xczzlw-zstd-1.5.7/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84/lib/libstdc++.so.6
    168142:	  trying file=/nix/store/0vqb1mcas5j8dv6bhbrshinlgsg6bvgi-gcc-15.3.0-lib/lib/libstdc++.so.6
    168142:	calling init: /nix/store/0vqb1mcas5j8dv6bhbrshinlgsg6bvgi-gcc-15.3.0-lib/lib/libstdc++.so.6
```
Oh, I see what you mean since you are using nix shell. 
@nekowinston Any feedback regarding this?
