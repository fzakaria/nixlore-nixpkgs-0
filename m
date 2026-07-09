From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] megam: migrate to ocaml-ng 4.14 and modernize build
Date: Thu, 09 Jul 2026 00:12:27 +0000
Message-ID: <539761.patch.caeb363b1c48@nixpkgs.nixlore.dev>
In-Reply-To: <539761@nixpkgs.nixlore.dev>
References: <539761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539761/commits/caeb363b1c4886d7a18d711ac7c14c52c9e3da11
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch from `ocaml` to `ocaml-ng.ocamlPackages_4_14` and inherit `ocaml`
  directly inside the derivation.
- Update `src` to use `hash` instead of deprecated `sha256`.
- Replace deprecated OCaml APIs using `--replace-fail` to ensure failures
  surface during patching.
- Enable `__structuredAttrs` for consistency with current package style.
- Remove redundant override in all-packages.nix now that the derivation
  selects the OCaml version internally.
---
 pkgs/applications/science/misc/megam/default.nix | 15 ++++++++++-----
 pkgs/top-level/all-packages.nix                  |  4 +---
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
index 614b4935a644..53f1760943a0 100644
--- a/pkgs/applications/science/misc/megam/default.nix
+++ b/pkgs/applications/science/misc/megam/default.nix
@@ -2,17 +2,21 @@
   lib,
   stdenv,
   fetchurl,
-  ocaml,
+  ocaml-ng,
   ncurses,
 }:
 
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
+in
+
 stdenv.mkDerivation {
   pname = "megam";
   version = "0.92";
 
   src = fetchurl {
     url = "http://hal3.name/megam/megam_src.tgz";
-    sha256 = "dc0e9f59ff8513449fe3bd40b260141f89c88a4edf6ddc8b8a394c758e49724e";
+    hash = "sha256-3A6fWf+FE0Sf471AsmAUH4nIik7fbdyLijlMdY5Jck4=";
   };
 
   patches = [
@@ -23,12 +27,13 @@ stdenv.mkDerivation {
   postPatch = ''
     # Deprecated in ocaml 3.10 https://github.com/ocaml/ocaml/commit/f6190f3d0c49c5220d443ee8d03ca5072d68aa87
     # Deprecated in ocaml 3.08 https://github.com/ocaml/ocaml/commit/0c7aecb88dc696f66f49f3bed54a037361a26b8d
-    substituteInPlace fastdot_c.c --replace copy_double caml_copy_double --replace Bigarray_val Caml_ba_array_val --replace caml_bigarray caml_ba_array
+    substituteInPlace fastdot_c.c --replace-fail copy_double caml_copy_double --replace-fail Bigarray_val Caml_ba_array_val --replace-fail caml_bigarray caml_ba_array
     # They were already deprecated in 3.12 https://v2.ocaml.org/releases/3.12/htmlman/libref/Array.html
-    substituteInPlace abffs.ml main.ml --replace create_matrix make_matrix
-    substituteInPlace intHashtbl.ml --replace Array.create Array.make
+    substituteInPlace abffs.ml main.ml --replace-fail create_matrix make_matrix
+    substituteInPlace intHashtbl.ml --replace-fail Array.create Array.make
   '';
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ ocaml ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07a3a5087eec..65d5ae575b6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10633,9 +10633,7 @@ with pkgs;
     cudaSupport = true;
   };
 
-  megam = callPackage ../applications/science/misc/megam {
-    inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
-  };
+  megam = callPackage ../applications/science/misc/megam { };
 
   spyder = with python3.pkgs; toPythonApplication spyder;
 
