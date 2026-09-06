From: "onelocked" <180497738+onelocked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weather-icons: use installFonts
Date: Sun, 06 Sep 2026 18:45:29 +0000
Message-ID: <560637.patch.41092cbebb4f@nixpkgs.nixlore.dev>
In-Reply-To: <560637@nixpkgs.nixlore.dev>
References: <560637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560637/commits/41092cbebb4f8df9c7bbc8f7847da2e33c3b87c5
X-GitHub-Login: onelocked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jopejoe1 <jopejoe1@missing.ninja>
---
 pkgs/by-name/we/weather-icons/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/we/weather-icons/package.nix b/pkgs/by-name/we/weather-icons/package.nix
index ef3be3ab14b5..288daa44b499 100644
--- a/pkgs/by-name/we/weather-icons/package.nix
+++ b/pkgs/by-name/we/weather-icons/package.nix
@@ -2,25 +2,30 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "weather-icons";
   version = "2.0.12";
 
   src = fetchzip {
-    url = "https://github.com/erikflowers/weather-icons/archive/refs/tags/${version}.zip";
+    url = "https://github.com/erikflowers/weather-icons/archive/refs/tags/${finalAttrs.version}.zip";
     hash = "sha256-0ZFH2awUo4BkTpK1OsWZ4YKczJHo+HHM6ezGBJAmT+U=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -Dm644 _docs/font-source/weathericons-regular.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
+  postPatch = ''
+    # Remove duplicate fonts in gh-pages to prevent installFonts hook from tripping
+    rm -rf _docs/gh-pages
   '';
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   meta = {
     description = "Weather Icons";
     longDescription = ''
@@ -33,4 +38,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pnelson ];
   };
-}
+})
