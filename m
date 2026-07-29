From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crimson-pro: fix version, use installFonts
Date: Wed, 29 Jul 2026 00:20:19 +0000
Message-ID: <546887.patch.a058ddc745b6@nixpkgs.nixlore.dev>
In-Reply-To: <546887@nixpkgs.nixlore.dev>
References: <546887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546887/commits/a058ddc745b6fc860db39272dbc9172ead1048da
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crimson-pro/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cr/crimson-pro/package.nix b/pkgs/by-name/cr/crimson-pro/package.nix
index 6a8ad9dbcb4b..bd171e3e9218 100644
--- a/pkgs/by-name/cr/crimson-pro/package.nix
+++ b/pkgs/by-name/cr/crimson-pro/package.nix
@@ -2,15 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenv.mkDerivation {
   pname = "crimson-pro";
-  version = "unstable-2022-08-30";
+  version = "0-unstable-2022-08-30";
 
   outputs = [
     "out"
-    "woff2"
+    "webfont"
   ];
 
   src = fetchFromGitHub {
@@ -20,16 +21,12 @@ stdenv.mkDerivation {
     hash = "sha256-3zFB1AMcC7eNEVA2Mx1OE8rLN9zPzexZ3FtER9wH5ss=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/fonts/truetype fonts/ttf/*.ttf
-    install -m444 -Dt $out/share/fonts/opentype fonts/otf/*.otf
-    install -m444 -Dt $woff2/share/fonts/woff2 fonts/webfonts/*.woff2
-
-    runHook postInstall
+  postPatch = ''
+    rm Makefile
   '';
 
+  nativeBuildInputs = [ installFonts ];
+
   meta = {
     homepage = "https://github.com/Fonthausen/CrimsonPro";
     description = "Professionally produced redesign of Crimson by Jacques Le Bailly";
