From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] jsonmodels: fix hash, switch to hatchling build backend
Date: Sat, 04 Jul 2026 13:21:18 +0000
Message-ID: <538373.patch.0becbdaab086@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/0becbdaab086cb0a979348106c14a588034601bb
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specified fetchPypi hash was stale. The package's actual
pyproject.toml build-system is hatchling, not setuptools, which failed
with "Backend 'hatchling.build' is not available". Also skip
tests/test_project.py, dev/release tooling that imports the unpackaged
invoke task runner, not a test of the library itself.
---
 pkgs/development/python-modules/jsonmodels/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonmodels/default.nix b/pkgs/development/python-modules/jsonmodels/default.nix
index 25d36ec5a479..fe9a43316eac 100644
--- a/pkgs/development/python-modules/jsonmodels/default.nix
+++ b/pkgs/development/python-modules/jsonmodels/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
+  hatchling,
   python-dateutil,
   pytestCheckHook,
 }:
@@ -14,15 +14,19 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-C6QWm1wCAPVQUolM+g/Nr5L7MqY+eL7pSHnu88lHVa0=";
+    hash = "sha256-nDeuWPBBclK3Q+4fqF/JN9lpbhZSCCT2siHxn2Lwj5w=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ python-dateutil ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # test_project.py is dev/release tooling (imports `invoke`, an
+  # unpackaged task runner), not a test of the library itself.
+  disabledTestPaths = [ "tests/test_project.py" ];
+
   pythonImportsCheck = [ "jsonmodels" ];
 
   meta = {
