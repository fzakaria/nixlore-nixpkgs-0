From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysma: 0.7.5 -> 1.0.3
Date: Fri, 31 Oct 2025 16:21:04 +0000
Message-ID: <457292.patch.53b58575c95f@nixpkgs.nixlore.dev>
In-Reply-To: <457292@nixpkgs.nixlore.dev>
References: <457292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457292/commits/53b58575c95f46fa3788876bf15eb7de3a5c78c2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kellerza/pysma/compare/0.7.5...v1.0.3

Changelog: https://github.com/kellerza/pysma/blob/v1.0.3/CHANGELOG.md
---
 .../python-modules/pysma/default.nix          | 46 +++++++++++++------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
index 17d120b65e74..45265af0fc3b 100644
--- a/pkgs/development/python-modules/pysma/default.nix
+++ b/pkgs/development/python-modules/pysma/default.nix
@@ -1,40 +1,56 @@
 {
   lib,
   aiohttp,
+  aioresponses,
   attrs,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   jmespath,
-  pythonOlder,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "pysma";
-  version = "0.7.5";
-  format = "setuptools";
+  version = "1.0.3";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-zlCGEcG5tmgEXhSMDLKj0/imT1iHBqlp1O1QhmPrJcA=";
+  src = fetchFromGitHub {
+    owner = "kellerza";
+    repo = "pysma";
+    tag = "v${version}";
+    hash = "sha256-T9QBIuKgbKmMUN2G+sZRW4DtgIk3H9rYMTxLtkXfEBI=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv-build>=0.9,<0.10" uv-build
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
     aiohttp
     attrs
     jmespath
   ];
 
-  # pypi does not contain tests and GitHub archive not available
-  doCheck = false;
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pysma" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/kellerza/pysma/blob/${src.tag}/CHANGELOG.md";
     description = "Python library for interacting with SMA Solar's WebConnect";
     homepage = "https://github.com/kellerza/pysma";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
