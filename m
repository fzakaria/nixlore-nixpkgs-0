From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.owl: fix for GCC 15
Date: Wed, 14 Jan 2026 05:43:55 +0000
Message-ID: <479939.patch.5c603601b15d@nixpkgs.nixlore.dev>
In-Reply-To: <479939@nixpkgs.nixlore.dev>
References: <479939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479939/commits/5c603601b15d623b195c7f819cb030443c7de7e3
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/owl-base/default.nix        | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/owl-base/default.nix b/pkgs/development/ocaml-modules/owl-base/default.nix
index 864a3fa5b870..a9c1b14af8b6 100644
--- a/pkgs/development/ocaml-modules/owl-base/default.nix
+++ b/pkgs/development/ocaml-modules/owl-base/default.nix
@@ -2,17 +2,27 @@
   lib,
   buildDunePackage,
   fetchurl,
+  fetchpatch,
+  applyPatches,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "owl-base";
   version = "1.2";
 
-  duneVersion = "3";
+  src = applyPatches {
+    src = fetchurl {
+      url = "https://github.com/owlbarn/owl/releases/download/${finalAttrs.version}/owl-${finalAttrs.version}.tbz";
+      hash = "sha256-OBei5DkZIsiiIltOM8qV2mgJJGmU5r8pGjAMgtjKxsU=";
+    };
 
-  src = fetchurl {
-    url = "https://github.com/owlbarn/owl/releases/download/${version}/owl-${version}.tbz";
-    hash = "sha256-OBei5DkZIsiiIltOM8qV2mgJJGmU5r8pGjAMgtjKxsU=";
+    patches = [
+      # Compatibility with GCC 15
+      (fetchpatch {
+        url = "https://github.com/owlbarn/owl/commit/3e66ccb0b1d21b73fa703f3d3f416ec0107860a4.patch";
+        hash = "sha256-0bV0ogTvtDoO8kEvE5QcJFRWqOJ1qiXGjXY9Ekp30M0=";
+      })
+    ];
   };
 
   minimalOCamlVersion = "4.10";
@@ -25,4 +35,4 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.bcdarwin ];
     license = lib.licenses.mit;
   };
-}
+})
