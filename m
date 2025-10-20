From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] plfit: python -> withPython
Date: Mon, 20 Oct 2025 18:40:06 +0000
Message-ID: <453948.patch.8017563e0860@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948/commits/8017563e08605fbc54a424e6ae0886adae05f294
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improves the override interface, because `withPython` does not conflict
with the old `python` package.
---
 pkgs/by-name/pl/plfit/package.nix  | 9 ++++++---
 pkgs/top-level/all-packages.nix    | 4 ----
 pkgs/top-level/python-packages.nix | 7 ++++++-
 3 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pl/plfit/package.nix b/pkgs/by-name/pl/plfit/package.nix
index 90f103aea0e3..c0fd37234e2d 100644
--- a/pkgs/by-name/pl/plfit/package.nix
+++ b/pkgs/by-name/pl/plfit/package.nix
@@ -3,11 +3,14 @@
   fetchFromGitHub,
   lib,
   llvmPackages,
+  withPython ? false,
   python ? null,
   stdenv,
   swig,
 }:
 
+assert withPython -> python != null;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "plfit";
   version = "1.0.1";
@@ -19,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0JrPAq/4yzr7XbxvcnFj8CKmMyZT05PkSdGprNdAsJA=";
   };
 
-  postPatch = lib.optionalString (python != null) ''
+  postPatch = lib.optionalString withPython ''
     substituteInPlace src/CMakeLists.txt \
       --replace-fail ' ''${Python3_SITEARCH}' ' ${placeholder "out"}/${python.sitePackages}' \
       --replace-fail ' ''${Python3_SITELIB}' ' ${placeholder "out"}/${python.sitePackages}'
@@ -28,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
   ]
-  ++ lib.optionals (python != null) [
+  ++ lib.optionals withPython [
     python
     swig
   ];
@@ -36,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DPLFIT_USE_OPENMP=ON"
   ]
-  ++ lib.optionals (python != null) [
+  ++ lib.optionals withPython [
     "-DPLFIT_COMPILE_PYTHON_MODULE=ON"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f210e8c9955..33c3f1ceaf05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3684,10 +3684,6 @@ with pkgs;
     beamPackages = beam.packages.erlang_26.extend (self: super: { elixir = elixir_1_17; });
   };
 
-  plfit = callPackage ../by-name/pl/plfit/package.nix {
-    python = null;
-  };
-
   inherit (callPackage ../development/tools/pnpm { })
     pnpm_8
     pnpm_9
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d33cccb45a51..e6af27c88db7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11947,7 +11947,12 @@ self: super: with self; {
 
   plexwebsocket = callPackage ../development/python-modules/plexwebsocket { };
 
-  plfit = toPythonModule (pkgs.plfit.override { inherit (self) python; });
+  plfit = toPythonModule (
+    pkgs.plfit.override {
+      withPython = true;
+      inherit (self) python;
+    }
+  );
 
   plink = callPackage ../development/python-modules/plink { };
 
