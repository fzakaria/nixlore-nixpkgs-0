From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.magika: modernize
Date: Sun, 07 Dec 2025 03:03:05 +0000
Message-ID: <468596.patch.b126cebdf092@nixpkgs.nixlore.dev>
In-Reply-To: <468596@nixpkgs.nixlore.dev>
References: <468596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468596/commits/b126cebdf0925cca888b44f6c0f28c107b46ba66
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/magika/default.nix         | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index 0b048afb80a6..aab40bbe1b87 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -3,31 +3,28 @@
   buildPythonPackage,
   click,
   fetchPypi,
-  magika,
   numpy,
   onnxruntime,
   hatchling,
   python-dotenv,
-  pythonOlder,
   tabulate,
-  testers,
   tqdm,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "magika";
   version = "1.0.1";
   pyproject = true;
-  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-MT+Mv83Jp+VcJChicyMKJzK4mCXlipPeK1dlMTk7g5g=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     numpy
     onnxruntime
@@ -36,16 +33,18 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  pythonImportsCheck = [ "magika" ];
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
 
-  passthru.tests.version = testers.testVersion { package = magika; };
+  pythonImportsCheck = [ "magika" ];
 
-  meta = with lib; {
+  meta = {
     description = "Detect file content types with deep learning";
     homepage = "https://github.com/google/magika";
     changelog = "https://github.com/google/magika/blob/python-v${version}/python/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mihaimaruseac ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mihaimaruseac ];
     mainProgram = "magika-python-client";
   };
 }
