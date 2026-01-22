From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/81] ocamlPackages.camlimages: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:31:39 +0000
Message-ID: <482503.patch.757294612888@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/75729461288845139cdaaf33f6b9a896b95f6137
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlimages/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
index 9676e4e817e2..a918c6b3757f 100644
--- a/pkgs/development/ocaml-modules/camlimages/default.nix
+++ b/pkgs/development/ocaml-modules/camlimages/default.nix
@@ -10,7 +10,7 @@
   stdio,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "camlimages";
   version = "5.0.5";
 
@@ -18,8 +18,8 @@ buildDunePackage rec {
 
   src = fetchFromGitLab {
     owner = "camlspotter";
-    repo = pname;
-    rev = version;
+    repo = "camlimages";
+    rev = finalAttrs.version;
     hash = "sha256-/Dkj8IBVPjGCJCXrLOuJtuaa+nD/a9e8/N+TN9ukw4k=";
   };
 
@@ -37,7 +37,7 @@ buildDunePackage rec {
 
   meta = {
     branch = "5.0";
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "OCaml image processing library";
     license = lib.licenses.lgpl2;
     maintainers = [
@@ -45,4 +45,4 @@ buildDunePackage rec {
       lib.maintainers.mt-caret
     ];
   };
-}
+})
