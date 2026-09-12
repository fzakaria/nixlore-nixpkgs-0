From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oldstandard: use installFonts
Date: Sat, 12 Sep 2026 22:12:15 +0000
Message-ID: <562704.patch.e7bb6bcfed25@nixpkgs.nixlore.dev>
In-Reply-To: <562704@nixpkgs.nixlore.dev>
References: <562704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562704/commits/e7bb6bcfed25927babf10c23bf37e611941891ba
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/oldstandard/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/oldstandard/package.nix b/pkgs/by-name/ol/oldstandard/package.nix
index 8b3b6cd02a2e..958a4cf99d8f 100644
--- a/pkgs/by-name/ol/oldstandard/package.nix
+++ b/pkgs/by-name/ol/oldstandard/package.nix
@@ -2,23 +2,25 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "oldstandard";
   version = "2.2";
 
   src = fetchzip {
-    url = "https://github.com/akryukov/oldstand/releases/download/v${version}/${pname}-${version}.otf.zip";
+    url = "https://github.com/akryukov/oldstand/releases/download/v${finalAttrs.version}/oldstandard-${finalAttrs.version}.otf.zip";
     stripRoot = false;
     hash = "sha256-cDB5KJm87DK+GczZ3Nmn4l5ejqViswVbwrJ9XbhEh8I=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/fonts/opentype *.otf
-    install -m444 -Dt $out/share/doc/${pname}-${version}    FONTLOG.txt
+    install -m444 -Dt $out/share/doc/oldstandard-${finalAttrs.version}    FONTLOG.txt
 
     runHook postInstall
   '';
@@ -30,4 +32,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
   };
-}
+})
