From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] example-robot-data: use jrl-cmakemodules docs helper
Date: Wed, 08 Jul 2026 09:35:32 +0000
Message-ID: <539525.patch.ed012f795c53@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/ed012f795c53ca7282b408310939cdf084892fa2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/example-robot-data/package.nix      | 13 +++----------
 .../python-modules/example-robot-data/default.nix   |  1 -
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ex/example-robot-data/package.nix b/pkgs/by-name/ex/example-robot-data/package.nix
index d9a84112c608..c88c990dd961 100644
--- a/pkgs/by-name/ex/example-robot-data/package.nix
+++ b/pkgs/by-name/ex/example-robot-data/package.nix
@@ -1,10 +1,7 @@
 {
-  cmake,
-  doxygen,
   fetchFromGitHub,
   lib,
   jrl-cmakemodules,
-  pkg-config,
   stdenv,
 }:
 
@@ -26,17 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    pkg-config
-  ];
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
-  propagatedBuildInputs = [
+  buildInputs = [
     jrl-cmakemodules
   ];
 
-  cmakeFlags = [ (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false) ];
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [ (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false) ];
 
   doCheck = true;
 
diff --git a/pkgs/development/python-modules/example-robot-data/default.nix b/pkgs/development/python-modules/example-robot-data/default.nix
index fe452c73b439..f8ba30e176e9 100644
--- a/pkgs/development/python-modules/example-robot-data/default.nix
+++ b/pkgs/development/python-modules/example-robot-data/default.nix
@@ -27,7 +27,6 @@ toPythonModule (
     propagatedBuildInputs = [
       pinocchio
     ]
-    ++ super.propagatedBuildInputs
     ++ lib.optional buildStandalone example-robot-data;
 
     nativeCheckInputs = [
