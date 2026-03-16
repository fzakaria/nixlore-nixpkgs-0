From: =?utf-8?q?Svend_Haugaard_S=C3=B8rensen?= <shs@demosophia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cups-fuji-xerox-c525-a: another maintainer fix + priority
Date: Mon, 16 Mar 2026 22:04:01 +0000
Message-ID: <500532.patch.f04a91e0b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <500532@nixpkgs.nixlore.dev>
References: <500532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500532/commits/f04a91e0b8c2b3b09da569eb19f82c07d25775be
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix b/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
index a3cec667d899..260107b08b00 100644
--- a/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
+++ b/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   patchelf,
   dpkg,
+  lib,
 }:
 let
   pname = "cups-fuji-xerox-c525-a";
@@ -70,14 +71,13 @@ stdenv.mkDerivation {
 
   '';
 
-  meta = with pkgs.lib; {
+  meta = with lib; {
     description = "Fuji Xerox DocuPrint C525 A-AP CUPS driver, also work with Dell 1320c and Xerox Phaser 6125N";
     homepage = "https://archive.org/details/fuji-xerox-docuprint-c525-a-ap_1.0-2_i386";
     license = licenses.unfree; # Proprietary binary driver
     platforms = platforms.linux;
-    maintainers = [ lib.maintainers.isomorph70 ];
+    maintainers = with maintainers; [ isomorph70 ];
     broken = false; # Works on NixOS, with 32 bit libraries.
     # A flaw on Xerox 6525N, printing n copies results in n^2 copies being printed.
-    priority = 4; # High priority for printer drivers
   };
 }
