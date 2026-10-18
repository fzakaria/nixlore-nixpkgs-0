From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydelijn: 1.1.0 -> 2.0.1
Date: Sun, 18 Oct 2026 23:03:38 +0000
Message-ID: <575778.patch.83a7d80673c0@nixpkgs.nixlore.dev>
In-Reply-To: <575778@nixpkgs.nixlore.dev>
References: <575778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575778/commits/83a7d80673c07a3e447b97f32b5e3e8efbe5bfbd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bollewolle/pydelijn/releases/tag/v2.0.0
           https://github.com/bollewolle/pydelijn/releases/tag/v2.0.1
---
 .../python-modules/pydelijn/default.nix       | 47 +++++++++----------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pydelijn/default.nix b/pkgs/development/python-modules/pydelijn/default.nix
index 58be7d820755..7fc0815952d1 100644
--- a/pkgs/development/python-modules/pydelijn/default.nix
+++ b/pkgs/development/python-modules/pydelijn/default.nix
@@ -1,46 +1,45 @@
 {
   lib,
   aiohttp,
-  async-timeout,
+  aioresponses,
   buildPythonPackage,
-  fetchPypi,
-  pytz,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydelijn";
-  version = "1.1.0";
-  format = "setuptools";
+  version = "2.0.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xyBq2h3ipUarkjCXq9GIbY7bhsf9729aQwHde3o5K6g=";
+  src = fetchFromGitHub {
+    owner = "bollewolle";
+    repo = "pydelijn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-13BMHMdjnTrGGdVrrKT3zlDgiC1V7qXiD2XCX4PT+WY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
-    async-timeout
-    pytz
   ];
 
-  postPatch = ''
-    # Remove with next release
-    substituteInPlace setup.py \
-      --replace "async_timeout>=3.0.1,<4.0" "async_timeout>=3.0.1"
-    # https://github.com/bollewolle/pydelijn/pull/11
-    substituteInPlace pydelijn/common.py \
-      --replace ", loop=self.loop" ""
-  '';
-
-  # Project has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pydelijn" ];
 
   meta = {
+    changelog = "https://github.com/bollewolle/pydelijn/releases/tag/${finalAttrs.src.tag}";
     description = "Python package to retrieve realtime data of passages at stops of De Lijn";
     homepage = "https://github.com/bollewolle/pydelijn";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
