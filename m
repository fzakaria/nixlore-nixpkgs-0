From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.plux: 1.13.0 -> 1.16.0
Date: Tue, 03 Nov 2026 16:28:22 +0000
Message-ID: <582741.patch.62e1b6c1b75e@nixpkgs.nixlore.dev>
In-Reply-To: <582741@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741/commits/62e1b6c1b75ea5b85b329cd40424f9ab7737ff99
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plux/default.nix           | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/plux/default.nix b/pkgs/development/python-modules/plux/default.nix
index 329e81f4d2bb..c11a55c2cce7 100644
--- a/pkgs/development/python-modules/plux/default.nix
+++ b/pkgs/development/python-modules/plux/default.nix
@@ -1,7 +1,10 @@
 {
   lib,
+  build,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
   pytestCheckHook,
   setuptools,
   stevedore,
@@ -10,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "plux";
-  version = "1.13.0";
+  version = "1.16.0";
   pyproject = true;
 
   # Tests are not available from PyPi
@@ -18,15 +21,17 @@ buildPythonPackage rec {
     owner = "localstack";
     repo = "plux";
     tag = "v${version}";
-    hash = "sha256-daAFv5tIekWDq0iI/yolmuak0MMXXVCfAcbHcYY7Qd4=";
+    hash = "sha256-+UszKVgXqfp5IpjpwBvbscD2W9MqER4LTNinSCZ/Q3w=";
   };
 
   build-system = [
-    setuptools
-    wheel
+    hatchling
+    hatch-vcs
   ];
 
-  dependencies = [ stevedore ];
+  dependencies = [
+    build
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -41,12 +46,12 @@ buildPythonPackage rec {
     "test_resolve_distribution_information"
   ];
 
-  pythonImportsCheck = [ "plugin.core" ];
+  pythonImportsCheck = [ "plux.core" ];
 
   meta = {
     description = "Dynamic code loading framework for building pluggable Python distributions";
     homepage = "https://github.com/localstack/plux";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.purcell ];
   };
 }
