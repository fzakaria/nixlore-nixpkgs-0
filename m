From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] courier-prime: fix version, various
Date: Tue, 28 Jul 2026 00:51:48 +0000
Message-ID: <546504.patch.4406f77ab666@nixpkgs.nixlore.dev>
In-Reply-To: <546504@nixpkgs.nixlore.dev>
References: <546504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546504/commits/4406f77ab66659bbdc49c2250968d92f04b161dc
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch to finalAttrs
- use fetchFromGitHub
- use installFonts
---
 pkgs/by-name/co/courier-prime/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/courier-prime/package.nix b/pkgs/by-name/co/courier-prime/package.nix
index 420801623a79..7cad56151d2f 100644
--- a/pkgs/by-name/co/courier-prime/package.nix
+++ b/pkgs/by-name/co/courier-prime/package.nix
@@ -1,24 +1,25 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "courier-prime";
-  version = "unstable-2019-12-05";
+  version = "0-unstable-2019-11-20";
 
-  src = fetchzip {
-    url = "https://github.com/quoteunquoteapps/CourierPrime/archive/7f6d46a766acd9391d899090de467c53fd9c9cb0/courier-prime-${version}.zip";
+  src = fetchFromGitHub {
+    owner = "quotunquoteapps";
+    repo = "CourierPrime";
+    rev = "7f6d46a766acd9391d899090de467c53fd9c9cb0";
     hash = "sha256-pMFZpytNtgoZrBj2Gj8SgJ0Lab8uVY5aQtcO2lFbHj4=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/truetype fonts/ttf/*.ttf
-
-    runHook postInstall
+  postInstall = ''
+    installFonts ttf $out/share/fonts/truetype
   '';
 
   meta = {
@@ -28,4 +29,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ lib.maintainers.austinbutler ];
     platforms = lib.platforms.all;
   };
-}
+})
