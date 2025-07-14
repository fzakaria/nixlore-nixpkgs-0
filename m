From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: fix static
Date: Mon, 14 Jul 2025 14:22:20 +0000
Message-ID: <425111.patch.78d9562306ea@nixpkgs.nixlore.dev>
In-Reply-To: <425111@nixpkgs.nixlore.dev>
References: <425111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425111/commits/78d9562306eafe872c336e73164294d1b39bb09d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev implementation will usually be systemd, but when it
isn't (like in the static case), we need to tell bluez not to build
systemd-specific features.

(It's better to check udev than adding a separate systemd dependency,
because then we're likely to end up depending on two different
systemds, like we did before 21669b002b0c ("bluez: get udevadm from
udev, not systemd").)
---
 pkgs/by-name/bl/bluez/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 82fb412451be..5a1c6147bc31 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   alsa-lib,
+  autoreconfHook,
   dbus,
   docutils,
   ell,
@@ -34,6 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-EIUi2QnSIFgTmb/sk9qrYgNVOc7vPdo+eZcHhcY70kw=";
   };
 
+  patches = [
+    (fetchurl {
+      name = "static.patch";
+      url = "https://lore.kernel.org/linux-bluetooth/20250703182908.2370130-1-hi@alyssa.is/raw";
+      hash = "sha256-4Yz3ljsn2emJf+uTcJO4hG/YXvjERtitce71TZx5Hak=";
+    })
+  ];
+
   buildInputs = [
     alsa-lib
     dbus
@@ -47,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    autoreconfHook
     docutils
     pkg-config
     python3Packages.pygments
@@ -101,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature true "nfc")
     (lib.enableFeature true "pie")
     (lib.enableFeature true "sixaxis")
+    (lib.enableFeature (lib.elem "libsystemd" udev.meta.pkgConfigModules) "systemd")
     # Set "deprecated" to provide ciptool, sdptool, and rfcomm (unmaintained);
     # superseded by new D-Bus APIs
     (lib.enableFeature true "deprecated")
