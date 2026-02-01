From: "hereistheusername" <hereistheusername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5 cannot work properly on arm64 linux machines
Date: Sun, 01 Feb 2026 09:18:14 +0000
Message-ID: <485875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485875
X-GitHub-Login: hereistheusername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# fcitx5 cannot work properly on arm64 linux machines

I managed to install fcitx5 and rime on an old aarch64 Ubuntu 16.04 machine using Nix and applied the configuration below. However, from my tests it does not work reliably on aarch64 systems.
```nix
# flake.nix
{
  description = "My Home Manager configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      lib = nixpkgs.lib;
      system = "aarch64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
    in {
      homeConfigurations = {
        myprofile = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [ ./home.nix ];
        };
      };
    };
}
```
```nix
# home.nix
{ lib, pkgs, config, ... }:
let

in
{
    home = {
        packages = with pkgs; [
            hello
            cowsay
            lolcat
        ];

        username = "xinglanl";
        homeDirectory = "/home/xinglanl";
        stateVersion = "24.05";
    };

    i18n.inputMethod = {
        enable = true;
        type = "fcitx5";
        fcitx5 = {
        addons = with pkgs; [
            qt6Packages.fcitx5-chinese-addons
            qt6Packages.fcitx5-configtool
            fcitx5-rime
            fcitx5-gtk
            fcitx5-lua
        ];
        waylandFrontend = true;
        };
    };

    programs.home-manager.enable = true;
}
```
## aarch64 — Ubuntu 24.04 (Wayland)

On this machine the rime addon fails to load when using the Nix-built packages. The versions of fcitx5 and rime installed via apt work correctly, though.
```
OS: Ubuntu 24.04.2 LTS (Noble Numbat) aarch64
Kernel: Linux 6.1.75
Uptime: 4 days, 3 hours, 48 mins
Packages: 2633 (dpkg), 478 (nix-user), 58 (nix-default), 11 (snap)
Shell: bash 5.2.21
Display (CSO142E): 1920x1080 in 14", 60 Hz [Built-in]
WM: Mutter (Wayland)
WM Theme: Yaru
Theme: Yaru [GTK3]
Icons: Yaru [GTK3]
Cursor: DMZ-White
Terminal: /dev/pts/7
Memory: 3.40 GiB / 31.02 GiB (11%)
Swap: Disabled
Disk (/): 71.77 GiB / 938.30 GiB (8%) - ext4
Local IP (p2p0): 192.168.2.19/24
Battery: 100% [AC Connected]
Locale: C.UTF-8
```
```log
fcitx5 -dr
I2026-02-01 16:39:27.017981 instance.cpp:1416] Override Enabled Addons: {}
I2026-02-01 16:39:27.031352 instance.cpp:1417] Override Disabled Addons: {}
I2026-02-01 16:39:27.034442 addonmanager.cpp:204] Loaded addon imselector
I2026-02-01 16:39:27.036757 addonmanager.cpp:204] Loaded addon quickphrase
I2026-02-01 16:39:27.039254 addonmanager.cpp:204] Loaded addon xcb
I2026-02-01 16:39:27.043203 addonmanager.cpp:204] Loaded addon wayland
I2026-02-01 16:39:27.043740 addonmanager.cpp:204] Loaded addon waylandim
I2026-02-01 16:39:27.044933 keyboard.cpp:229] Attempting to load keyboard from: ["/nix/store/r7fj2x9w9hw0p7026j1r00pbsnabdlhk-xkeyboard-config-2.46/etc/X11/xkb"] Rule: evdev           <--- Im also curious whether it's Ok with `waylandFrontend = true;`
I2026-02-01 16:39:27.053273 addonmanager.cpp:204] Loaded addon keyboard
I2026-02-01 16:39:27.053723 addonmanager.cpp:204] Loaded addon clipboard
I2026-02-01 16:39:27.054712 addonmanager.cpp:204] Loaded addon pinyinhelper
I2026-02-01 16:39:27.056061 addonmanager.cpp:204] Loaded addon luaaddonloader
I2026-02-01 16:39:27.058415 addonmanager.cpp:204] Loaded addon dbus
I2026-02-01 16:39:27.061163 addonmanager.cpp:204] Loaded addon ibusfrontend
I2026-02-01 16:39:27.063160 addonmanager.cpp:204] Loaded addon imeapi
I2026-02-01 16:39:27.063693 addonmanager.cpp:204] Loaded addon unicode
I2026-02-01 16:39:27.064887 addonmanager.cpp:204] Loaded addon dbusfrontend
I2026-02-01 16:39:27.097011 addonmanager.cpp:204] Loaded addon fcitx4frontend
I2026-02-01 16:39:27.097753 addonmanager.cpp:204] Loaded addon xim
I2026-02-01 16:39:27.150557 inputmethodmanager.cpp:210] Found 748 input method(s) in addon keyboard
I2026-02-01 16:39:27.151878 addonmanager.cpp:204] Loaded addon kimpanel
I2026-02-01 16:39:27.152401 addonmanager.cpp:204] Loaded addon virtualkeyboard
I2026-02-01 16:39:27.184956 classicui.cpp:111] Created classicui for wayland display:
I2026-02-01 16:39:27.185023 addonmanager.cpp:204] Loaded addon classicui
I2026-02-01 16:39:27.186016 addonmanager.cpp:204] Loaded addon notificationitem
I2026-02-01 16:39:27.186828 addonmanager.cpp:204] Loaded addon notifications
I2026-02-01 16:39:27.190905 dbusmodule.cpp:841] Service name change: org.fcitx.Fcitx5  :1.346
I2026-02-01 16:39:27.192324 kimpanel.cpp:116] Kimpanel new owner:
I2026-02-01 16:39:27.192378 virtualkeyboard.cpp:218] VirtualKeyboard new owner:
I2026-02-01 16:39:27.192542 portalsettingmonitor.cpp:97] A new portal show up, start a new query.
I2026-02-01 16:39:27.192628 portalsettingmonitor.cpp:97] A new portal show up, start a new query.
E2026-02-01 16:39:28.306726 addonmanager.cpp:195] Failed to find addon loader for: InputMethod      <-- HERE IS THE PROBLEM
I2026-02-01 16:39:28.306779 addonmanager.cpp:200] Could not load addon rime                         <-- HERE IS THE PROBLEM
```
### aarch64 — Ubuntu 16.04 (X11)

To reproduce the target environment I created a virtual machine. Building and running fcitx5 there produces no errors, and the log indicates the rime addon loads successfully. Despite that, I cannot switch to rime or input Chinese.

### x86_64 tests

With only minor changes, the same configuration works on x86_64 Ubuntu 18.04 (X11). And I also see `i18n.inputMethod` works on other x86_64 machines (wayland) when checking tutorial videos.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485875
