From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] penna: use installFonts
Date: Sun, 05 Apr 2026 10:44:43 +0000
Message-ID: <506918.patch.d4e4485cad29@nixpkgs.nixlore.dev>
In-Reply-To: <506918@nixpkgs.nixlore.dev>
References: <506918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506918/commits/d4e4485cad293fbd681ae712e4eaf32e82544b21
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/penna/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/penna/package.nix b/pkgs/by-name/pe/penna/package.nix
index dd5094dc2518..34b69774d8c2 100644
--- a/pkgs/by-name/pe/penna/package.nix
+++ b/pkgs/by-name/pe/penna/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -18,13 +19,7 @@ stdenvNoCC.mkDerivation {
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
     homepage = "https://dotcolon.net/font/penna/";
