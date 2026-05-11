From: "Sandesh" <sandeshraj0410@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] geist-font: use installFonts hook
Date: Mon, 11 May 2026 19:08:17 +0000
Message-ID: <519116.patch.a6b0c2bc7822@nixpkgs.nixlore.dev>
In-Reply-To: <519116@nixpkgs.nixlore.dev>
References: <519116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519116/commits/a6b0c2bc78228f44beb97267c54e5239ab93428a
X-GitHub-Login: Sandesh282
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geist-font/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
index f3445bea363a..9bcbdf051735 100644
--- a/pkgs/by-name/ge/geist-font/package.nix
+++ b/pkgs/by-name/ge/geist-font/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -17,13 +18,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D source/fonts/{Geist,GeistMono}/otf/*.otf -t $out/share/fonts/opentype
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Font family created by Vercel in collaboration with Basement Studio";
