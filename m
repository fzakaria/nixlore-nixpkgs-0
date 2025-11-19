From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8761b-firmware: set sourceProvenance, modernize
Date: Wed, 19 Nov 2025 13:21:49 +0000
Message-ID: <463184.patch.dd02898ee82d@nixpkgs.nixlore.dev>
In-Reply-To: <463184@nixpkgs.nixlore.dev>
References: <463184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463184/commits/dd02898ee82d43fbcc31a0ee288e6f0ed5b17f30
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl8761b-firmware/package.nix | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/rt/rtl8761b-firmware/package.nix b/pkgs/by-name/rt/rtl8761b-firmware/package.nix
index 56ffafe1e9a2..eb32aa353440 100644
--- a/pkgs/by-name/rt/rtl8761b-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8761b-firmware/package.nix
@@ -4,14 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation {
-  name = "rtl8761b-firmware";
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rtl8761b-firmware";
+  version = "rtk1395";
 
   src = fetchFromGitHub {
     owner = "Realtek-OpenSource";
     repo = "android_hardware_realtek";
-    rev = "rtk1395";
-    sha256 = "sha256-vd9sZP7PGY+cmnqVty3sZibg01w8+UNinv8X85B+dzc=";
+    rev = finalAttrs.version;
+    hash = "sha256-vd9sZP7PGY+cmnqVty3sZibg01w8+UNinv8X85B+dzc=";
   };
 
   installPhase = ''
@@ -24,10 +25,11 @@ stdenvNoCC.mkDerivation {
       $out/lib/firmware/rtl_bt/rtl8761b_config.bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Firmware for Realtek RTL8761b";
-    license = licenses.unfreeRedistributableFirmware;
-    maintainers = with maintainers; [ milibopp ];
-    platforms = with platforms; linux;
+    license = lib.licenses.unfreeRedistributableFirmware;
+    maintainers = with lib.maintainers; [ milibopp ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-}
+})
