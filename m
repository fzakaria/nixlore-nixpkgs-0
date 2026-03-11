From: "haschwalth00B" <srivatsapoojary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vegur: use installFonts hook
Date: Wed, 11 Mar 2026 16:52:28 +0000
Message-ID: <498949.patch.8b19ddb3e5fe@nixpkgs.nixlore.dev>
In-Reply-To: <498949@nixpkgs.nixlore.dev>
References: <498949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498949/commits/8b19ddb3e5feba71c4e7224bde11b97436a742fe
X-GitHub-Login: Haschwalth00B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vegur/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/vegur/package.nix b/pkgs/by-name/ve/vegur/package.nix
index caddd6e69efc..92a05470e7cb 100644
--- a/pkgs/by-name/ve/vegur/package.nix
+++ b/pkgs/by-name/ve/vegur/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -16,13 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://dotcolon.net/fonts/vegur/";
