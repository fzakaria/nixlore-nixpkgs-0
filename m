From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/43] andyetitmoves: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:14 +0000
Message-ID: <524874.patch.6a6333fd065d@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/6a6333fd065d5f27d28ee8da9a9b55cd83d585db
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andyetitmoves/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/andyetitmoves/package.nix b/pkgs/by-name/an/andyetitmoves/package.nix
index a6da25d3f3d8..a6ac405a4862 100644
--- a/pkgs/by-name/an/andyetitmoves/package.nix
+++ b/pkgs/by-name/an/andyetitmoves/package.nix
@@ -17,7 +17,7 @@
   commercialVersion ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "andyetitmoves";
   version = "1.2.2";
 
@@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
     if stdenv.hostPlatform.system == "i686-linux" || stdenv.hostPlatform.system == "x86_64-linux" then
       let
         postfix = if stdenv.hostPlatform.system == "i686-linux" then "i386" else "x86_64";
-        commercialName = "${pname}-${version}_${postfix}.tar.gz";
-        demoUrl = "http://www.andyetitmoves.net/demo/${pname}Demo-${version}_${postfix}.tar.gz";
+        commercialName = "andyetitmoves-${finalAttrs.version}_${postfix}.tar.gz";
+        demoUrl = "http://www.andyetitmoves.net/demo/andyetitmovesDemo-${finalAttrs.version}_${postfix}.tar.gz";
       in
       if commercialVersion then
         requireFile {
@@ -96,4 +96,4 @@ stdenv.mkDerivation rec {
     homepage = "http://www.andyetitmoves.net/";
     license = lib.licenses.unfree;
   };
-}
+})
