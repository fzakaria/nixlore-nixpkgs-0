From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dbf: use pytestCheckHook
Date: Wed, 15 Jul 2026 05:04:31 +0000
Message-ID: <542077.patch.958b882e67d0@nixpkgs.nixlore.dev>
In-Reply-To: <542077@nixpkgs.nixlore.dev>
References: <542077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542077/commits/958b882e67d03511a08d7defc8851a9cbcfe299e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbf/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
index 3eef542370a1..f1af77599783 100644
--- a/pkgs/development/python-modules/dbf/default.nix
+++ b/pkgs/development/python-modules/dbf/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   setuptools,
   aenum,
+  pytestCheckHook,
   python,
 }:
 
@@ -27,12 +28,14 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ aenum ];
 
-  checkPhase = ''
-    runHook preCheck
-    ${python.interpreter} -m dbf.test
-    runHook postCheck
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    sed -i '/^import tempfile$/a tempdir = tempfile.mkdtemp()' dbf/test.py
   '';
 
+  enabledTestPaths = [ "dbf/test.py" ];
+
   pythonImportsCheck = [ "dbf" ];
 
   meta = {
