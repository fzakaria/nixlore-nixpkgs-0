From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alice: use installFonts
Date: Thu, 07 May 2026 19:37:08 +0000
Message-ID: <517793.patch.2642483b014a@nixpkgs.nixlore.dev>
In-Reply-To: <517793@nixpkgs.nixlore.dev>
References: <517793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517793/commits/2642483b014ad16977e41f6a7037a0788ca0603a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/alice/package.nix b/pkgs/by-name/al/alice/package.nix
index daf66b775658..72f5dd246242 100644
--- a/pkgs/by-name/al/alice/package.nix
+++ b/pkgs/by-name/al/alice/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -10,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-    "woff2"
+    "webfont"
   ];
 
   src = fetchzip {
@@ -21,17 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-p+tE3DECfJyBIPyafGZ8jDYQ1lPb+iAnEwLyaUy7DW0=";
   };
 
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/truetype fonts/ttf/*.ttf
-    install -m444 -Dt $out/share/fonts/opentype fonts/otf/*.otf
-    install -m444 -Dt $woff2/share/fonts/woff2 fonts/webfonts/*.woff2
-
-    runHook postInstall
-  '';
+  dontBuild = true;
 
   meta = {
     description = "Open-source font by Ksenia Erulevich";
