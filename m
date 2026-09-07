From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314Packages.wsme: 0.12.1 -> 0.13.0
Date: Mon, 07 Sep 2026 23:30:26 +0000
Message-ID: <561084.patch.6cd0b76996ff@nixpkgs.nixlore.dev>
In-Reply-To: <561084@nixpkgs.nixlore.dev>
References: <561084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561084/commits/6cd0b76996ff3e4dc3e9588d4f48b215fb6dba8d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pythonhosted.org/WSME/changes.html
---
 .../python-modules/wsme/default.nix           | 38 ++++++++-----------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/wsme/default.nix b/pkgs/development/python-modules/wsme/default.nix
index 160779366f00..12782f8b3a28 100644
--- a/pkgs/development/python-modules/wsme/default.nix
+++ b/pkgs/development/python-modules/wsme/default.nix
@@ -3,56 +3,48 @@
   buildPythonPackage,
   fetchPypi,
   pbr,
-  setuptools,
-  importlib-metadata,
+  webob,
   simplegeneric,
   netaddr,
+  importlib-metadata,
   # Test inputs
-  flask,
-  flask-restful,
+  transaction,
   pecan,
   sphinx,
-  transaction,
+  flask,
+  flask-restful,
   webtest,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "wsme";
-  version = "0.12.1";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "WSME";
+    pname = "wsme";
     inherit (finalAttrs) version;
-    hash = "sha256-m36yJErzxwSskUte0iGVS7aK3QqLKy84okSwZ7M3mS0=";
+    hash = "sha256-W/MgEO2UPs+z8IeVpGAuJoPfXV6ozHHq8evj9EnzmDM=";
   };
 
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [ pbr ];
+  build-system = [ pbr ];
 
   dependencies = [
-    importlib-metadata
+    webob
     simplegeneric
     netaddr
+    importlib-metadata
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    flask
-    flask-restful
+    transaction
     pecan
     sphinx
-    transaction
+    flask
+    flask-restful
     webtest
-  ];
-
-  enabledTestPaths = [
-    "wsme/tests"
-    "tests/pecantest"
-    "tests/test_sphinxext.py"
-    "tests/test_flask.py"
+    pytestCheckHook
   ];
 
   meta = {
