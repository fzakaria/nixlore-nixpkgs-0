From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtl8761b-firmware: rtk1395 -> 162105963
Date: Mon, 02 Feb 2026 17:42:28 +0000
Message-ID: <486340.patch.f30417517a01@nixpkgs.nixlore.dev>
In-Reply-To: <486340@nixpkgs.nixlore.dev>
References: <486340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486340/commits/f30417517a016adfeff07acafc339783aa5a8f83
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl8761b-firmware/package.nix | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rt/rtl8761b-firmware/package.nix b/pkgs/by-name/rt/rtl8761b-firmware/package.nix
index eb32aa353440..dedc02b75d18 100644
--- a/pkgs/by-name/rt/rtl8761b-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8761b-firmware/package.nix
@@ -4,25 +4,23 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "rtl8761b-firmware";
-  version = "rtk1395";
+  version = "162105963";
 
   src = fetchFromGitHub {
-    owner = "Realtek-OpenSource";
-    repo = "android_hardware_realtek";
-    rev = finalAttrs.version;
-    hash = "sha256-vd9sZP7PGY+cmnqVty3sZibg01w8+UNinv8X85B+dzc=";
+    owner = "andrew-ld";
+    repo = "rtl8761b-firmware";
+    rev = "4b36bce18a5c9162d0c4f63ff70abcc5e9db9e28";
+    hash = "sha256-5DB7eGmKmnn2PQUHjDmKRPiNPZjC3pkSbEiE7rjdJOI=";
   };
 
   installPhase = ''
-    install -D -pm644 \
-      bt/rtkbt/Firmware/BT/rtl8761b_fw \
-      $out/lib/firmware/rtl_bt/rtl8761b_fw.bin
+    runHook preInstall
 
-    install -D -pm644 \
-      bt/rtkbt/Firmware/BT/rtl8761b_config \
-      $out/lib/firmware/rtl_bt/rtl8761b_config.bin
+    install -Dm444 -t $out/lib/firmware/rtl_bt/ *
+
+    runHook postInstall
   '';
 
   meta = {
@@ -32,4 +30,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-})
+}
