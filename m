From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ttf-bitstream-vera: use finalAttrs
Date: Tue, 29 Sep 2026 09:36:23 +0000
Message-ID: <568192.patch.b0f7af74c235@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192/commits/b0f7af74c235126f87cfa87fd90a9738af24af09
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-bitstream-vera/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
index 081251d26201..ae237c0f8e54 100644
--- a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
+++ b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
@@ -4,12 +4,12 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ttf-bitstream-vera";
   version = "1.10";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/ttf-bitstream-vera/${lib.versions.majorMinor version}/ttf-bitstream-vera-${version}.tar.bz2";
+    url = "mirror://gnome/sources/ttf-bitstream-vera/${lib.versions.majorMinor finalAttrs.version}/ttf-bitstream-vera-${finalAttrs.version}.tar.bz2";
     hash = "sha256-21sn33u7MYA269t1rNPpjxvW62YI+3CmfUeM0kPReNw=";
   };
 
@@ -22,4 +22,4 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta.license = lib.licenses.bitstreamVera;
-}
+})
