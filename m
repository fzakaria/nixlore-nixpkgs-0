From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqwikswitch: 0.94 -> 1.0.0
Date: Thu, 23 Oct 2025 11:20:55 +0000
Message-ID: <454856.patch.a41eb5a2b346@nixpkgs.nixlore.dev>
In-Reply-To: <454856@nixpkgs.nixlore.dev>
References: <454856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454856/commits/a41eb5a2b346ba1963b6af9fa6b1e0fe7c125c9b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kellerza/pyqwikswitch/releases/tag/v1.0.0
---
 .../python-modules/pyqwikswitch/default.nix   | 56 +++++++++++--------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwikswitch/default.nix b/pkgs/development/python-modules/pyqwikswitch/default.nix
index f519e7c21275..1ba56163eba6 100644
--- a/pkgs/development/python-modules/pyqwikswitch/default.nix
+++ b/pkgs/development/python-modules/pyqwikswitch/default.nix
@@ -1,47 +1,55 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
-  fetchPypi,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  aiohttp,
   attrs,
-  requests,
-  setuptools,
+
+  # tests
+  aioresponses,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyqwikswitch";
-  version = "0.94";
+  version = "1.0.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IpyWz+3EMr0I+xULBJJhBgdnQHNPJIM1SqKFLpszhQc=";
-  };
+  disabled = pythonOlder "3.12";
 
-  patches = [
-    # https://github.com/kellerza/pyqwikswitch/pull/7
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/kellerza/pyqwikswitch/commit/7b3f2211962b30bb6beea9a4fe17cd04cdf8e27f.patch";
-      hash = "sha256-sdO5jzIgKdneNY5dTngIzUFtyRg7HBGaZA1BBeAJxu4=";
-    })
-  ];
+  src = fetchFromGitHub {
+    owner = "kellerza";
+    repo = "pyqwikswitch";
+    tag = "v${version}";
+    hash = "sha256-QL0PSlYVh/DKmJZq/4a2XDFmpl/AJQlsCvFLZV6W49k=";
+  };
 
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
-  ];
+  pythonImportsCheck = [ "pyqwikswitch" ];
 
-  doCheck = false; # no tests in sdist
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   meta = with lib; {
+    changelog = "https://github.com/kellerza/pyqwikswitch/releases/tag/${src.tag}";
     description = "QwikSwitch USB Modem API binding for Python";
     homepage = "https://github.com/kellerza/pyqwikswitch";
     license = licenses.mit;
