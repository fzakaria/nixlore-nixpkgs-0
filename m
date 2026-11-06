From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_dune-release:_2.2.1_=E2=86=92_2.3.0?=
Date: Fri, 06 Nov 2026 09:57:51 +0000
Message-ID: <583955.patch.340b2a6037ec@nixpkgs.nixlore.dev>
In-Reply-To: <583955@nixpkgs.nixlore.dev>
References: <583955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583955/commits/340b2a6037ec4f8b6f5b17bdc9ca610c81433ae2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/dune-release/default.nix           |  7 ++-----
 .../tools/ocaml/dune-release/opam-2_6.patch        | 14 --------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/tools/ocaml/dune-release/opam-2_6.patch

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index f054352b1a60..58c90b19a83f 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -41,16 +41,13 @@ let
 in
 buildDunePackage (finalAttrs: {
   pname = "dune-release";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/ocamllabs/dune-release/releases/download/${finalAttrs.version}/dune-release-${finalAttrs.version}.tbz";
-    hash = "sha256-A0es0mk6aEMdKvweVfffkaezfgIi1DWAr3dLmNwGOTo=";
+    hash = "sha256-T5egUxBe6gukCXo77TH4/JNyjqSdkpKRLdLxuf8CaD8=";
   };
 
-  # Compatibility with opam-format 2.6
-  patches = [ ./opam-2_6.patch ];
-
   nativeBuildInputs = [ makeWrapper ] ++ runtimeInputs;
   buildInputs = [
     curly
diff --git a/pkgs/development/tools/ocaml/dune-release/opam-2_6.patch b/pkgs/development/tools/ocaml/dune-release/opam-2_6.patch
deleted file mode 100644
index c21b43d277bd..000000000000
--- a/pkgs/development/tools/ocaml/dune-release/opam-2_6.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/bin/opam.ml b/bin/opam.ml
-index 8ddcfed..d39912d 100644
---- a/bin/opam.ml
-+++ b/bin/opam.ml
-@@ -49,7 +49,8 @@ let write_opam_file ~dry_run ~id ~url ~opam_f pkg dest_opam_file =
-             opam_f v);
-       Pkg.opam_descr pkg >>= fun descr ->
-       let descr =
--        OpamFile.Descr.read_from_string (Opam.Descr.to_string descr)
-+        OpamFile.Descr_legacy.read_from_string (Opam.Descr.to_string descr)
-+        |> OpamFile.Descr.of_legacy
-       in
-       let opam =
-         Opam_file.upgrade ~filename ~url ~id opam_t ~version:(`V1 descr)
