From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 14 Jan 2026 19:26:53 +0000
Message-ID: <468728.c3751231035@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3751231035
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze  I only encounter a complete system hang/unrecoverable crash when launching stremio. I don't encounter crashes or instability with any other package I use in NixOS unstable. The stremio crash only occurs between 33% and 50% of the launches, not all the time.

Here is my system info:
```

 OS -> NixOS
├ -> yarara 26.05 (Yarara)
├ -> Linux 6.18.0-cachyos
├󰏖 -> 2750 (nix-system), 360 (nix-user), 11 (flatpak-system), 10 (flatpak-user)
└ -> bash 5.3.3

 DE/WM -> Muffin (X11)
├󰧨 -> lightdm 1.32.0 (X11)
├󰉼 -> New-Minty (Mint-Y)
├󰀻 -> Numix-Circle-Light [GTK2/3/4]
├ -> .gnome-terminal

󰌢 PC -> MS-7E12 (1.0)
├󰻠 -> AMD Ryzen 7 7800X3D | 50.8°C
├󰍛 -> NVIDIA GeForce RTX 4070 | 
├ -> 703.59 GiB / 914.41 GiB (77%) - ext4
├ -> 851.09 GiB / 931.01 GiB (91%) - fuseblk
├󰑭 -> 3.33 GiB / 62.47 GiB (5%)
├󰓡 -> Disabled
├󰅐 -> 29 seconds
└󰍹 -> 2560x1440 @ 1.5x in 27", 144 Hz [External]

 SOUND -> Blackwire C5220 headset (remote control and 3.5mm audio adapter) Dig)

  Desktop: Cinnamon v: 6.6.4 Distro: NixOS 26.05 (Yarara)
  Device-1: NVIDIA AD104 [GeForce RTX 4070] driver: nvidia v: 590.48.01
  Device-1: Realtek RTL8125 2.5GbE driver: r8169
  Device-2: MEDIATEK MT7922 802.11ax PCI Express Wireless Network Adapter
  Display: x11 server: X.org v: 1.21.1.20 driver: X: loaded: modesetting
  Host: ulysses-desktop Kernel: 6.18.0-cachyos arch: x86_64 bits: 64
Info:
  Info: Tools: api: vulkaninfo gpu: amdgpu_top,nvidia-smi x11: xprop,xrandr
  Info: 8-core AMD Ryzen 7 7800X3D [MT MCP] speed (MHz): avg: 4785
  Type: Desktop Mobo: Micro-Star model: MAG X670E TOMAHAWK WIFI (MS-7E12)

nix (Determinate Nix 3.15.1) 2.33.0

```
And here is the output of RUST_BACKTRACE=full stremio when I get lucky and my PC does not crash:
```
⋉ RUST_BACKTRACE=full stremio
2026-01-14T19:22:15.251076Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so.0`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so.0: cannot open shared object file: No such file or directory" })    
2026-01-14T19:22:15.251118Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so: cannot open shared object file: No such file or directory" })    

thread 'main' (3876) panicked at /build/stremio-linux-shell-1.0.0-beta.13-vendor/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
stack backtrace:
   0:     0x55929d51179c - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h97fb6610f56dfc08
   1:     0x55929d54f99f - core::fmt::write::h9136135b32f30016
   2:     0x55929d52ad6d - std::io::Write::write_fmt::h88f642fc161ea70b
   3:     0x55929d50f493 - std::sys::backtrace::BacktraceLock::print::hdc1d1cbac2d2f5bf
   4:     0x55929d52677c - std::panicking::default_hook::{{closure}}::h324e042fbf76f6d6
   5:     0x55929d52665c - std::panicking::default_hook::h5897f072e00526e4
   6:     0x55929d5269e1 - std::panicking::panic_with_hook::hf5deea2fc5d79056
   7:     0x55929d51012a - std::panicking::panic_handler::{{closure}}::h3678cfe4e749a213
   8:     0x55929d50f5a9 - std::sys::backtrace::__rust_end_short_backtrace::hf98377857d9e9cf7
   9:     0x55929d52263d - __rustc[bd3b3f48d2381c32]::rust_begin_unwind
  10:     0x55929cf49770 - core::panicking::panic_fmt::hf6e3d461535f5ca9
  11:     0x55929cf48fbb - core::option::expect_failed::hda83b9e0707f03cf
  12:     0x55929d4ee1b5 - xkbcommon_dl::x11::xkbcommon_x11_handle::h1000dd73e4484912
  13:     0x55929d3c201e - std::sync::poison::once::Once::call_once_force::{{closure}}::hd84e4eaeace29c31
  14:     0x55929cf47b57 - std::sys::sync::once::futex::Once::call::h9be16745670eaae0
  15:     0x55929cf3ed7a - std::sync::once_lock::OnceLock<T>::initialize::he92268a76b112d1e
  16:     0x55929d3e00b6 - winit::platform_impl::linux::common::xkb::Context::from_x11_xkb::h52cb990152527ad3
  17:     0x55929d046f81 - winit::platform_impl::linux::x11::EventLoop<T>::new::h40ee62f5103bd1a3
  18:     0x55929cfef7ee - stremio_linux_shell::main::h083c688c6507456d
  19:     0x55929d07dfb6 - std::sys::backtrace::__rust_begin_short_backtrace::he9fba5b30dd33739
  20:     0x55929d07d75c - std::rt::lang_start::{{closure}}::hb7bb3586e361d47c
  21:     0x55929d523b35 - std::rt::lang_start_internal::h1536f6da427acac8
  22:     0x55929d002cdd - main
  23:     0x7f7af082a4c5 - __libc_start_call_main
  24:     0x7f7af082a578 - __libc_start_main_alias_1
  25:     0x55929cf498b5 - _start
  26:                0x0 - <unknown>

```
