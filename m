From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.textdistance: enable tests
Date: Fri, 24 Jul 2026 09:18:39 +0000
Message-ID: <545169.patch.1d23401a4c3b@nixpkgs.nixlore.dev>
In-Reply-To: <545169@nixpkgs.nixlore.dev>
References: <545169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545169/commits/1d23401a4c3b50b60e09e17b883a279923bd9618
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textdistance/default.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textdistance/default.nix b/pkgs/development/python-modules/textdistance/default.nix
index 7a7ece1d97fe..7c01f93ae7ed 100644
--- a/pkgs/development/python-modules/textdistance/default.nix
+++ b/pkgs/development/python-modules/textdistance/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
+  hypothesis,
+  numpy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -20,8 +23,13 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  # There aren't tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+    numpy
+  ];
+
+  disabledTestPaths = [ "tests/test_external.py" ];
 
   pythonImportsCheck = [ "textdistance" ];
 
