From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python3Packages.pyqwikswitch: 0.94 -> 1.0.2"
Date: Fri, 06 Mar 2026 03:33:34 +0000
Message-ID: <497069.patch.ac188eebf80a@nixpkgs.nixlore.dev>
In-Reply-To: <497069@nixpkgs.nixlore.dev>
References: <497069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497069/commits/ac188eebf80a9e34993ca639444ca4b85a451bec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e0a4952d2c11c31c0472e3d511fc69827ee31c6e because it
broke home-assistant.tests.components.qwikswitch.
---
 .../python-modules/pyqwikswitch/default.nix   | 50 ++++++++-----------
 1 file changed, 22 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwikswitch/default.nix b/pkgs/development/python-modules/pyqwikswitch/default.nix
index 5f7ceb36511c..0a22ec145f06 100644
--- a/pkgs/development/python-modules/pyqwikswitch/default.nix
+++ b/pkgs/development/python-modules/pyqwikswitch/default.nix
@@ -1,56 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchpatch,
+  fetchPypi,
   attrs,
-  aiohttp,
-  uv-build,
-  aioresponses,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
+  requests,
+  setuptools,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage rec {
   pname = "pyqwikswitch";
-  version = "1.0.2";
+  version = "0.94";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "kellerza";
-    repo = "pyqwikswitch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yx3rCPVuhsemAtFuEhPvFPHOFm2UWrXmWF3d/ZtPGo8=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IpyWz+3EMr0I+xULBJJhBgdnQHNPJIM1SqKFLpszhQc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv-build>=0.8.20,<0.9" uv-build
-  '';
+  patches = [
+    # https://github.com/kellerza/pyqwikswitch/pull/7
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/kellerza/pyqwikswitch/commit/7b3f2211962b30bb6beea9a4fe17cd04cdf8e27f.patch";
+      hash = "sha256-sdO5jzIgKdneNY5dTngIzUFtyRg7HBGaZA1BBeAJxu4=";
+    })
+  ];
 
-  build-system = [ uv-build ];
+  build-system = [ setuptools ];
 
   dependencies = [
-    aiohttp
     attrs
+    requests
   ];
 
   pythonImportsCheck = [
     "pyqwikswitch"
+    "pyqwikswitch.threaded"
   ];
 
-  nativeCheckInputs = [
-    aioresponses
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-  ];
+  doCheck = false; # no tests in sdist
 
   meta = {
-    changelog = "https://github.com/kellerza/pyqwikswitch/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "QwikSwitch USB Modem API binding for Python";
     homepage = "https://github.com/kellerza/pyqwikswitch";
     license = lib.licenses.mit;
     teams = [ lib.teams.home-assistant ];
   };
-})
+}
