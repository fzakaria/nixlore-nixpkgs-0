From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocaml-r:_0.6.0_=E2=86=92_0.7.0?=
Date: Wed, 10 Jun 2026 04:47:26 +0000
Message-ID: <530217.patch.28c43f1cb366@nixpkgs.nixlore.dev>
In-Reply-To: <530217@nixpkgs.nixlore.dev>
References: <530217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530217/commits/28c43f1cb3669e7cde42ca9a6cad97f0dc0cb48e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with R 4.6
---
 .../ocaml-modules/ocaml-r/default.nix         | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
index 9dc2aa7505be..4399befb2314 100644
--- a/pkgs/development/ocaml-modules/ocaml-r/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-r/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchurl,
   fetchpatch,
   buildDunePackage,
   pkg-config,
@@ -12,24 +12,22 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ocaml-r";
-  version = "0.6.0";
+  version = "0.7.0";
 
-  duneVersion = "3";
-
-  minimalOCamlVersion = "4.08";
-
-  src = fetchFromGitHub {
-    owner = "pveber";
-    repo = "ocaml-r";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jPyVMxjeh9+xu0dD1gelAxcOhxouKczyvzVoKZ5oSrs=";
+  src = fetchurl {
+    url = "https://github.com/pveber/ocaml-r/releases/download/v${finalAttrs.version}/ocaml-r-${finalAttrs.version}.tbz";
+    hash = "sha256-nbO36z/bSMb2vQjW5A9O2hjuF2RVzefFN53l/u3KF+o=";
   };
 
-  # Finds R and Rmathlib separately
+  # Compatibility with R 4.6
   patches = [
     (fetchpatch {
-      url = "https://github.com/pveber/ocaml-r/commit/aa96dc5.patch";
-      sha256 = "sha256-xW33W2ciesyUkDKEH08yfOXv0wP0V6X80or2/n2Nrb4=";
+      url = "https://github.com/pveber/ocaml-r/commit/c70704dd9ff1ed6b4035beef3316dc95275aaf4f.patch";
+      hash = "sha256-I3SX+6gVo9l7epeFhtae8Ji4q51mr53sv7MPxvRBdJg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/pveber/ocaml-r/commit/c90ce656bd55236e74907f2ef5bc70ff11a0cedc.patch";
+      hash = "sha256-ACU4d8Npq1IXR3hysk6npHHU8ZRcAgRkHg/c+Sb8dkM=";
     })
   ];
 
@@ -48,7 +46,7 @@ buildDunePackage (finalAttrs: {
 
   meta = {
     description = "OCaml bindings for the R interpreter";
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://github.com/pveber/ocaml-r/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.bcdarwin ];
   };
