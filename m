From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pygsl: pin gsl version
Date: Sat, 05 Dec 2026 19:38:14 +0000
Message-ID: <598074.patch.a93857761256@nixpkgs.nixlore.dev>
In-Reply-To: <598074@nixpkgs.nixlore.dev>
References: <598074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598074/commits/a9385776125683ee38d01ab913ef06f16a609919
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygsl/default.nix          | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
index 350e2104350b..a1bc4c288824 100644
--- a/pkgs/development/python-modules/pygsl/default.nix
+++ b/pkgs/development/python-modules/pygsl/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
+  fetchurl,
   pkg-config,
   gsl,
   swig,
@@ -10,7 +11,25 @@
   numpy,
   pytestCheckHook,
 }:
+let
+  gsl_2_8 = gsl.overrideAttrs (
+    prevAttrs: finalAttrs: {
+      version = "2.8";
+      src = fetchurl {
+        inherit (finalAttrs.src) url;
+        hash = "sha256-apnu7RVjLGNUiVsd1ULtWoVcDxXZrRMmxv4rLJ5CMZA=";
+      };
 
+      patches = [
+        (fetchpatch2 {
+          url = "https://github.com/macports/macports-ports/raw/90be777d2ce451d3c23783cb2be0efab9732e4d0/math/gsl/files/patch-fix-linking.diff";
+          extraPrefix = "";
+          hash = "sha256-lweYndIxcM5+4ckIUubkD9XbJbqkfdK+y9c3aRzmq0M=";
+        })
+      ];
+    }
+  );
+in
 buildPythonPackage rec {
   pname = "pygsl";
   version = "2.6.7";
@@ -28,7 +47,7 @@ buildPythonPackage rec {
     swig
   ];
   buildInputs = [
-    gsl
+    gsl_2_8
   ];
 
   build-system = [
