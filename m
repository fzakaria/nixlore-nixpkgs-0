From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastfetch: add enlightment support
Date: Wed, 13 May 2026 15:32:46 +0000
Message-ID: <519824.patch.f002d6020899@nixpkgs.nixlore.dev>
In-Reply-To: <519824@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824/commits/f002d602089973d1959f449c00eb6c35ba9e8176
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added in 2.63.0, requires new dependency.
---
 pkgs/by-name/fa/fastfetch/package.nix        | 9 +++++++++
 pkgs/by-name/fa/fastfetchMinimal/package.nix | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index d5501ec05754..db3f089e7cfb 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -8,6 +8,7 @@
   dbus,
   dconf,
   ddcutil,
+  enlightenment,
   glib,
   hwdata,
   imagemagick,
@@ -47,6 +48,7 @@
   dbusSupport ? true,
   flashfetchSupport ? false,
   terminalSupport ? true,
+  enlightenmentSupport ? true,
   gnomeSupport ? true,
   imageSupport ? true,
   openclSupport ? true,
@@ -123,6 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
           # Bluetooth, wifi, player & media detection
           dbus
         ]
+        ++ lib.optionals enlightenmentSupport [
+          # Eet support for reading Enlightenment window manager configuration.
+          enlightenment.efl
+        ]
         ++ lib.optionals gnomeSupport [
           # Needed for values that are only stored in DConf + Fallback for GSettings.
           dconf
@@ -215,6 +221,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeBool "ENABLE_DBUS" dbusSupport)
 
+    (lib.cmakeBool "ENABLE_EET" enlightenmentSupport)
+
     (lib.cmakeBool "ENABLE_ELF" terminalSupport)
 
     (lib.cmakeBool "ENABLE_GIO" gnomeSupport)
@@ -282,6 +290,7 @@ stdenv.mkDerivation (finalAttrs: {
       * audioSupport: PulseAudio functionality
       * brightnessSupport: External display brightness detection via DDCUtil
       * dbusSupport: DBus functionality for Bluetooth, WiFi, player & media detection
+      * enlightenmentSupport: Enlightenment configuration detection via EFL's Eet
       * flashfetchSupport: Build the flashfetch utility (default: false)
       * gnomeSupport: GNOME integration (dconf, dbus, gio)
       * imageSupport: Image rendering (chafa and imagemagick)
diff --git a/pkgs/by-name/fa/fastfetchMinimal/package.nix b/pkgs/by-name/fa/fastfetchMinimal/package.nix
index f3d97cd886fd..0717b5f11550 100644
--- a/pkgs/by-name/fa/fastfetchMinimal/package.nix
+++ b/pkgs/by-name/fa/fastfetchMinimal/package.nix
@@ -3,6 +3,7 @@ fastfetch.override {
   audioSupport = false;
   brightnessSupport = false;
   dbusSupport = false;
+  enlightenmentSupport = false;
   flashfetchSupport = false;
   gnomeSupport = false;
   imageSupport = false;
