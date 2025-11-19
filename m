From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zd1211fw: modernize, set sourceProvenance
Date: Wed, 19 Nov 2025 13:25:19 +0000
Message-ID: <463186.patch.87d7f103aed1@nixpkgs.nixlore.dev>
In-Reply-To: <463186@nixpkgs.nixlore.dev>
References: <463186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463186/commits/87d7f103aed18cc85b7f13dc55a079ea1e17abb6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zd/zd1211fw/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zd/zd1211fw/package.nix b/pkgs/by-name/zd/zd1211fw/package.nix
index 632a5c60ff88..cc5a9c776ab3 100644
--- a/pkgs/by-name/zd/zd1211fw/package.nix
+++ b/pkgs/by-name/zd/zd1211fw/package.nix
@@ -4,12 +4,12 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zd1211-firmware";
   version = "1.5";
 
   src = fetchurl {
-    url = "mirror://sourceforge/zd1211/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/zd1211/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
     hash = "sha256-8R04ENf3KDOZf2NFhKWG3M7XGjU/llq/gQYuxDHQKxI=";
   };
 
@@ -27,5 +27,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/zd1211/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-}
+})
