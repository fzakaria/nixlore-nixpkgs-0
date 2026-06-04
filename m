From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-jena-fuseki: migrate to finalAttrs
Date: Thu, 04 Jun 2026 18:37:27 +0000
Message-ID: <528065.patch.ee8fb5d26bf0@nixpkgs.nixlore.dev>
In-Reply-To: <528065@nixpkgs.nixlore.dev>
References: <528065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528065/commits/ee8fb5d26bf0016e648da7701e71ca424934df44
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/ap/apache-jena-fuseki/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apache-jena-fuseki/package.nix b/pkgs/by-name/ap/apache-jena-fuseki/package.nix
index 75d70a830dfc..7546db4358b7 100644
--- a/pkgs/by-name/ap/apache-jena-fuseki/package.nix
+++ b/pkgs/by-name/ap/apache-jena-fuseki/package.nix
@@ -10,16 +10,19 @@
   pkgs,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "apache-jena-fuseki";
   version = "5.1.0";
+
   src = fetchurl {
-    url = "mirror://apache/jena/binaries/apache-jena-fuseki-${version}.tar.gz";
+    url = "mirror://apache/jena/binaries/apache-jena-fuseki-${finalAttrs.version}.tar.gz";
     hash = "sha256-GcwXcLVM2txPC+kkHjEIpqK9dTkQEN9Jkka0EaJRO7Q=";
   };
+
   nativeBuildInputs = [
     makeWrapper
   ];
+
   installPhase = ''
     cp -r . "$out"
     chmod +x $out/fuseki
@@ -34,11 +37,13 @@ stdenv.mkDerivation rec {
         ;
     done
   '';
+
   passthru = {
     tests = {
       basic-test = pkgs.callPackage ./basic-test.nix { };
     };
   };
+
   meta = {
     description = "SPARQL server";
     license = lib.licenses.asl20;
@@ -52,4 +57,4 @@ stdenv.mkDerivation rec {
     downloadPage = "https://archive.apache.org/dist/jena/binaries/";
     mainProgram = "fuseki";
   };
-}
+})
