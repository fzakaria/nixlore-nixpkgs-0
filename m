From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for Wayland compositors and session helpers
Date: Sat, 03 Oct 2026 13:43:22 +0000
Message-ID: <569810.patch.f5941abcd045@nixpkgs.nixlore.dev>
In-Reply-To: <569810@nixpkgs.nixlore.dev>
References: <569810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569810/commits/f5941abcd0456f7cc5a2d2be1c6a53b60cec7435
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cagebreak/package.nix        | 4 ++--
 pkgs/by-name/co/cosmic-comp/package.nix      | 6 +++---
 pkgs/by-name/df/dfl-login1/package.nix       | 4 ++--
 pkgs/by-name/ga/gamemode/package.nix         | 4 ++--
 pkgs/by-name/hy/hyprland/package.nix         | 6 +++---
 pkgs/by-name/ir/ironbar/package.nix          | 4 ++--
 pkgs/by-name/li/lightlocker/package.nix      | 4 ++--
 pkgs/by-name/ph/phosh/package.nix            | 4 ++--
 pkgs/by-name/st/stevia/package.nix           | 4 ++--
 pkgs/by-name/sw/sway-unwrapped/package.nix   | 4 ++--
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 4 ++--
 pkgs/by-name/sw/swaylock-plugin/package.nix  | 4 ++--
 pkgs/by-name/uw/uwsm/package.nix             | 4 ++--
 pkgs/by-name/wa/waydroid-helper/package.nix  | 4 ++--
 pkgs/by-name/wi/wivrn/package.nix            | 4 ++--
 pkgs/by-name/xa/xarcan/package.nix           | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix         | 4 ++--
 17 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
index adabf5144bfc..eed7ab693f65 100644
--- a/pkgs/by-name/ca/cagebreak/package.nix
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -17,7 +17,7 @@
   pixman,
   pkg-config,
   scdoc,
-  systemd,
+  systemdLibs,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-wm
     pango
     pixman
-    systemd
+    systemdLibs
     wayland
     wayland-protocols
     wlroots_0_19
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 3c9665ec757b..1e32dcb5f675 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -11,12 +11,12 @@
   pixman,
   seatd,
   udev,
-  systemd,
+  systemdLibs,
   xrdb,
   nix-update-script,
   nixosTests,
 
-  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withXWayland ? true,
 }:
 
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     seatd
     udev
   ]
-  ++ lib.optional useSystemd systemd;
+  ++ lib.optional useSystemd systemdLibs;
 
   makeFlags = [
     "prefix=${placeholder "out"}"
diff --git a/pkgs/by-name/df/dfl-login1/package.nix b/pkgs/by-name/df/dfl-login1/package.nix
index 528b6687d933..51d169c45a35 100644
--- a/pkgs/by-name/df/dfl-login1/package.nix
+++ b/pkgs/by-name/df/dfl-login1/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   qt6,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qt6.qtbase
-    systemd
+    systemdLibs
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/by-name/ga/gamemode/package.nix b/pkgs/by-name/ga/gamemode/package.nix
index ed512d32f76a..f260059dde5e 100644
--- a/pkgs/by-name/ga/gamemode/package.nix
+++ b/pkgs/by-name/ga/gamemode/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   dbus,
   inih,
-  systemd,
+  systemdLibs,
   appstream,
   findutils,
   gawk,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dbus
     inih
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 163dba3f7589..9e28edd5de79 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -37,7 +37,7 @@
   python3,
   re2,
   readline,
-  systemd,
+  systemdLibs,
   tomlplusplus,
   udis86,
   uwsm,
@@ -52,7 +52,7 @@
   xwayland,
   debug ? false,
   enableXWayland ? true,
-  withSystemd ? lib.meta.availableOn gcc16Stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn gcc16Stdenv.hostPlatform systemdLibs,
   wrapRuntimeDeps ? true,
 }:
 let
@@ -190,7 +190,7 @@ customStdenv.mkDerivation (finalAttrs: {
       libxdmcp
       xwayland
     ])
-    (optionals withSystemd [ systemd ])
+    (optionals withSystemd [ systemdLibs ])
   ];
 
   cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
index e412b8efc7a9..16ee62131ad8 100644
--- a/pkgs/by-name/ir/ironbar/package.nix
+++ b/pkgs/by-name/ir/ironbar/package.nix
@@ -23,7 +23,7 @@
   libinput,
   libevdev,
   features ? [ ],
-  systemd,
+  systemdLibs,
   dbus,
 }:
 
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
     hicolor-icon-theme
     gsettings-desktop-schemas
     libxkbcommon
-    systemd
+    systemdLibs
     dbus
   ]
   ++ lib.optionals (hasFeature "volume") [ libpulseaudio ]
diff --git a/pkgs/by-name/li/lightlocker/package.nix b/pkgs/by-name/li/lightlocker/package.nix
index 1f155094a21c..6040dc709eb7 100644
--- a/pkgs/by-name/li/lightlocker/package.nix
+++ b/pkgs/by-name/li/lightlocker/package.nix
@@ -14,7 +14,7 @@
   libxscrnsaver,
   libxxf86vm,
   libxext,
-  systemd,
+  systemdLibs,
   pantheon,
   wrapGAppsHook3,
 }:
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     libxscrnsaver
     libxext
     libxxf86vm
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 353a27887e98..490ba74c9ae2 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -26,7 +26,7 @@
   gnome-shell,
   gcr_3,
   pam,
-  systemd,
+  systemdLibs,
   upower,
   wayland,
   dbus,
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-session
     gtk4
     pam
-    systemd
+    systemdLibs
     upower
     wayland
     feedbackd
diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index 360abbd01815..f21bd9af3927 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -20,7 +20,7 @@
   json-glib,
   libhandy,
   libxkbcommon,
-  systemd,
+  systemdLibs,
   nix-update-script,
   dconf,
 }:
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
     libhandy
     libxkbcommon
-    systemd
+    systemdLibs
     dconf
   ];
 
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 6764aa45dbdd..44d3cc9ba7b7 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -29,8 +29,8 @@
   isNixOS ? false,
   enableXWayland ? true,
   libxcb-wm,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   trayEnabled ? systemdSupport,
 }:
 
diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 59968a93d18a..bf7aed390dbd 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenv,
-  systemd,
+  systemdLibs,
   meson,
   replaceVars,
   swaybg,
@@ -31,7 +31,7 @@
   # Used by the NixOS module:
   isNixOS ? false,
   enableXWayland ? true,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   trayEnabled ? systemdSupport,
 }:
 
diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 5dfa969f69f3..c37e916f68ec 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -14,7 +14,7 @@
   scdoc,
   stdenv,
   swaybg,
-  systemd,
+  systemdLibs,
   versionCheckHook,
   wayland,
   wayland-protocols,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     libxkbcommon
     pam
-    systemd
+    systemdLibs
     wayland
     wayland-protocols
   ];
diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 3dd6fceee2ec..bc0717b3b2af 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -14,7 +14,7 @@
   libnotify,
   newt,
   python3Packages,
-  systemd,
+  systemdLibs,
   util-linux,
   fumonSupport ? true,
   uuctlSupport ? true,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     newt # whiptail
     libnotify # notify-send
     bash # sh
-    systemd
+    systemdLibs
     python
   ]
   ++ lib.optionals uuctlSupport [ dmenu ];
diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 33eeb4bc76b7..e9cffd51d4b9 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -19,7 +19,7 @@
   fakeroot,
   libadwaita,
   libxml2,
-  systemd,
+  systemdLibs,
   unzip,
   vte-gtk4,
   nix-update-script,
@@ -83,7 +83,7 @@ python3Packages.buildPythonApplication {
     dbus
     libadwaita
     libxml2
-    systemd
+    systemdLibs
     vte-gtk4
   ];
 
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 4d7f2d9413bf..60985cce8f8f 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -40,7 +40,7 @@
   qt6,
   sdl2-compat,
   shaderc,
-  systemd,
+  systemdLibs,
   udev,
   vulkan-headers,
   vulkan-loader,
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     openxr-loader
     shaderc
-    systemd
+    systemdLibs
     udev
     vulkan-headers
     vulkan-loader
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index df3ccaf4a28d..6f7da8d1ccc9 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -29,7 +29,7 @@
   openssl,
   pixman,
   pkg-config,
-  systemd,
+  systemdLibs,
   libxcb-util,
   libxcb-wm,
   libxcb-image,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalPackages: rec {
     nettle
     openssl
     pixman
-    systemd
+    systemdLibs
     libxcb-util
     libxcb-wm
     libxcb-image
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 6e601a598632..05d2799c66c2 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -41,7 +41,7 @@
   pkg-config,
   pixman,
   stdenv,
-  systemd,
+  systemdLibs,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libtirpc
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     epoll-shim
