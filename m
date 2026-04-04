From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blackjax: 1.4 -> 1.5
Date: Sat, 04 Apr 2026 09:39:40 +0000
Message-ID: <506551.patch.d2135d991209@nixpkgs.nixlore.dev>
In-Reply-To: <506551@nixpkgs.nixlore.dev>
References: <506551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506551/commits/d2135d99120927fbb20ae63b77709a1c9c6e1f81
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blackjax-devs/blackjax/compare/1.4...1.5

Changelog: https://github.com/blackjax-devs/blackjax/releases/tag/1.5
---
 .../python-modules/blackjax/default.nix       | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index 1e40b9ac7d9e..8b746d71a285 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -8,8 +9,6 @@
   setuptools-scm,
 
   # dependencies
-  fastprogress,
-  ipython,
   jax,
   jaxlib,
   numpy,
@@ -17,22 +16,25 @@
   scipy,
   typing-extensions,
 
+  # optional-dependencies
+  fastprogress,
+
   # checks
   chex,
-  pytestCheckHook,
   pytest-xdist,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "blackjax";
-  version = "1.4";
+  version = "1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blackjax-devs";
     repo = "blackjax";
     tag = finalAttrs.version;
-    hash = "sha256-x/K/M7C+XNhqMdRZdDPpKmGgmnrjGsruDL3lFia2ioQ=";
+    hash = "sha256-tKJfukTqSiW2Xg3/8DakxtxlwGpJ14S/7qUE1OGM97I=";
   };
 
   build-system = [
@@ -41,8 +43,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    fastprogress
-    ipython
     jax
     jaxlib
     numpy
@@ -51,11 +51,18 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  optional-dependencies = {
+    progress = [
+      fastprogress
+    ];
+  };
+
   nativeCheckInputs = [
     chex
     pytestCheckHook
     pytest-xdist
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.progress;
 
   disabledTestPaths = [
     "tests/test_benchmarks.py"
@@ -78,6 +85,10 @@ buildPythonPackage (finalAttrs: {
     "test_nuts__without_device"
     "test_nuts__without_jit"
     "test_smc_waste_free__with_jit"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # AssertionError: Not equal to tolerance rtol=1e-07, atol=1e-05
+    "test_equal_matrices"
   ];
 
   pythonImportsCheck = [ "blackjax" ];
