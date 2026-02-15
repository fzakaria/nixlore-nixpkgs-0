From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyqwikswitch: 0.94 -> 1.0.2
Date: Sun, 15 Feb 2026 12:48:42 +0000
Message-ID: <490655.patch.890fece669c2@nixpkgs.nixlore.dev>
In-Reply-To: <490655@nixpkgs.nixlore.dev>
References: <490655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490655/commits/890fece669c20cd8ce631e7bea3c20f1e732bce3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kellerza/pyqwikswitch/blob/vv1.0.2/CHANGELOG.md
---
 .../python-modules/pyqwikswitch/default.nix   | 50 ++++++++++---------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwikswitch/default.nix b/pkgs/development/python-modules/pyqwikswitch/default.nix
index 0a22ec145f06..da0d1f621d1c 100644
--- a/pkgs/development/python-modules/pyqwikswitch/default.nix
+++ b/pkgs/development/python-modules/pyqwikswitch/default.nix
@@ -1,49 +1,53 @@
 {
   lib,
-  buildPythonPackage,
-  fetchpatch,
-  fetchPypi,
+  aiohttp,
+  aioresponses,
   attrs,
-  requests,
-  setuptools,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "pyqwikswitch";
-  version = "0.94";
+  version = "1.0.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IpyWz+3EMr0I+xULBJJhBgdnQHNPJIM1SqKFLpszhQc=";
+  src = fetchFromGitHub {
+    owner = "kellerza";
+    repo = "pyqwikswitch";
+    tag = "v${version}";
+    hash = "sha256-yx3rCPVuhsemAtFuEhPvFPHOFm2UWrXmWF3d/ZtPGo8=";
   };
 
-  patches = [
-    # https://github.com/kellerza/pyqwikswitch/pull/7
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/kellerza/pyqwikswitch/commit/7b3f2211962b30bb6beea9a4fe17cd04cdf8e27f.patch";
-      hash = "sha256-sdO5jzIgKdneNY5dTngIzUFtyRg7HBGaZA1BBeAJxu4=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv-build>=0.8.20,<0.9" "uv_build"
+  '';
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [
+    aiohttp
     attrs
-    requests
   ];
 
-  pythonImportsCheck = [
-    "pyqwikswitch"
-    "pyqwikswitch.threaded"
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
-  doCheck = false; # no tests in sdist
+  pythonImportsCheck = [ "pyqwikswitch" ];
 
   meta = {
     description = "QwikSwitch USB Modem API binding for Python";
     homepage = "https://github.com/kellerza/pyqwikswitch";
+    changelog = "https://github.com/kellerza/pyqwikswitch/blob/v${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     teams = [ lib.teams.home-assistant ];
   };
