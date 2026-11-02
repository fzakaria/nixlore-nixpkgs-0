From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mlx:_0.11_=E2=86=92_0.12?=
Date: Mon, 02 Nov 2026 15:37:34 +0000
Message-ID: <582281.patch.370d62b06306@nixpkgs.nixlore.dev>
In-Reply-To: <582281@nixpkgs.nixlore.dev>
References: <582281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582281/commits/370d62b0630626689b1e4e0814b1423c76c3a5b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlx/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlx/default.nix b/pkgs/development/ocaml-modules/mlx/default.nix
index fab39d7d2b27..1106fb30234f 100644
--- a/pkgs/development/ocaml-modules/mlx/default.nix
+++ b/pkgs/development/ocaml-modules/mlx/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mlx";
-  version = "0.11";
+  version = if lib.versionAtLeast ppxlib.version "0.38" then "0.12" else "0.11";
 
   minimalOCamlVersion = "4.14";
 
@@ -16,7 +16,12 @@ buildDunePackage (finalAttrs: {
     owner = "ocaml-mlx";
     repo = "mlx";
     tag = finalAttrs.version;
-    hash = "sha256-6cz/nbFGSxE1minncJujZi14TmM8ctDygJP4rmewYgo=";
+    hash =
+      {
+        "0.12" = "sha256-7CiSa7YYCnoK1wSVQYyX8WwuWCCtXFKGJabpGameMbU=";
+        "0.11" = "sha256-6cz/nbFGSxE1minncJujZi14TmM8ctDygJP4rmewYgo=";
+      }
+      ."${finalAttrs.version}";
   };
 
   buildInputs = [
