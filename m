From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xp-pen-g430-driver: switch to finalAttrs
Date: Mon, 25 Aug 2025 15:55:19 +0000
Message-ID: <436809.patch.fa12e22f30a9@nixpkgs.nixlore.dev>
In-Reply-To: <436809@nixpkgs.nixlore.dev>
References: <436809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436809/commits/fa12e22f30a9f227395c1b3fc3041641ac863679
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xp-pen-g430-driver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
index 525630a6153c..cc0f8120a0d0 100644
--- a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
+++ b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
@@ -10,13 +10,13 @@
   libglvnd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xp-pen-g430-driver";
   version = "1.2.13.1";
 
   src = fetchzip {
     url = "https://archive.org/download/linux-pentablet-v-1.2.13.1.tar.gz-20200428/Linux_Pentablet_V1.2.13.1.tar.gz%2820200428%29.zip/Linux_Pentablet_V1.2.13.1.tar.gz";
-    name = "xp-pen-g430-driver-${version}.tar.gz";
+    name = "xp-pen-g430-driver-${finalAttrs.version}.tar.gz";
     hash = "sha256-Wavf4EAzR/NX3GOfdAEdFX08gkD03FVvAkIl37Zmipc=";
   };
 
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ ];
   };
-}
+})
