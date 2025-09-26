From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.ocamlmod: 0.0.9 -> 0.1.1
Date: Fri, 26 Sep 2025 09:26:38 +0000
Message-ID: <446286.patch.b1c58f7f210c@nixpkgs.nixlore.dev>
In-Reply-To: <446286@nixpkgs.nixlore.dev>
References: <446286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446286/commits/b1c58f7f210c3356e68ea370be766d852925d8f0
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/tools/ocaml/ocamlmod/default.nix

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 .../tools/ocaml/ocamlmod/default.nix          | 67 ++++++-------------
 1 file changed, 22 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlmod/default.nix b/pkgs/development/tools/ocaml/ocamlmod/default.nix
index 3a907026526e..3f3f6bbe7f8b 100644
--- a/pkgs/development/tools/ocaml/ocamlmod/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlmod/default.nix
@@ -1,56 +1,33 @@
 {
   lib,
-  stdenv,
-  fetchurl,
   ocaml,
-  findlib,
-  ocamlbuild,
-  ounit,
+  buildDunePackage,
+  fetchurl,
+  ounit2,
 }:
 
-let
-  # ounit is only available for OCaml >= 4.08
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
-in
+buildDunePackage (finalAttrs: {
+  pname = "ocamlmod";
+  version = "0.1.1";
 
-lib.throwIf (lib.versionAtLeast ocaml.version "5.0") "ocamlmod is not available for OCaml ≥ 5.0"
+  minimalOCamlVersion = "4.03";
 
-  stdenv.mkDerivation
-  {
-    pname = "ocamlmod";
-    version = "0.0.9";
+  src = fetchurl {
+    url = "https://github.com/gildor478/ocamlmod/releases/download/v${finalAttrs.version}/ocamlmod-${finalAttrs.version}.tbz";
+    hash = "sha256-qMG+y/iS+L4qtKiJX01pTTAdQuGLoIA+so1fqY9bm8o=";
+  };
 
-    src = fetchurl {
-      url = "https://forge.ocamlcore.org/frs/download.php/1702/ocamlmod-0.0.9.tar.gz";
-      sha256 = "0cgp9qqrq7ayyhddrmqmq1affvfqcn722qiakjq4dkywvp67h4aa";
-    };
+  doCheck = lib.versionAtLeast ocaml.version "4.08";
+  checkInputs = [ ounit2 ];
 
-    strictDeps = !doCheck;
+  dontStrip = true;
 
-    nativeBuildInputs = [
-      ocaml
-      findlib
-      ocamlbuild
+  meta = {
+    homepage = "https://github.com/gildor478/ocamlmod";
+    description = "Generate OCaml modules from source files";
+    maintainers = with lib.maintainers; [
+      maggesi
     ];
-
-    configurePhase =
-      "ocaml setup.ml -configure --prefix $out" + lib.optionalString doCheck " --enable-tests";
-    buildPhase = "ocaml setup.ml -build";
-    installPhase = "ocaml setup.ml -install";
-
-    inherit doCheck;
-    nativeCheckInputs = [ ounit ];
-
-    checkPhase = "ocaml setup.ml -test";
-
-    dontStrip = true;
-
-    meta = {
-      homepage = "https://forge.ocamlcore.org/projects/ocamlmod/ocamlmod";
-      description = "Generate OCaml modules from source files";
-      platforms = ocaml.meta.platforms or [ ];
-      maintainers = with lib.maintainers; [
-        maggesi
-      ];
-    };
-  }
+    mainProgram = "ocamlmod";
+  };
+})
