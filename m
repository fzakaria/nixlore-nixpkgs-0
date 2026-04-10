From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pydevccu: 0.1.21 -> 0.2.3
Date: Fri, 10 Apr 2026 15:40:59 +0000
Message-ID: <508652.patch.8d28e4bd08d1@nixpkgs.nixlore.dev>
In-Reply-To: <508652@nixpkgs.nixlore.dev>
References: <508652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508652/commits/8d28e4bd08d19378d709adf4e10aaa9300a40957
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/pydevccu/compare/0.1.21...0.2.3

Changelog: https://github.com/SukramJ/pydevccu/releases/tag/0.2.3
---
 .../python-modules/pydevccu/default.nix       | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pydevccu/default.nix b/pkgs/development/python-modules/pydevccu/default.nix
index 5d3c56fabcc3..e1f597b27955 100644
--- a/pkgs/development/python-modules/pydevccu/default.nix
+++ b/pkgs/development/python-modules/pydevccu/default.nix
@@ -1,15 +1,18 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   orjson,
+  pytest-asyncio,
+  pytestCheckHook,
   pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pydevccu";
-  version = "0.1.21";
+  version = "0.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -18,22 +21,21 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "pydevccu";
     tag = finalAttrs.version;
-    hash = "sha256-RroFOnGOU7JDpe2mv44jKhyduT4jg8ySYtdhhPrSfvw=";
+    hash = "sha256-dOk0Sb7RR21Mzke+wkhEca8HMVt7pcU5eXs/hzojFBQ=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==75.6.0" setuptools
-  '';
-
-  pythonRelaxDeps = [ "orjson" ];
-
   build-system = [ setuptools ];
 
-  dependencies = [ orjson ];
+  dependencies = [ aiohttp ];
+
+  optional-dependencies = {
+    fast = [ orjson ];
+  };
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pydevccu" ];
 
