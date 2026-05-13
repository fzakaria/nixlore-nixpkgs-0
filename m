From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: switch consumers from mesa-demos to mesa-utils
Date: Wed, 13 May 2026 22:59:52 +0000
Message-ID: <519946.patch.b35226a5c5c7@nixpkgs.nixlore.dev>
In-Reply-To: <519946@nixpkgs.nixlore.dev>
References: <519946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946/commits/b35226a5c5c7036c22cd20deff19bbf72e282305
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing consumers of mesa-demos in nixpkgs were reaching for the
utility binaries (glxinfo, glxgears, eglinfo, vkgears, etc.), not the
demos — confirmed by inline comments (`# eglinfo`, `# glxinfo + vkgears
for benchmark`, `# glxgears`, `# For glinfo and wayland-info`) and by
kinfocenter's explicit `lib.getExe' mesa-demos "glxinfo"` / `"eglinfo"`
calls.

Switch the individual package consumers to `mesa-utils` so they pull in
only the utilities they actually need, not the full demo tree. The
graphical installation ISO and `profiles/graphical` keep using
`mesa-demos`, since those images already include a broad set of tools
and the demos are useful in that context.

Updated:
- NixOS: budgie DM, miracle-wm/miriway/sway/swayfx/turbovnc-headless-server tests.
- pkgs: android-studio, kodi, corectrl, gpu-viewer, hardinfo2, inxi,
  lutris-unwrapped, mangojuice, opengamepadui, playonlinux, quickemu,
  zoom-us, hw-probe, kinfocenter.
- top-level: driversi686Linux now exposes 32-bit mesa-utils instead of
  mesa-demos so 32-bit glxinfo remains reachable.

Assisted-by: claude-code with claude-opus-4-7[1m]-xhigh
---
 nixos/modules/services/desktop-managers/budgie.nix | 2 +-
 nixos/tests/miracle-wm.nix                         | 2 +-
 nixos/tests/miriway.nix                            | 2 +-
 nixos/tests/sway.nix                               | 2 +-
 nixos/tests/swayfx.nix                             | 2 +-
 nixos/tests/turbovnc-headless-server.nix           | 2 +-
 pkgs/applications/editors/android-studio/linux.nix | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix         | 6 +++---
 pkgs/by-name/co/corectrl/package.nix               | 6 +++---
 pkgs/by-name/gp/gpu-viewer/package.nix             | 4 ++--
 pkgs/by-name/ha/hardinfo2/package.nix              | 4 ++--
 pkgs/by-name/in/inxi/package.nix                   | 4 ++--
 pkgs/by-name/lu/lutris-unwrapped/package.nix       | 4 ++--
 pkgs/by-name/ma/mangojuice/package.nix             | 4 ++--
 pkgs/by-name/op/opengamepadui/package.nix          | 4 ++--
 pkgs/by-name/pl/playonlinux/package.nix            | 4 ++--
 pkgs/by-name/qu/quickemu/package.nix               | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                | 2 +-
 pkgs/kde/plasma/kinfocenter/default.nix            | 6 +++---
 pkgs/tools/system/hw-probe/default.nix             | 4 ++--
 pkgs/top-level/all-packages.nix                    | 2 +-
 21 files changed, 37 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/budgie.nix b/nixos/modules/services/desktop-managers/budgie.nix
index 807d6b019b72..5e011615ea5b 100644
--- a/nixos/modules/services/desktop-managers/budgie.nix
+++ b/nixos/modules/services/desktop-managers/budgie.nix
@@ -200,7 +200,7 @@ in
         gammastep
         grim
         killall
-        mesa-demos # eglinfo
+        mesa-utils # eglinfo
         slurp
         swaybg
         swayidle
diff --git a/nixos/tests/miracle-wm.nix b/nixos/tests/miracle-wm.nix
index cb51baba5d2a..36b1194a0e42 100644
--- a/nixos/tests/miracle-wm.nix
+++ b/nixos/tests/miracle-wm.nix
@@ -54,7 +54,7 @@
         };
 
         systemPackages = with pkgs; [
-          mesa-demos
+          mesa-utils
           wayland-utils
           foot
           alacritty
diff --git a/nixos/tests/miriway.nix b/nixos/tests/miriway.nix
index d5b146ed6dc5..0ae29f21be4f 100644
--- a/nixos/tests/miriway.nix
+++ b/nixos/tests/miriway.nix
@@ -48,7 +48,7 @@
         };
 
         systemPackages = with pkgs; [
-          mesa-demos
+          mesa-utils
           wayland-utils
           foot
           alacritty
diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 6427d688db7d..886ec1f26a8c 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -21,7 +21,7 @@
       environment = {
         # For glinfo and wayland-info:
         systemPackages = with pkgs; [
-          mesa-demos
+          mesa-utils
           wayland-utils
           alacritty
         ];
diff --git a/nixos/tests/swayfx.nix b/nixos/tests/swayfx.nix
index a8f0bd7378dd..9ca91eb14703 100644
--- a/nixos/tests/swayfx.nix
+++ b/nixos/tests/swayfx.nix
@@ -20,7 +20,7 @@
     environment = {
       # For glinfo and wayland-info:
       systemPackages = with pkgs; [
-        mesa-demos
+        mesa-utils
         wayland-utils
         alacritty
       ];
diff --git a/nixos/tests/turbovnc-headless-server.nix b/nixos/tests/turbovnc-headless-server.nix
index 585fe0a350e9..046ea6c3272c 100644
--- a/nixos/tests/turbovnc-headless-server.nix
+++ b/nixos/tests/turbovnc-headless-server.nix
@@ -10,7 +10,7 @@
     {
 
       environment.systemPackages = with pkgs; [
-        mesa-demos
+        mesa-utils
         procps # for `pkill`, `pidof` in the test
         scrot # for screenshotting Xorg
         turbovnc
diff --git a/pkgs/applications/editors/android-studio/linux.nix b/pkgs/applications/editors/android-studio/linux.nix
index 7a79ab2d3bd9..6afe84721e6c 100644
--- a/pkgs/applications/editors/android-studio/linux.nix
+++ b/pkgs/applications/editors/android-studio/linux.nix
@@ -38,7 +38,7 @@
   libx11,
   libxcb,
   libxkbcommon,
-  mesa-demos,
+  mesa-utils,
   libxcb-wm,
   libxcb-render-util,
   libxcb-keysyms,
@@ -122,7 +122,7 @@ let
 
             # For Android emulator
             file
-            mesa-demos
+            mesa-utils
             pciutils
             setxkbmap
 
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index e430e42397d4..7fbcb45de2d5 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -68,7 +68,7 @@
   bzip2,
   zip,
   unzip,
-  mesa-demos,
+  mesa-utils,
   libcec,
   libcec_platform,
   dcadec,
@@ -330,7 +330,7 @@ stdenv.mkDerivation (
       bzip2
       zip
       unzip
-      mesa-demos
+      mesa-utils
       libcec
       libcec_platform
       dcadec
@@ -488,7 +488,7 @@ stdenv.mkDerivation (
             lib.makeBinPath (
               [
                 python3Packages.python
-                mesa-demos
+                mesa-utils
               ]
               ++ lib.optional x11Support xdpyinfo
               ++ lib.optional sambaSupport samba
diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
index fdeaddbd30ab..2cec56a72d57 100644
--- a/pkgs/by-name/co/corectrl/package.nix
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -7,7 +7,7 @@
   lib,
   libdrm,
   kdePackages,
-  mesa-demos,
+  mesa-utils,
   polkit,
   procps,
   pugixml,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qtsvg
     kdePackages.qttools
     kdePackages.quazip
-    mesa-demos
+    mesa-utils
     polkit
     procps
     pugixml
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeInputs = [
     hwdata
-    mesa-demos
+    mesa-utils
     procps
     util-linux
     vulkan-tools
diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index 77a88315c418..71f3b91bb058 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -20,7 +20,7 @@
   python3,
   clinfo,
   lsb-release,
-  mesa-demos,
+  mesa-utils,
   vdpauinfo,
 
   # passthru
@@ -69,7 +69,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         lib.makeBinPath [
           clinfo
           lsb-release
-          mesa-demos
+          mesa-utils
           vdpauinfo
           vulkan-tools
         ]
diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index a91f768a4cfa..a5b1a5dfb64a 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -37,7 +37,7 @@
   dmidecode,
   gawk,
   iperf,
-  mesa-demos,
+  mesa-utils,
   sysbench,
   udisks,
   vulkan-tools,
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
   runtimeDeps = [
     # system stats
     dmidecode
-    mesa-demos # glxinfo + vkgears for benchmark
+    mesa-utils # glxinfo + vkgears for benchmark
 
     # display info
     vulkan-tools # vulkaninfo
diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index 5ac6b51c1ede..50fb0b1ed68c 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -25,7 +25,7 @@
   upower,
   pciutils,
   withRecommendedDisplayInformationPrograms ? withRecommends,
-  mesa-demos,
+  mesa-utils,
   xrandr,
   xprop,
   xdpyinfo,
@@ -50,7 +50,7 @@ let
     pciutils
   ];
   recommendedDisplayInformationPrograms = lib.optionals withRecommendedDisplayInformationPrograms [
-    mesa-demos
+    mesa-utils
     xdpyinfo
     xprop
     xrandr
diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index be15aa871010..ede310fdc984 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -24,7 +24,7 @@
   xrandr,
   pciutils,
   psmisc,
-  mesa-demos,
+  mesa-utils,
   vulkan-tools,
   pulseaudio,
   p7zip,
@@ -47,7 +47,7 @@ let
     xrandr
     pciutils
     psmisc
-    mesa-demos
+    mesa-utils
     vulkan-tools
     pulseaudio
     p7zip
diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 85baeb2c27be..a7ae1a31a67e 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -17,7 +17,7 @@
   wrapGAppsHook4,
 
   mangohud,
-  mesa-demos,
+  mesa-utils,
   vulkan-tools,
   vkbasalt,
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       path = lib.makeBinPath [
         mangohud
-        mesa-demos # glxgears
+        mesa-utils # glxgears
         pciutils # lspci
         vulkan-tools # vkcube
       ];
diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
index 8acb0ceb3b26..58a299cad523 100644
--- a/pkgs/by-name/op/opengamepadui/package.nix
+++ b/pkgs/by-name/op/opengamepadui/package.nix
@@ -9,7 +9,7 @@
   lib,
   libGL,
   libpulseaudio,
-  mesa-demos,
+  mesa-utils,
   nix-update-script,
   pkg-config,
   rustPlatform,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       runtimeDependencies = [
         gamescope
         hwdata
-        mesa-demos
+        mesa-utils
         udev
         upower
       ];
diff --git a/pkgs/by-name/pl/playonlinux/package.nix b/pkgs/by-name/pl/playonlinux/package.nix
index 442843f63e85..0b501f466d0c 100644
--- a/pkgs/by-name/pl/playonlinux/package.nix
+++ b/pkgs/by-name/pl/playonlinux/package.nix
@@ -8,7 +8,7 @@
   gnupg,
   icoutils,
   imagemagick,
-  mesa-demos,
+  mesa-utils,
   netcat-gnu,
   p7zip,
   python312,
@@ -42,7 +42,7 @@ let
     gnupg
     icoutils
     imagemagick
-    mesa-demos
+    mesa-utils
     netcat-gnu
     p7zip
     unzip
diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index 30fa55550573..1217faf09839 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -8,7 +8,7 @@
   coreutils,
   curl,
   gawk,
-  mesa-demos,
+  mesa-utils,
   gnugrep,
   gnused,
   jq,
@@ -51,7 +51,7 @@ let
     zsync
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    mesa-demos
+    mesa-utils
     usbutils
     xdg-user-dirs
   ];
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index f867eb87f659..1b4a4b8b4676 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -173,7 +173,7 @@ let
       pkgs.libxi
       pkgs.libxkbcommon
       pkgs.libxslt
-      pkgs.mesa-demos
+      pkgs.mesa-utils
       pkgs.nspr
       pkgs.nss
       pkgs.pango
diff --git a/pkgs/kde/plasma/kinfocenter/default.nix b/pkgs/kde/plasma/kinfocenter/default.nix
index 443a98adb4c8..db70791a818f 100644
--- a/pkgs/kde/plasma/kinfocenter/default.nix
+++ b/pkgs/kde/plasma/kinfocenter/default.nix
@@ -7,7 +7,7 @@
   libdisplay-info,
   libusb1,
   lm_sensors,
-  mesa-demos,
+  mesa-utils,
   mkKdeDerivation,
   pkg-config,
   pciutils,
@@ -26,8 +26,8 @@ let
     clinfo = lib.getExe clinfo;
     di_edid_decode = lib.getExe libdisplay-info;
     dmidecode = lib.getExe' dmidecode "dmidecode";
-    eglinfo = lib.getExe' mesa-demos "eglinfo";
-    glxinfo = lib.getExe' mesa-demos "glxinfo";
+    eglinfo = lib.getExe' mesa-utils "eglinfo";
+    glxinfo = lib.getExe' mesa-utils "glxinfo";
     ip = lib.getExe' iproute2 "ip";
     lsblk = lib.getExe' util-linux "lsblk";
     lspci = lib.getExe' pciutils "lspci";
diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
index 238dc62bf872..0546cad37f01 100644
--- a/pkgs/tools/system/hw-probe/default.nix
+++ b/pkgs/tools/system/hw-probe/default.nix
@@ -39,7 +39,7 @@
   hdparm,
   acpica-tools,
   drm_info,
-  mesa-demos,
+  mesa-utils,
   memtester,
   sysstat,
   cpuid,
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
         hdparm
         acpica-tools
         drm_info
-        mesa-demos
+        mesa-utils
         memtester
         sysstat # (iostat)
         util-linuxMinimal # (rfkill)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..93cf5086a38d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5451,7 +5451,7 @@ with pkgs;
       intel-media-driver
       intel-vaapi-driver
       mesa
-      mesa-demos
+      mesa-utils
       libva-vdpau-driver
       libvdpau-va-gl
       vdpauinfo
