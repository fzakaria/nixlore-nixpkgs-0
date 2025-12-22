From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.fastai: modernize
Date: Mon, 22 Dec 2025 08:11:51 +0000
Message-ID: <473213.patch.9b55f932fd39@nixpkgs.nixlore.dev>
In-Reply-To: <473213@nixpkgs.nixlore.dev>
References: <473213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473213/commits/9b55f932fd3968fe5d5167eff11017634815a335
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastai/default.nix         | 33 ++++++++++++-------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index 95098b61e44f..354dcae41036 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -1,34 +1,44 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fastprogress,
+  cloudpickle,
   fastcore,
   fastdownload,
-  torchvision,
+  fastprogress,
+  fasttransform,
+  fetchPypi,
   matplotlib,
+  pandas,
   pillow,
+  plum-dispatch,
+  requests,
   scikit-learn,
   scipy,
+  setuptools,
   spacy,
-  pandas,
-  requests,
+  torchvision,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fastai";
   version = "2.8.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-eZW96Upogr6qws6lD8eX2kywuBmTXsbG7vaQKLwx9y8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "pip" ];
+
+  dependencies = [
+    cloudpickle
     fastprogress
     fastcore
     fastdownload
+    fasttransform
     torchvision
     matplotlib
     pillow
@@ -36,6 +46,7 @@ buildPythonPackage rec {
     scipy
     spacy
     pandas
+    plum-dispatch
     requests
   ];
 
@@ -46,8 +57,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/fastai/fastai";
     description = "Fastai deep learning library";
     mainProgram = "configure_accelerate";
-    changelog = "https://github.com/fastai/fastai/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/fastai/fastai/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rxiao ];
   };
-}
+})
