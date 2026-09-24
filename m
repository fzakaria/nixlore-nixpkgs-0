From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.decompress:_1.5.3_=E2=86=92_1.6.0?=
Date: Thu, 24 Sep 2026 04:38:09 +0000
Message-ID: <566389.patch.2bc01efb4b88@nixpkgs.nixlore.dev>
In-Reply-To: <566389@nixpkgs.nixlore.dev>
References: <566389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566389/commits/2bc01efb4b8806e6354733feb20a661692dff304
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/decompress/default.nix      | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/ocaml-modules/decompress/default.nix b/pkgs/development/ocaml-modules/decompress/default.nix
index 8e6ef34a1578..68f928527371 100644
--- a/pkgs/development/ocaml-modules/decompress/default.nix
+++ b/pkgs/development/ocaml-modules/decompress/default.nix
@@ -1,31 +1,26 @@
 {
   lib,
+  ocaml,
   fetchurl,
   buildDunePackage,
   checkseum,
   optint,
   cmdliner,
-  bigstringaf,
   alcotest,
   camlzip,
   base64,
-  ctypes,
   fmt,
   crowbar,
-  rresult,
-  astring,
-  bos,
+  bstr,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "decompress";
-  version = "1.5.3";
-
-  minimalOCamlVersion = "4.08";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/decompress/releases/download/v${finalAttrs.version}/decompress-${finalAttrs.version}.tbz";
-    hash = "sha256-+R5peL7/P8thRA0y98mcmfHoZUtPsYQIdB02A1NzrGA=";
+    hash = "sha256-qi6ELcAJvN3LtcB5H12+7ivaWhBOzHaBqjesQlN+MSE=";
   };
 
   buildInputs = [ cmdliner ];
@@ -35,17 +30,14 @@ buildDunePackage (finalAttrs: {
   ];
   checkInputs = [
     alcotest
-    astring
-    bigstringaf
-    bos
-    ctypes
     fmt
     camlzip
     base64
     crowbar
-    rresult
+    bstr
   ];
-  doCheck = true;
+  # bstr is not available for OCaml < 4.13
+  doCheck = lib.versionAtLeast ocaml.version "4.13";
 
   meta = {
     description = "Pure OCaml implementation of Zlib";
