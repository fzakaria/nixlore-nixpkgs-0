From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] b43-firmware: update source, set sourceProvenance, modernize
Date: Sun, 08 Feb 2026 21:45:53 +0000
Message-ID: <488500.patch.8e2d9f2c7583@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/8e2d9f2c75838710147f40004f00778648149f31
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous url redirects to some gambling website; the new url provides the same tarballs
---
 .../linux/firmware/b43-firmware/5.1.138.nix        | 14 +++++---------
 .../linux/firmware/b43-firmware/6.30.163.46.nix    |  8 ++++----
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix b/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix
index 01841643c867..e4b10e79d42d 100644
--- a/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix
+++ b/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix
@@ -4,17 +4,12 @@
   fetchurl,
   b43FirmwareCutter,
 }:
-
-let
-  version = "5.100.138";
-in
-
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "b43-firmware";
-  inherit version;
+  version = "5.100.138";
 
   src = fetchurl {
-    url = "http://www.lwfinger.com/b43-firmware/broadcom-wl-${version}.tar.bz2";
+    url = "https://github.com/minios-linux/b43-firmware/releases/download/b43-firmware/broadcom-wl-${finalAttrs.version}.tar.bz2";
     hash = "sha256-8ecGeqxbYrZ7i25MUXmQJ3gEM5rBYGXrE8cx/5Ca5G8=";
   };
 
@@ -29,5 +24,6 @@ stdenvNoCC.mkDerivation {
     description = "Firmware for cards supported by the b43 kernel module";
     homepage = "https://wireless.wiki.kernel.org/en/users/drivers/b43";
     license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-}
+})
diff --git a/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix b/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
index af9b0eb92863..34b3e8cf2775 100644
--- a/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
+++ b/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
@@ -4,13 +4,12 @@
   fetchurl,
   b43FirmwareCutter,
 }:
-
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "b43-firmware";
   version = "6.30.163.46";
 
   src = fetchurl {
-    url = "http://www.lwfinger.com/b43-firmware/broadcom-wl-${version}.tar.bz2";
+    url = "https://github.com/minios-linux/b43-firmware/releases/download/b43-firmware/broadcom-wl-${finalAttrs.version}.tar.bz2";
     hash = "sha256-oHw7ayd4M8fb5h2qUR+QjNZsXidj63oIWavDbNkzXC0=";
   };
 
@@ -28,5 +27,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://wireless.wiki.kernel.org/en/users/drivers/b43";
     downloadPage = "http://www.lwfinger.com/b43-firmware";
     license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-}
+})
