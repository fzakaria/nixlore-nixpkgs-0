From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois.postula@fslabs.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nominal: configure dependency version relaxation
Date: Wed, 21 Jan 2026 15:38:30 +0000
Message-ID: <482317.patch.697824346f18@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/697824346f184e5cfacd9900a08ec891e4208be7
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nominal/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
index 3e63e0d525a4..d8faf3acf0e4 100644
--- a/pkgs/development/python-modules/nominal/default.nix
+++ b/pkgs/development/python-modules/nominal/default.nix
@@ -17,6 +17,7 @@
   ffmpeg-python,
   pytest-cov-stub,
   pytestCheckHook,
+  pythonRelaxDepsHook,
   cachetools,
   openpyxl,
   polars,
@@ -64,6 +65,14 @@ buildPythonPackage rec {
     # tdms = [ nptdms ]; nptdms is not in nixpkgs
   };
 
+  pythonRemoveDeps = [
+    "types-cachetools" # typing stubs, not needed at runtime
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   nativeCheckInputs = [
     nominal-api-protos
     pytest-cov-stub
@@ -75,6 +84,11 @@ buildPythonPackage rec {
     "nominal.core"
   ];
 
+  pythonRelaxDeps = [
+    "nominal-api"
+    "urllib3"
+  ];
+
   disabledTestPaths = [
     "tests/cli/test_auth.py::test_good_request"
   ];
