From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: add missing test dependency
Date: Sun, 21 Dec 2025 23:26:39 +0000
Message-ID: <473117.patch.8bd72a65ae3c@nixpkgs.nixlore.dev>
In-Reply-To: <473117@nixpkgs.nixlore.dev>
References: <473117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473117/commits/8bd72a65ae3c870fab25406a4fe7aab2d15d6268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 4ae7aecd7d08..27b8bfec9b36 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -26,9 +26,10 @@
   ultralytics-thop,
 
   # tests
-  pytestCheckHook,
+  aiohttp,
   onnx,
   onnxruntime,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -72,9 +73,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ultralytics" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    aiohttp
     onnx
     onnxruntime
+    pytestCheckHook
   ];
 
   enabledTestPaths = [
