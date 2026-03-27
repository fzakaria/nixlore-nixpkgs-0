From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.graphql-core: avoid big pytest-benchmark dependency
Date: Fri, 27 Mar 2026 03:11:23 +0000
Message-ID: <503936.patch.b06215bc0a6f@nixpkgs.nixlore.dev>
In-Reply-To: <503936@nixpkgs.nixlore.dev>
References: <503936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503936/commits/b06215bc0a6fb9e8a471e7d97ca9cf83230031e4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graphql-core/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 3e2387efc3da..1009f856611f 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  pytest-benchmark,
   pytest-describe,
   pytest-asyncio,
   pytestCheckHook,
@@ -24,6 +23,10 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail ', "setuptools>=59,<81"' ""
+
+    # avoid big pytest-benchmark dependency
+    substituteInPlace setup.cfg \
+      --replace-fail "addopts = --benchmark-disable" ""
   '';
 
   build-system = [
@@ -32,12 +35,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
-    pytest-benchmark
     pytest-describe
     pytestCheckHook
   ];
 
-  pytestFlags = [ "--benchmark-disable" ];
+  disabledTestPaths = [
+    "tests/benchmarks"
+  ];
 
   pythonImportsCheck = [ "graphql" ];
 
