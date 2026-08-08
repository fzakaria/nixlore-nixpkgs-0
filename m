From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytweening: use unitestCheckHook
Date: Sat, 08 Aug 2026 18:16:55 +0000
Message-ID: <550548.patch.603250fdcd13@nixpkgs.nixlore.dev>
In-Reply-To: <550548@nixpkgs.nixlore.dev>
References: <550548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550548/commits/603250fdcd138807a6daa0a19eac53ec397f88c5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytweening/default.nix           | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytweening/default.nix b/pkgs/development/python-modules/pytweening/default.nix
index cfbc8418367e..1c8591607332 100644
--- a/pkgs/development/python-modules/pytweening/default.nix
+++ b/pkgs/development/python-modules/pytweening/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  unittestCheckHook,
 }:
 buildPythonPackage rec {
   pname = "pytweening";
@@ -17,9 +18,15 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "pytweening" ];
-  checkPhase = ''
-    python -m unittest tests.basicTests
-  '';
+
+  unittestFlags = [
+    "-s"
+    "tests"
+    "-p"
+    "basicTests.py"
+  ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
 
   meta = {
     description = "Set of tweening / easing functions implemented in Python";
