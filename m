From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] python3Packages.nanoeigenpy: use jrl-cmakemodules docs helper
Date: Wed, 08 Jul 2026 09:35:29 +0000
Message-ID: <539525.patch.9c32ac9e9768@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/9c32ac9e9768e90d1d4832fb0431de22a3d55821
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanoeigenpy/default.nix          | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/nanoeigenpy/default.nix b/pkgs/development/python-modules/nanoeigenpy/default.nix
index f5e4424dc825..cb0bc0f29bc3 100644
--- a/pkgs/development/python-modules/nanoeigenpy/default.nix
+++ b/pkgs/development/python-modules/nanoeigenpy/default.nix
@@ -6,8 +6,6 @@
   python,
 
   # nativeBuildInputs
-  cmake,
-  doxygen,
   nanobind,
 
   # propagatedBuildInputs
@@ -50,7 +48,7 @@ buildPythonPackage rec {
     "out"
   ];
 
-  cmakeFlags = [
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_TESTING" true)
     (lib.cmakeBool "BUILD_WITH_CHOLMOD_SUPPORT" true)
@@ -62,16 +60,11 @@ buildPythonPackage rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    nanobind
-  ];
-
+  buildInputs = [ jrl-cmakemodules ];
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [ nanobind ];
   propagatedBuildInputs = [
     suitesparse
     eigen
-    jrl-cmakemodules
   ];
 
   dependencies = [
