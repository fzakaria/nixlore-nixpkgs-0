From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_opam:_2.5.2_=E2=86=92_2.6.1?=
Date: Thu, 17 Sep 2026 14:12:16 +0000
Message-ID: <564221.patch.cfe72057fb17@nixpkgs.nixlore.dev>
In-Reply-To: <564221@nixpkgs.nixlore.dev>
References: <564221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564221/commits/cfe72057fb17c3a030a97fce0e2121060e7f1513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-core/default.nix            |  2 ++
 .../ocaml-modules/opam-repository/default.nix      |  7 ++++++-
 .../tools/ocaml/dune-release/default.nix           |  3 +++
 .../tools/ocaml/dune-release/opam-2_6.patch        | 14 ++++++++++++++
 pkgs/development/tools/ocaml/opam/default.nix      |  6 ++----
 5 files changed, 27 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/tools/ocaml/dune-release/opam-2_6.patch

diff --git a/pkgs/development/ocaml-modules/opam-core/default.nix b/pkgs/development/ocaml-modules/opam-core/default.nix
index dc907ac3b435..02a2864b6c37 100644
--- a/pkgs/development/ocaml-modules/opam-core/default.nix
+++ b/pkgs/development/ocaml-modules/opam-core/default.nix
@@ -14,6 +14,8 @@
 buildDunePackage {
   pname = "opam-core";
 
+  minimalOCamlVersion = "4.11";
+
   inherit (opam) src version;
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/opam-repository/default.nix b/pkgs/development/ocaml-modules/opam-repository/default.nix
index 529b7c184939..ac6a63869093 100644
--- a/pkgs/development/ocaml-modules/opam-repository/default.nix
+++ b/pkgs/development/ocaml-modules/opam-repository/default.nix
@@ -2,8 +2,10 @@
   lib,
   buildDunePackage,
   opam-format,
-  curl,
   patch,
+  tar,
+  checkseum,
+  decompress,
 }:
 
 buildDunePackage {
@@ -14,6 +16,9 @@ buildDunePackage {
   propagatedBuildInputs = [
     opam-format
     patch
+    tar
+    checkseum
+    decompress
   ];
 
   configureFlags = [ "--disable-checks" ];
diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index 7b91e0517790..f054352b1a60 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -48,6 +48,9 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-A0es0mk6aEMdKvweVfffkaezfgIi1DWAr3dLmNwGOTo=";
   };
 
+  # Compatibility with opam-format 2.6
+  patches = [ ./opam-2_6.patch ];
+
   nativeBuildInputs = [ makeWrapper ] ++ runtimeInputs;
   buildInputs = [
     curly
diff --git a/pkgs/development/tools/ocaml/dune-release/opam-2_6.patch b/pkgs/development/tools/ocaml/dune-release/opam-2_6.patch
new file mode 100644
index 000000000000..c21b43d277bd
--- /dev/null
+++ b/pkgs/development/tools/ocaml/dune-release/opam-2_6.patch
@@ -0,0 +1,14 @@
+diff --git a/bin/opam.ml b/bin/opam.ml
+index 8ddcfed..d39912d 100644
+--- a/bin/opam.ml
++++ b/bin/opam.ml
+@@ -49,7 +49,8 @@ let write_opam_file ~dry_run ~id ~url ~opam_f pkg dest_opam_file =
+             opam_f v);
+       Pkg.opam_descr pkg >>= fun descr ->
+       let descr =
+-        OpamFile.Descr.read_from_string (Opam.Descr.to_string descr)
++        OpamFile.Descr_legacy.read_from_string (Opam.Descr.to_string descr)
++        |> OpamFile.Descr.of_legacy
+       in
+       let opam =
+         Opam_file.upgrade ~filename ~url ~id opam_t ~version:(`V1 descr)
diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index b0e3a16411f8..7d7c2ec1170a 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -11,15 +11,13 @@
   bubblewrap,
 }:
 
-assert lib.versionAtLeast ocaml.version "4.08.0";
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "opam";
-  version = "2.5.2";
+  version = "2.6.1";
 
   src = fetchurl {
     url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
-    hash = "sha256-s2I4CVZ/Ge1rXWebjHu8C97JQYv/Sodf8HmdRG2FVcM=";
+    hash = "sha256-67r/pBkuadYS0sGl/FoVsycwMi1+NLxEVq1AdruYcAc=";
   };
 
   strictDeps = true;
