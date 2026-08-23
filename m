From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openterface-qt: change udev rules
Date: Sun, 23 Aug 2026 21:11:45 +0000
Message-ID: <555857.patch.454861a036d3@nixpkgs.nixlore.dev>
In-Reply-To: <555857@nixpkgs.nixlore.dev>
References: <555857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555857/commits/454861a036d367afe79994658b8acf49fb47a854
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openterface-qt/package.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
index 9de452b97541..37b904b2fc09 100644
--- a/pkgs/by-name/op/openterface-qt/package.nix
+++ b/pkgs/by-name/op/openterface-qt/package.nix
@@ -4,7 +4,6 @@
   makeDesktopItem,
   copyDesktopItems,
   fetchFromGitHub,
-  writeText,
   qt6,
   libusb1,
 
@@ -14,18 +13,6 @@
   pkg-config,
   ffmpeg,
 }:
-let
-  # Based on upstream instructions: https://github.com/TechxArtisanStudio/Openterface_QT#for-linux-users
-  udevRules = writeText "60-openterface.rules" ''
-    # Serial to HID converter for keyboard/mouse control.
-    # ID 1a86:7523 QinHeng Electronics CH340 serial converter
-    KERNEL=="ttyUSB[0-9]*", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="7523", TAG+="uaccess"
-
-    # "hidraw" device for accessing the host-target toggleable USB port.
-    # ID 534d:2109 MacroSilicon Openterface
-    KERNEL=="hidraw*", ATTRS{idVendor}=="534d", ATTRS{idProduct}=="2109", TAG+="uaccess"
-  '';
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openterface-qt";
   version = "0.5.30";
@@ -63,12 +50,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
+
     mkdir -p $out/bin
     cp ./openterfaceQT $out/bin/
     mkdir -p $out/share/pixmaps
     cp ./images/icon_256.png $out/share/pixmaps/openterface-qt.png
     mkdir -p $out/etc/udev/rules.d
-    cp ${udevRules} $out/etc/udev/rules.d/60-openterface.rules
+
+    # Install the udev rules from the packaging/archlinux until this issue is resolved:
+    # https://github.com/TechxArtisanStudio/Openterface_QT/issues/606
+    install -Dm644 packaging/archlinux/openterfaceqt-udev.rules $out/etc/udev/rules.d/51-openterface.rules
+
     runHook postInstall
   '';
 
