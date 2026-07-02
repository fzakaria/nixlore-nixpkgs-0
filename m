From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.facenet-pytorch: cleanup, fix
Date: Thu, 02 Jul 2026 08:11:48 +0000
Message-ID: <537718.patch.7fa6d08468c1@nixpkgs.nixlore.dev>
In-Reply-To: <537718@nixpkgs.nixlore.dev>
References: <537718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537718/commits/7fa6d08468c113bf436ca93454e625d2365e1b4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../facenet-pytorch/default.nix               | 40 +++++++++++++------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/facenet-pytorch/default.nix b/pkgs/development/python-modules/facenet-pytorch/default.nix
index 9e8a0b21df1e..893d5bf43f68 100644
--- a/pkgs/development/python-modules/facenet-pytorch/default.nix
+++ b/pkgs/development/python-modules/facenet-pytorch/default.nix
@@ -1,34 +1,50 @@
 {
+  lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   pillow,
+  requests,
   torchvision,
-  lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "facenet-pytorch";
   version = "2.5.3";
-  format = "setuptools";
+  pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-mMxbQqSPg3wCPrkvKlcc1KxqRmh8XnG56ZtJEIcnPis=";
+  src = fetchFromGitHub {
+    owner = "timesler";
+    repo = "facenet-pytorch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3YVyqKgVLD5aePwyVQA8kOiqx32kqg9lxU2uwPWGkCU=";
   };
 
-  doCheck = false; # pypi version doesn't ship with tests
-
-  pythonImportsCheck = [ "facenet_pytorch" ];
+  build-system = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pillow
+    requests
     torchvision
   ];
 
+  pythonImportsCheck = [ "facenet_pytorch" ];
+
+  # The only tests require internet access
+  doCheck = false;
+
   meta = {
     description = "Pretrained Pytorch face detection (MTCNN) and facial recognition (InceptionResnet) models";
     homepage = "https://github.com/timesler/facenet-pytorch";
+    changelog = "https://github.com/timesler/facenet-pytorch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
