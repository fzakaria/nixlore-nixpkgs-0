From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.dvc-oss: modernize
Date: Sun, 01 Mar 2026 10:05:31 +0000
Message-ID: <495478.patch.faf0deed6a3f@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/faf0deed6a3fd507050ad7b005488279fa3789b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/dvc-oss/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-oss/default.nix b/pkgs/development/python-modules/dvc-oss/default.nix
index 3b631959777b..deff801e6def 100644
--- a/pkgs/development/python-modules/dvc-oss/default.nix
+++ b/pkgs/development/python-modules/dvc-oss/default.nix
@@ -4,23 +4,27 @@
   dvc-objects,
   fetchPypi,
   ossfs,
+  setuptools,
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-oss";
   version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-EEf3NAIvzSuW0ysGv24JIc0KZYEPf8HpsPrCmhR7apo=";
   };
 
   # Prevent circular dependency
   pythonRemoveDeps = [ "dvc" ];
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     dvc-objects
@@ -33,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Alibaba OSS plugin for dvc";
     homepage = "https://pypi.org/project/dvc-oss/";
-    changelog = "https://github.com/iterative/dvc-oss/releases/tag/${version}";
+    changelog = "https://github.com/iterative/dvc-oss/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
