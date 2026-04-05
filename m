From: "Bonus" <root@bonusplay.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qiling: 1.4.6 -> 1.4.7
Date: Sun, 05 Apr 2026 09:29:27 +0000
Message-ID: <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
In-Reply-To: <506904@nixpkgs.nixlore.dev>
References: <506904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506904/commits/a8299ca0ec84b6f457035a0e1176bf00ee5075e5
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

step up as a maintainer and unmark as broken
---
 .../python-modules/qiling/default.nix         | 40 +++++++++++--------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
index f1d09aeb614d..c5c8a493f33d 100644
--- a/pkgs/development/python-modules/qiling/default.nix
+++ b/pkgs/development/python-modules/qiling/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
   buildPythonPackage,
+  unittestCheckHook,
+  poetry-core,
   capstone,
-  fetchPypi,
+  fetchFromGitHub,
   gevent,
   keystone-engine,
   multiprocess,
@@ -15,18 +17,21 @@
   termcolor,
   unicorn,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qiling";
-  version = "1.4.6";
-  format = "setuptools";
+  version = "1.4.7";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-l3WQBlJic4lXCe5Z1FmoxaqOblE7uAaW2gG/nTn84Kc=";
+  src = fetchFromGitHub {
+    owner = "qilingframework";
+    repo = "qiling";
+    tag = finalAttrs.version;
+    hash = "sha256-B3p3Ve/mZvKZLbVlEjItS+O4tSYwJV7wSsj0gV/CZq8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     capstone
     gevent
     keystone-engine
@@ -41,18 +46,21 @@ buildPythonPackage rec {
     unicorn
   ];
 
-  # Tests are broken (attempt to import a file that tells you not to import it,
-  # amongst other things)
-  doCheck = false;
+  pythonRelaxDeps = [
+    "capstone"
+    "unicorn"
+  ];
 
   pythonImportsCheck = [ "qiling" ];
+  # to be enabled in the future, when we figure out how to exclude tests from unittestCheckHook
+  # nativeCheckInputs = [ unittestCheckHook ];
+  # doCheck = false;
 
   meta = {
     description = "Qiling Advanced Binary Emulation Framework";
     homepage = "https://qiling.io/";
-    changelog = "https://github.com/qilingframework/qiling/releases/tag/${version}";
+    changelog = "https://github.com/qilingframework/qiling/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
-    broken = true;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ BonusPlay ];
   };
-}
+})
