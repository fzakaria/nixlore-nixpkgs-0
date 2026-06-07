From: "0xSA7" <salehdiaaahmed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hermit: refactor to use installFonts hook and finalAttrs
Date: Sun, 07 Jun 2026 08:09:11 +0000
Message-ID: <529059.patch.f0d7d1e219f2@nixpkgs.nixlore.dev>
In-Reply-To: <529059@nixpkgs.nixlore.dev>
References: <529059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529059/commits/f0d7d1e219f2d404ef8978e295d7333718e536f2
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hermit/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/he/hermit/package.nix b/pkgs/by-name/he/hermit/package.nix
index 9a9ef397b9d9..1f0bd0dcb30f 100644
--- a/pkgs/by-name/he/hermit/package.nix
+++ b/pkgs/by-name/he/hermit/package.nix
@@ -2,25 +2,19 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hermit";
   version = "2.0";
 
   src = fetchzip {
-    url = "https://pcaro.es/d/otf-hermit-${version}.tar.gz";
+    url = "https://pcaro.es/d/otf-hermit-${finalAttrs.version}.tar.gz";
     stripRoot = false;
     hash = "sha256-RYXZ2yJ8BIxsgeEwhXz7g0NnWG3kMPZoJaOLMUQyWWQ=";
   };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/fonts/opentype *.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Monospace font designed to be clear, pragmatic and very readable";
@@ -29,4 +23,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
