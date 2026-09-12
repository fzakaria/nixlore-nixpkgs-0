From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretendard: use installFonts
Date: Sat, 12 Sep 2026 22:38:50 +0000
Message-ID: <562707.patch.c85c4149ef3e@nixpkgs.nixlore.dev>
In-Reply-To: <562707@nixpkgs.nixlore.dev>
References: <562707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562707/commits/c85c4149ef3ebc516b1180d0502d2c20e1dac27c
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/pretendard/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index bb0d2287a198..c70158da358a 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  stdenvNoCC,
   fetchzip,
+  stdenvNoCC,
+  installFonts,
 }:
 
 let
@@ -13,7 +14,7 @@ let
       typeface,
       hash,
     }:
-    stdenvNoCC.mkDerivation {
+    stdenvNoCC.mkDerivation (finalAttrs: {
       inherit pname version;
 
       src = fetchzip {
@@ -22,13 +23,12 @@ let
         inherit hash;
       };
 
-      installPhase = ''
-        runHook preInstall
+      nativeBuildInputs = [ installFonts ];
+      dontInstallFonts = true;
 
-        install -Dm644 public/static/*.otf -t $out/share/fonts/opentype
+      preInstall = ''installFont 'otf' "$out/share/fonts/opentype"'';
 
-        runHook postInstall
-      '';
+      sourceRoot = "${finalAttrs.src.name}/public/static";
 
       meta = {
         homepage = "https://github.com/orioncactus/pretendard";
@@ -37,8 +37,7 @@ let
         platforms = lib.platforms.all;
         maintainers = with lib.maintainers; [ sudosubin ];
       };
-    };
-
+    });
 in
 {
   pretendard = mkPretendard {
