From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.freud: small formatting changes
Date: Thu, 28 Aug 2025 03:29:39 +0000
Message-ID: <437765.patch.0cd00aa2e4d2@nixpkgs.nixlore.dev>
In-Reply-To: <437765@nixpkgs.nixlore.dev>
References: <437765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437765/commits/0cd00aa2e4d2a4a36eb2316b59bad197e0d73b58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/freud/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
index 711bb3d025c7..31d68996bfbf 100644
--- a/pkgs/development/python-modules/freud/default.nix
+++ b/pkgs/development/python-modules/freud/default.nix
@@ -3,15 +3,23 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+
+  # build-system
   cmake,
   cython,
   oldest-supported-numpy,
   scikit-build,
   setuptools,
+
+  # buildInputs
   tbb,
+
+  # dependencies
   numpy,
   rowan,
   scipy,
+
+  # tests
   pytestCheckHook,
   python,
   gsd,
@@ -50,7 +58,7 @@ buildPythonPackage rec {
     touch extern/{voro++,fsph,Eigen}/.git
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     cmake
     cython
     oldest-supported-numpy
@@ -58,9 +66,11 @@ buildPythonPackage rec {
     setuptools
   ];
   dontUseCmakeConfigure = true;
-  buildInputs = [ tbb ];
+  buildInputs = [
+    tbb
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     rowan
     scipy
