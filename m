From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] treewide: replace negated `pythonAtLeast` with `pythonOlder`
Date: Sat, 19 Jul 2025 09:22:35 +0000
Message-ID: <426616.patch.4ee0fa145ca8@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/4ee0fa145ca81494096a52c23de3206087cf2b37
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crashtest/default.nix         | 4 ++--
 pkgs/development/python-modules/depyf/default.nix             | 3 ++-
 pkgs/development/python-modules/nixpkgs/default.nix           | 4 ++--
 pkgs/development/python-modules/qcs-api-client/default.nix    | 3 +--
 .../python-modules/scikit-hep-testdata/default.nix            | 4 ++--
 pkgs/top-level/python-packages.nix                            | 4 +---
 6 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/crashtest/default.nix b/pkgs/development/python-modules/crashtest/default.nix
index e6c139578562..9b0284774cf5 100644
--- a/pkgs/development/python-modules/crashtest/default.nix
+++ b/pkgs/development/python-modules/crashtest/default.nix
@@ -2,14 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "crashtest";
   version = "0.4.1";
   format = "setuptools";
-  disabled = !(pythonAtLeast "3.6");
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/depyf/default.nix b/pkgs/development/python-modules/depyf/default.nix
index a59dec3ac9ff..2be1666adbf3 100644
--- a/pkgs/development/python-modules/depyf/default.nix
+++ b/pkgs/development/python-modules/depyf/default.nix
@@ -16,6 +16,7 @@
   pytestCheckHook,
   torch,
   pythonAtLeast,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -72,7 +73,7 @@ buildPythonPackage rec {
 
   # All remaining tests fail with:
   # ValueError: invalid literal for int() with base 10: 'L1'
-  doCheck = !(pythonAtLeast "3.13");
+  doCheck = pythonOlder "3.13";
 
   pythonImportsCheck = [ "depyf" ];
 
diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
index 989eb91287d8..b939bfa320c0 100644
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ b/pkgs/development/python-modules/nixpkgs/default.nix
@@ -4,14 +4,14 @@
   fetchPypi,
   pbr,
   pythonix,
-  pythonAtLeast,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "nixpkgs";
   version = "0.2.4";
   format = "setuptools";
-  disabled = !pythonAtLeast "3.5";
+  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/qcs-api-client/default.nix b/pkgs/development/python-modules/qcs-api-client/default.nix
index 3f7a6b5e2f1c..966fed6011e8 100644
--- a/pkgs/development/python-modules/qcs-api-client/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client/default.nix
@@ -13,7 +13,6 @@
   pytest-asyncio,
   pytestCheckHook,
   python-dateutil,
-  pythonAtLeast,
   pythonOlder,
   tenacity,
   respx,
@@ -76,7 +75,7 @@ buildPythonPackage rec {
   ];
 
   # Tests are failing on Python 3.11, Fatal Python error: Aborted
-  doCheck = !(pythonAtLeast "3.11");
+  doCheck = pythonOlder "3.11";
 
   pythonImportsCheck = [ "qcs_api_client" ];
 
diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
index f3ec89b963ca..711f2a4a5ec9 100644
--- a/pkgs/development/python-modules/scikit-hep-testdata/default.nix
+++ b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
@@ -9,7 +9,7 @@
   # dependencies
   pyyaml,
   requests,
-  pythonAtLeast,
+  pythonOlder,
   importlib-resources,
 }:
 
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     pyyaml
     requests
   ]
-  ++ lib.optionals (!pythonAtLeast "3.9") [ importlib-resources ];
+  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
 
   SKHEP_DATA = 1; # install the actual root files
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 216fb80f6308..fe4c152fbc0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16781,9 +16781,7 @@ self: super: with self; {
 
   solidpython2 = callPackage ../development/python-modules/solidpython2 { };
 
-  solo-python = disabledIf (!pythonAtLeast "3.6") (
-    callPackage ../development/python-modules/solo-python { }
-  );
+  solo-python = callPackage ../development/python-modules/solo-python { };
 
   somajo = callPackage ../development/python-modules/somajo { };
 
