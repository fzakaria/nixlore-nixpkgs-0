From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 04 Jan 2026 16:08:54 +0000
Message-ID: <437992.c3708212784@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3708212784
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi: I tried your package `inputs.nixohess.packages.x86_64-linux.stremio-linux-shell` on NixOS unstable.

On first run of stremio, I get this error:
```
⋉ stremio 
2026-01-04T15:57:25.264627Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so.0`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so.0: cannot open shared object fil 
2026-01-04T15:57:25.264665Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so: cannot open shared object file: N 

thread 'main' (96664) panicked at /build/cargo-vendor-dir/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
On second launch of stremio, my PC completely hangs and I have to reboot it.

My system:
```
 OS -> NixOS
├ -> yarara 26.05 (Yarara)
├ -> Linux 6.18.0-cachyos
├󰏖 -> 2747 (nix-system), 360 (nix-user), 11 (flatpak-system), 10 (flatpak-user)
└ -> bash 5.3.3

 DE/WM -> Muffin (X11)
├󰧨 -> lightdm 1.32.0 (X11)
├󰉼 -> New-Minty (Mint-Y)
├󰀻 -> Numix-Circle-Light [GTK2/3/4]
├ -> wavesrv.x64
└󰸉 -> yw2d4z5i04730wf8zrirdxs21h7n83fz-pexels-photo-842711.jpeg

󰌢 PC -> MS-7E12 (1.0)
├󰻠 -> AMD Ryzen 7 7800X3D | 44.0°C
├󰍛 -> NVIDIA GeForce RTX 4070 | 
├ -> 735.50 GiB / 914.41 GiB (80%) - ext4
├ -> 851.09 GiB / 931.01 GiB (91%) - fuseblk
├󰑭 -> 5.96 GiB / 62.47 GiB (10%)
├󰓡 -> Disabled
├󰅐 -> 3 hours, 47 mins
└󰍹 -> 2560x1440 @ 1.5x in 27", 144 Hz [External]

 SOUND -> Blackwire C5220 headset (remote control and 3.5mm audio adapter) Digital Stereo (IEC958) (65%)

  Desktop: Cinnamon v: 6.6.3 Distro: NixOS 26.05 (Yarara)
  Device-1: NVIDIA AD104 [GeForce RTX 4070] driver: nvidia v: 590.48.01
  Device-1: Realtek RTL8125 2.5GbE driver: r8169
  Device-2: MEDIATEK MT7922 802.11ax PCI Express Wireless Network Adapter
  Display: x11 server: X.org v: 1.21.1.20 driver: X: loaded: modesetting
  Host: ulysses-desktop Kernel: 6.18.0-cachyos arch: x86_64 bits: 64
Info:
  Info: Tools: api: vulkaninfo gpu: amdgpu_top,nvidia-smi x11: xprop,xrandr
  Info: 8-core AMD Ryzen 7 7800X3D [MT MCP] speed (MHz): avg: 4135
  Type: Desktop Mobo: Micro-Star model: MAG X670E TOMAHAWK WIFI (MS-7E12)

nix (Determinate Nix 3.15.1) 2.33.0
```
