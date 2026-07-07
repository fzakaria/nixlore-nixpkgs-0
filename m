From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocamlformat-mlx-lib:_0.28.1.2_?= =?utf-8?q?=E2=86=92_0.29.0.2?=
Date: Tue, 07 Jul 2026 20:09:56 +0000
Message-ID: <539366.patch.4c6479eb4a81@nixpkgs.nixlore.dev>
In-Reply-To: <539366@nixpkgs.nixlore.dev>
References: <539366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539366/commits/4c6479eb4a81c29493bfe5b0382a7e236629f634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlformat-mlx/default.nix |  2 ++
 .../ocaml-modules/ocamlformat-mlx/lib.nix     | 20 ++++++-------------
 2 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
index 4e63c05832f1..fced60a896a8 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
@@ -11,6 +11,8 @@ buildDunePackage {
 
   buildInputs = [
     cmdliner
+  ];
+  propagatedBuildInputs = [
     re
     ocamlformat-mlx-lib
   ];
diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
index 306e0ddebe31..071ac982ab44 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
@@ -3,52 +3,44 @@
   buildDunePackage,
   fetchFromGitHub,
   menhir,
-  alcotest,
   base,
+  cmdliner,
   dune-build-info,
   either,
-  fix,
   fpath,
   menhirLib,
-  menhirSdk,
   ocaml-version,
-  ocamlformat-rpc-lib,
   ocp-indent,
   stdio,
   uuseg,
-  csexp,
   astring,
-  result,
   camlp-streams,
 }:
 buildDunePackage (finalAttrs: {
   pname = "ocamlformat-mlx-lib";
-  version = "0.28.1.2";
+  version = "0.29.0.2";
+
+  minimalOCamlVersion = "4.14";
 
   src = fetchFromGitHub {
     owner = "ocaml-mlx";
     repo = "ocamlformat-mlx";
     tag = finalAttrs.version;
-    hash = "sha256-IxX8FD7v9evHFTCnTJBtnUMUUTWI34zIifpciuJCuhs=";
+    hash = "sha256-Ny9Uwc+rvIHoTfoO8iB9vHwXBJiRuhh8i8xKl9UWZjM=";
   };
 
   propagatedBuildInputs = [
-    alcotest
     base
+    cmdliner
     dune-build-info
     either
-    fix
     fpath
     menhirLib
-    menhirSdk
     ocaml-version
-    ocamlformat-rpc-lib
     ocp-indent
     stdio
     uuseg
-    csexp
     astring
-    result
     camlp-streams
   ];
 
