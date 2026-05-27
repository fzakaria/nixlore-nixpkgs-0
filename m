From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/43] arphic-uming: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:32 +0000
Message-ID: <524874.patch.b186a3a56bc8@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/b186a3a56bc8d683b9caa6eaf4a6cf84ccfd8cd0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arphic-uming/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arphic-uming/package.nix b/pkgs/by-name/ar/arphic-uming/package.nix
index 88be7ada8cce..75d1a145f12f 100644
--- a/pkgs/by-name/ar/arphic-uming/package.nix
+++ b/pkgs/by-name/ar/arphic-uming/package.nix
@@ -6,12 +6,12 @@
   mkfontscale,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arphic-uming";
   version = "0.2.20080216.2";
 
   src = fetchurl {
-    url = "mirror://ubuntu/pool/main/f/fonts-arphic-uming/fonts-arphic-uming_${version}.orig.tar.bz2";
+    url = "mirror://ubuntu/pool/main/f/fonts-arphic-uming/fonts-arphic-uming_${finalAttrs.version}.orig.tar.bz2";
     hash = "sha256-48GeBOp6VltKz/bx5CSAhNLhB1LjBb991sdugIYNwds=";
   };
 
@@ -39,4 +39,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ lib.maintainers.changlinli ];
     platforms = lib.platforms.all;
   };
-}
+})
