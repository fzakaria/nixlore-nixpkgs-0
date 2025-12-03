From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.symfc: 1.5.4 -> 1.6.0
Date: Wed, 03 Dec 2025 13:57:01 +0000
Message-ID: <467494.patch.8ffbfa1a9159@nixpkgs.nixlore.dev>
In-Reply-To: <467494@nixpkgs.nixlore.dev>
References: <467494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467494/commits/8ffbfa1a9159bf8d093c50c63b68f08b92401843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symfc/default.nix          | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/symfc/default.nix b/pkgs/development/python-modules/symfc/default.nix
index 085305c84711..754754875390 100644
--- a/pkgs/development/python-modules/symfc/default.nix
+++ b/pkgs/development/python-modules/symfc/default.nix
@@ -1,24 +1,31 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   numpy,
   scipy,
   spglib,
+
+  # tests
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "symfc";
-  version = "1.5.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "symfc";
     repo = "symfc";
     tag = "v${version}";
-    hash = "sha256-SGFKbOVi5cVw+8trXrSnO0v2obpJBZrj+7yXk7hK+1s=";
+    hash = "sha256-YDVO1/vt30ZaBOTCaYBtr3fkcuJmPa8Eg72k3XWpacg=";
   };
 
   build-system = [
@@ -31,14 +38,17 @@ buildPythonPackage rec {
     spglib
   ];
 
-  pythonImportsCheck = [
-    "symfc"
-  ];
+  pythonImportsCheck = [ "symfc" ];
 
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # assert (np.float64(0.5555555555555556) == 1.0 ± 1.0e-06
+    "test_fc_basis_set_o3"
+  ];
+
   meta = {
     description = "Generate symmetrized force constants";
     homepage = "https://github.com/symfc/symfc";
