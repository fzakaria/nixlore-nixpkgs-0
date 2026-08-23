From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.tqdm: 4.68.4 -> 4.70.0
Date: Sun, 23 Aug 2026 23:51:15 +0000
Message-ID: <555900.patch.4808572dcf38@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/4808572dcf387b9f8544f02357bbd614577bbfdf
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tqdm/tqdm/compare/v4.68.4...v4.70.0

Changelog: https://tqdm.github.io/releases/
---
 .../python-modules/tqdm/default.nix           | 29 ++++++++-----------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 95438249b2b6..1c03619fc4e3 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -1,33 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   setuptools-scm,
-  wheel,
   pytestCheckHook,
   pytest-asyncio,
   pytest-timeout,
+  dask,
   numpy,
   pandas,
   rich,
   tkinter,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tqdm";
-  version = "4.68.4";
+  version = "4.70.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-GYKclnNjjyoLhhfaTNy5J+gxzYi8/LbnjUKk0a8TFSA=";
+  src = fetchFromGitHub {
+    owner = "tqdm";
+    repo = "tqdm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2p4FcTmc+CfUNRm8Ox53dTHbKelmOCfut4XKCtze+Bo=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   nativeCheckInputs = [
@@ -35,23 +36,17 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-timeout
     # tests of optional features
+    dask
     numpy
     rich
     tkinter
     pandas
   ];
 
-  pytestFlags = [
-    "-Wignore::FutureWarning"
-    "-Wignore::DeprecationWarning"
-  ];
-
   # Remove performance testing.
   # Too sensitive for on Hydra.
   disabledTests = [ "perf" ];
 
-  env.LC_ALL = "en_US.UTF-8";
-
   pythonImportsCheck = [ "tqdm" ];
 
   meta = {
@@ -62,4 +57,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ miniharinn ];
   };
-}
+})
