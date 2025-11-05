From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boltztrap2: enable tests
Date: Wed, 05 Nov 2025 04:51:33 +0000
Message-ID: <458720.patch.0e70d3eab38d@nixpkgs.nixlore.dev>
In-Reply-To: <458720@nixpkgs.nixlore.dev>
References: <458720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458720/commits/0e70d3eab38de3de7311eb945d071be1add16d5f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing on aarch64 platforms because they assume the
CPU under test == CPU used to dump "golden" numpy arrays.
---
 .../python-modules/boltztrap2/default.nix     | 40 ++++++++++++++-----
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 791596ce4a34..56581c0981b8 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -1,18 +1,19 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitLab,
+  stdenv,
   spglib,
   numpy,
   scipy,
   matplotlib,
   ase,
   netcdf4,
-  pythonOlder,
   cython,
   cmake,
   setuptools,
   setuptools-scm,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -26,12 +27,11 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  disabled = pythonOlder "3.5";
-
-  src = fetchPypi {
-    pname = "boltztrap2";
-    inherit version;
-    hash = "sha256-JUIGh/6AF+xYLmF3QN47/A5E9zPKdhO2lhn97giZJ48=";
+  src = fetchFromGitLab {
+    owner = "sousaw";
+    repo = "BoltzTraP2";
+    tag = "v${version}";
+    hash = "sha256-eocstudmgMkuxa94txU8uqIp8HpNEuWQys7WvRRZ4as=";
   };
 
   postPatch = ''
@@ -57,11 +57,29 @@ buildPythonPackage rec {
     netcdf4
   ];
 
-  # pypi release does no include files for tests
-  doCheck = false;
-
   pythonImportsCheck = [ "BoltzTraP2" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preInstallCheck = ''
+    tar xf data.tar.xz
+    rm -rf BoltzTraP2
+  '';
+
+  pytestFlags = [ "tests" ];
+
+  disabledTests = lib.optionals (stdenv.system != "x86_64-linux") [
+    # Tests np.load numpy arrays from disk that were, apparently, saved on
+    # x86_64-linux. Then these files are used to compare results of
+    # calculations, which won't work as expected if running on a different
+    # platform.
+    "test_DOS_Si"
+    "test_BTPDOS_Si"
+    "test_calc_cv_Si"
+    "test_fermiintegrals_Si"
+    "test_fitde3D_saved_noder"
+  ];
+
   meta = with lib; {
     description = "Band-structure interpolator and transport coefficient calculator";
     mainProgram = "btp2";
