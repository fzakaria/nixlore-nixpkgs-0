From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.cascade:_1.2.1_=E2=86=92_1.3.0?=
Date: Mon, 07 Dec 2026 06:07:43 +0000
Message-ID: <598622.patch.555e01135a88@nixpkgs.nixlore.dev>
In-Reply-To: <598622@nixpkgs.nixlore.dev>
References: <598622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598622/commits/555e01135a88ee082686ff15cd12e498620bb8f3
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cascade/default.nix | 11 +++++++----
 pkgs/top-level/ocaml-packages.nix                  |  4 +++-
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cascade/default.nix b/pkgs/development/ocaml-modules/cascade/default.nix
index 539f0fde842f..fd4871d82f26 100644
--- a/pkgs/development/ocaml-modules/cascade/default.nix
+++ b/pkgs/development/ocaml-modules/cascade/default.nix
@@ -6,6 +6,8 @@
   dune-build-info,
   fetchFromGitHub,
   fmt,
+  git,
+  jsont,
   lib,
   logs,
   markup,
@@ -18,7 +20,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "cascade";
-  version = "1.2.1";
+  version = "1.3.0";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
@@ -26,7 +28,7 @@ buildDunePackage (finalAttrs: {
     owner = "samoht";
     repo = "cascade";
     tag = finalAttrs.version;
-    hash = "sha256-rjuySiVqOq6Ywrozkt2mNaWyXQkXuSynBj8ebv9TLpE=";
+    hash = "sha256-ue9g+XI36AY7VlBLpcheYG1WbS7hPBtdqSaN22G52R8=";
   };
 
   propagatedBuildInputs = [
@@ -43,6 +45,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    git
     mdx.out
     python3
   ];
@@ -50,9 +53,9 @@ buildDunePackage (finalAttrs: {
     (mdx.override { inherit logs; })
     alcobar
     bytesrw
+    jsont
   ];
-  # Some checks fail: linking error related to bytesrw
-  doCheck = false;
+  doCheck = true;
 
   meta = {
     description = "CSS generation and manipulation library for OCaml";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7c376b2b121a..f49d4cd1f2a9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -253,7 +253,9 @@ let
           git-binary = pkgs.git;
         };
 
-        cascade = callPackage ../development/ocaml-modules/cascade { };
+        cascade = callPackage ../development/ocaml-modules/cascade {
+          inherit (pkgs) git;
+        };
 
         cbor = callPackage ../development/ocaml-modules/cbor { };
 
