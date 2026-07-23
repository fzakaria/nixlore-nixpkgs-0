From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlimages: drop camlimages.lablgtk2
Date: Thu, 23 Jul 2026 13:59:33 +0000
Message-ID: <544866.patch.93186429f2bf@nixpkgs.nixlore.dev>
In-Reply-To: <544866@nixpkgs.nixlore.dev>
References: <544866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544866/commits/93186429f2bf3339ffa9855888ca841c1f37a8b9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlimages/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
index a918c6b3757f..9b8dcf17721d 100644
--- a/pkgs/development/ocaml-modules/camlimages/default.nix
+++ b/pkgs/development/ocaml-modules/camlimages/default.nix
@@ -6,7 +6,6 @@
   dune-configurator,
   cppo,
   graphics,
-  lablgtk,
   stdio,
 }:
 
@@ -14,8 +13,6 @@ buildDunePackage (finalAttrs: {
   pname = "camlimages";
   version = "5.0.5";
 
-  minimalOCamlVersion = "4.07";
-
   src = fetchFromGitLab {
     owner = "camlspotter";
     repo = "camlimages";
@@ -31,17 +28,15 @@ buildDunePackage (finalAttrs: {
     dune-configurator
     findlib
     graphics
-    lablgtk
     stdio
   ];
 
   meta = {
     branch = "5.0";
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://gitlab.com/camlspotter/camlimages";
     description = "OCaml image processing library";
     license = lib.licenses.lgpl2;
     maintainers = [
-      lib.maintainers.vbgl
       lib.maintainers.mt-caret
     ];
   };
