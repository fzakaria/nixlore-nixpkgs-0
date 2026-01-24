From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] scrypt: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:16:01 +0000
Message-ID: <483404.patch.905cb7c38650@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/905cb7c386509c9ae30433c9b8066ab3c25a8b39
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrypt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scrypt/package.nix b/pkgs/by-name/sc/scrypt/package.nix
index 1be571f6749f..8b9d3440bf49 100644
--- a/pkgs/by-name/sc/scrypt/package.nix
+++ b/pkgs/by-name/sc/scrypt/package.nix
@@ -7,12 +7,12 @@
   util-linux,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scrypt";
   version = "1.3.3";
 
   src = fetchurl {
-    url = "https://www.tarsnap.com/scrypt/${pname}-${version}.tgz";
+    url = "https://www.tarsnap.com/scrypt/scrypt-${finalAttrs.version}.tgz";
     sha256 = "sha256-HCcQUX6ZjqrC6X2xHwkuNxOeaYhrIaGyZh9k4TAhWuk=";
   };
 
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
-}
+})
