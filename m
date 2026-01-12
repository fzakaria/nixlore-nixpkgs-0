From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-hosting-container-standards: 0.1.12 -> 0.1.13
Date: Mon, 12 Jan 2026 01:41:07 +0000
Message-ID: <479207.patch.d017687ac33d@nixpkgs.nixlore.dev>
In-Reply-To: <479207@nixpkgs.nixlore.dev>
References: <479207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479207/commits/d017687ac33db89a06714c8c2b5d270c2b608f94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                 | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/model-hosting-container-standards/default.nix b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
index 05469b5fa551..ebedd4213879 100644
--- a/pkgs/development/python-modules/model-hosting-container-standards/default.nix
+++ b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
@@ -20,27 +20,24 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "model-hosting-container-standards";
-  version = "0.1.12";
+  version = "0.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "model-hosting-container-standards";
-    tag = "v${version}";
-    hash = "sha256-r1HdBe/JaOZVeLCOip5wsoifJRvkJpKPVWHrKPBSY1Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t7+yZ4jKsU9tlcr22jiqL3fVI0z704xHCQbSDsbWMfk=";
   };
 
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   build-system = [
     poetry-core
   ];
 
-  pythonRelaxDeps = [
-    "starlette"
-  ];
   pythonRemoveDeps = [
     # Declared as a runtime dependency, but not used in practice
     "setuptools"
@@ -71,8 +68,8 @@ buildPythonPackage rec {
   meta = {
     description = "Standardized Python framework for seamless integration between ML frameworks (TensorRT-LLM, vLLM) and Amazon SageMaker hosting";
     homepage = "https://github.com/aws/model-hosting-container-standards/tree/main/python";
-    changelog = "https://github.com/aws/model-hosting-container-standards/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/aws/model-hosting-container-standards/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
