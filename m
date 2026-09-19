From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flax: fix evaluation on python>=3.14
Date: Sat, 19 Sep 2026 14:49:23 +0000
Message-ID: <564951.patch.4003935d39f4@nixpkgs.nixlore.dev>
In-Reply-To: <564951@nixpkgs.nixlore.dev>
References: <564951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564951/commits/4003935d39f4a96d85e96f822fadc307f4128f8f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index c23bb35dbe40..76001649da4f 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -87,13 +87,15 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     cloudpickle
-    keras
     einops
     pytestCheckHook
     pytest-xdist
     sphinx
-    tensorflow
     torch
+  ]
+  ++ lib.optionals tensorflow.meta.available [
+    keras
+    tensorflow
   ];
 
   disabledTestPaths = [
@@ -107,6 +109,10 @@ buildPythonPackage (finalAttrs: {
     # `tensorflow_datasets`, `vocabulary`) so the benefits of trying to run them
     # would be limited anyway.
     "examples/*"
+  ]
+  ++ lib.optionals (!tensorflow.meta.available) [
+    "tests/io_test.py"
+    "tests/tensorboard_test.py"
   ];
 
   disabledTests = [
