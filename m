From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraftia: use installFonts
Date: Sun, 29 Mar 2026 22:16:34 +0000
Message-ID: <504832.patch.64b2a9b1d473@nixpkgs.nixlore.dev>
In-Reply-To: <504832@nixpkgs.nixlore.dev>
References: <504832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504832/commits/64b2a9b1d473077f99ce5e5023e58be6966617db
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/mi/minecraftia/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/minecraftia/package.nix b/pkgs/by-name/mi/minecraftia/package.nix
index 9e4d4df5a96a..9b2425ef8837 100644
--- a/pkgs/by-name/mi/minecraftia/package.nix
+++ b/pkgs/by-name/mi/minecraftia/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchzip,
   stdenvNoCC,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,13 +15,7 @@ stdenvNoCC.mkDerivation {
     stripRoot = false;
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/truetype $src/Minecraftia.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://fontlibrary.org/en/font/minecraftia";
