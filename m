From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna-dashboard: fix missing bundle.js
Date: Mon, 31 Aug 2026 10:18:01 +0000
Message-ID: <558339.patch.97b32ba935c9@nixpkgs.nixlore.dev>
In-Reply-To: <558339@nixpkgs.nixlore.dev>
References: <558339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558339/commits/97b32ba935c93c1ae021cb5031804428a0b2fde8
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../optuna-dashboard/default.nix              | 34 +++++--------------
 1 file changed, 9 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
index 4dbf8e444aa7..414add42e916 100644
--- a/pkgs/development/python-modules/optuna-dashboard/default.nix
+++ b/pkgs/development/python-modules/optuna-dashboard/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   alembic,
   boto3,
   botorch,
@@ -8,7 +7,6 @@
   buildPythonPackage,
   cmaes,
   colorlog,
-  fetchFromGitHub,
   httpx,
   moto,
   numpy,
@@ -23,6 +21,7 @@
   setuptools,
   streamlit,
   tqdm,
+  fetchPypi,
 }:
 
 buildPythonPackage rec {
@@ -30,11 +29,11 @@ buildPythonPackage rec {
   version = "0.20.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "optuna";
-    repo = "optuna-dashboard";
-    tag = "v${version}";
-    hash = "sha256-pg1R8tZjfLDDzDWiLRmaU1a1mKDzeZliPC2X0UV+xEw=";
+  # bundle.js cannot be built with nix in 0.20.0. This should be fixed in the next release.
+  src = fetchPypi {
+    pname = "optuna_dashboard";
+    inherit version;
+    sha256 = "52a6da480a2500b6993c8fa61c81063b0dbe730edbd9f651c81b318393cca71d";
   };
 
   dependencies = [
@@ -64,30 +63,15 @@ buildPythonPackage rec {
     streamlit
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # AttributeError: module 'numpy' has no attribute 'float128' ==> not available on 64-bit Darwin
-    "test_infer_sortable"
-    "test_serialize_numpy_floating"
-  ];
-
-  # Disable tests that use playwright (needs network)
-  disabledTestPaths = [
-    "e2e_tests/test_dashboard/test_usecases/test_preferential_optimization.py"
-    "e2e_tests/test_dashboard/test_usecases/test_study_history.py"
-    "e2e_tests/test_dashboard/visual_regression_test.py"
-    "e2e_tests/test_standalone/test_study_list.py"
-  ];
-
   pythonImportsCheck = [ "optuna_dashboard" ];
 
-  # Temporarily disable tests as they hang due to a torch bug on darwin
-  # Will revert in https://github.com/NixOS/nixpkgs/pull/424873
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  # the source distribution ships without tests
+  doCheck = false;
 
   meta = {
     description = "Real-time Web Dashboard for Optuna";
     homepage = "https://github.com/optuna/optuna-dashboard";
-    changelog = "https://github.com/optuna/optuna-dashboard/releases/tag/${src.tag}";
+    changelog = "https://github.com/optuna/optuna-dashboard/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jherland ];
     mainProgram = "optuna-dashboard";
