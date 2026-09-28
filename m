From: "jaiganesh6999" <jaiganesh6999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] seowebchecker: enable strictDeps, __structuredAttrs, and format with treefmt
Date: Mon, 28 Sep 2026 15:14:00 +0000
Message-ID: <567907.patch.da0ad901ef81@nixpkgs.nixlore.dev>
In-Reply-To: <567907@nixpkgs.nixlore.dev>
References: <567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567907/commits/da0ad901ef81beff2673d75025c291352bf642de
X-GitHub-Login: jaiganesh6999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seowebchecker/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/se/seowebchecker/package.nix b/pkgs/by-name/se/seowebchecker/package.nix
index ea2472ed6345..84685c16ab1d 100644
--- a/pkgs/by-name/se/seowebchecker/package.nix
+++ b/pkgs/by-name/se/seowebchecker/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchurl
-, nodejs
-, makeWrapper
+{
+  lib,
+  stdenv,
+  fetchurl,
+  nodejs,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,6 +18,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ nodejs ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -31,12 +35,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Lightweight website SEO audit tool and CLI by SEOWebChecker";
     homepage = "https://seowebchecker.com/";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "seowebchecker";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
