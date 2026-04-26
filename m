From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envypn-font: use installFonts
Date: Sun, 26 Apr 2026 00:58:54 +0000
Message-ID: <513541.patch.dd7a495f2394@nixpkgs.nixlore.dev>
In-Reply-To: <513541@nixpkgs.nixlore.dev>
References: <513541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513541/commits/dd7a495f239435d60c05a911e243dbc9260a505e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envypn-font/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/en/envypn-font/package.nix b/pkgs/by-name/en/envypn-font/package.nix
index 2535b2db9a22..5ea85b53d92f 100644
--- a/pkgs/by-name/en/envypn-font/package.nix
+++ b/pkgs/by-name/en/envypn-font/package.nix
@@ -5,6 +5,7 @@
   libfaketime,
   mkfontscale,
   fonttosfnt,
+  installFonts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    installFonts
     libfaketime
     fonttosfnt
     mkfontscale
@@ -38,13 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m 644 -t "$out/share/fonts/misc" *.otb *.pcf.gz
+  postInstall = ''
     mkfontdir "$out/share/fonts/misc"
-
-    runHook postInstall
   '';
 
   meta = {
