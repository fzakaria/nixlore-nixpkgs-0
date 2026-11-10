From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_ocamlPackages.{matrix,mosaic,toffee}:_0.1.0_?= =?utf-8?q?=E2=86=92_0.2.0?=
Date: Tue, 10 Nov 2026 14:36:34 +0000
Message-ID: <586157.patch.f4dd0f6ed505@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157/commits/f4dd0f6ed50569887f497c20d4dbb5d7a4b447e6
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mosaic/default.nix | 11 ++++++-----
 pkgs/development/ocaml-modules/mosaic/matrix.nix  |  6 ++++--
 pkgs/development/ocaml-modules/mosaic/toffee.nix  |  6 ++++--
 3 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mosaic/default.nix b/pkgs/development/ocaml-modules/mosaic/default.nix
index 0fe2ab30a7ed..12861f580149 100644
--- a/pkgs/development/ocaml-modules/mosaic/default.nix
+++ b/pkgs/development/ocaml-modules/mosaic/default.nix
@@ -7,18 +7,18 @@
   matrix,
   toffee,
   cmarkit,
-  windtrap,
   ppx_windtrap,
+  thumper,
+  windtrap,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "mosaic";
-  # 0.2.0 too fresh/breaking for downstream deps (k7 & console pin matrix < 0.2.0)
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchzip {
     url = "https://github.com/invariant-hq/mosaic/releases/download/${finalAttrs.version}/mosaic-${finalAttrs.version}.tbz";
-    hash = "sha256-GzCpU24w9QNiBEa9nAtLcqDxfY75XxfoSE5LLYvUCvA=";
+    hash = "sha256-HiOjNCNIFXkQHAQ8d3XZadg95nE231B+4pGVUX3ysUU=";
   };
 
   minimalOCamlVersion = "5.4";
@@ -34,8 +34,9 @@ buildDunePackage (finalAttrs: {
   ];
 
   checkInputs = [
-    windtrap
     ppx_windtrap
+    thumper
+    windtrap
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/mosaic/matrix.nix b/pkgs/development/ocaml-modules/mosaic/matrix.nix
index 98c58be58c54..ec0485fe6000 100644
--- a/pkgs/development/ocaml-modules/mosaic/matrix.nix
+++ b/pkgs/development/ocaml-modules/mosaic/matrix.nix
@@ -1,8 +1,9 @@
 {
   buildDunePackage,
   mosaic,
-  windtrap,
   ppx_windtrap,
+  thumper,
+  windtrap,
 }:
 
 buildDunePackage {
@@ -12,8 +13,9 @@ buildDunePackage {
   minimalOCamlVersion = "5.4";
 
   checkInputs = [
-    windtrap
     ppx_windtrap
+    thumper
+    windtrap
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/mosaic/toffee.nix b/pkgs/development/ocaml-modules/mosaic/toffee.nix
index 061510214b48..51fa7db9f609 100644
--- a/pkgs/development/ocaml-modules/mosaic/toffee.nix
+++ b/pkgs/development/ocaml-modules/mosaic/toffee.nix
@@ -1,8 +1,9 @@
 {
   buildDunePackage,
   mosaic,
-  windtrap,
   ppx_windtrap,
+  thumper,
+  windtrap,
 }:
 
 buildDunePackage {
@@ -12,8 +13,9 @@ buildDunePackage {
   minimalOCamlVersion = "5.1";
 
   checkInputs = [
-    windtrap
     ppx_windtrap
+    windtrap
+    thumper
   ];
 
   doCheck = true;
