From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-mono: Use installFonts hook
Date: Wed, 02 Sep 2026 16:47:29 +0000
Message-ID: <559207.patch.75de0381a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <559207@nixpkgs.nixlore.dev>
References: <559207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559207/commits/75de0381a7b6ea506e87304633553b60596a4513
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bd263d45c39267be8a323d189b2cb1e8d50d322)
---
 pkgs/by-name/je/jetbrains-mono/package.nix | 25 +++++++++++-----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
index 4461ab2bafef..9968269b93e1 100644
--- a/pkgs/by-name/je/jetbrains-mono/package.nix
+++ b/pkgs/by-name/je/jetbrains-mono/package.nix
@@ -3,16 +3,17 @@
   stdenvNoCC,
   fetchFromGitHub,
   python3Packages,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jetbrains-mono";
   version = "2.304";
 
   src = fetchFromGitHub {
     owner = "jetbrains";
     repo = "jetbrainsmono";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SW9d5yVud2BWUJpDOlqYn1E1cqicIHdSZjbXjqOAQGw=";
   };
 
@@ -20,6 +21,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     python3Packages.gftools
+    installFonts
   ];
 
   buildPhase = ''
@@ -28,21 +30,20 @@ stdenvNoCC.mkDerivation rec {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 -t "$out/share/fonts/opentype/" fonts/otf/*.otf
-    install -Dm644 -t "$out/share/fonts/truetype/" fonts/ttf/*.ttf
-    install -Dm644 -t "$out/share/fonts/truetype/" fonts/variable/*.ttf
-    install -Dm644 -t "$out/share/fonts/WOFF2/" fonts/webfonts/*.woff2
-    runHook postInstall
-  '';
+  # gftools pulls in ninja which we don't need here.
+  dontUseNinjaInstall = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
   meta = {
     description = "Typeface made for developers";
     homepage = "https://jetbrains.com/mono/";
-    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${version}/Changelog.md";
+    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${finalAttrs.src.tag}/Changelog.md";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ vinnymeller ];
     platforms = lib.platforms.all;
   };
-}
+})
