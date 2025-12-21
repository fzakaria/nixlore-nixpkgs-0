From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.array-api-compat: 1.12 -> 1.13
Date: Sun, 21 Dec 2025 10:06:15 +0000
Message-ID: <472927.patch.6b23f6dd9ef6@nixpkgs.nixlore.dev>
In-Reply-To: <472927@nixpkgs.nixlore.dev>
References: <472927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472927/commits/6b23f6dd9ef6a2780d730b14c4c1757c4f50a38c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/data-apis/array-api-compat/compare/1.12...1.13

Changelog: https://github.com/data-apis/array-api-compat/releases/tag/1.13
---
 .../array-api-compat/default.nix              | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
index 778fb21a861a..da6af0b98537 100644
--- a/pkgs/development/python-modules/array-api-compat/default.nix
+++ b/pkgs/development/python-modules/array-api-compat/default.nix
@@ -1,32 +1,37 @@
 {
   lib,
+  config,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
   setuptools,
   setuptools-scm,
-  numpy,
-  jaxlib,
-  jax,
-  torch,
+
+  # tests
+  array-api-strict,
   dask,
+  jax,
+  jaxlib,
+  numpy,
+  pytestCheckHook,
   sparse,
-  array-api-strict,
-  config,
-  cudaSupport ? config.cudaSupport,
+  torch,
   cupy,
+
+  cudaSupport ? config.cudaSupport,
 }:
 
 buildPythonPackage rec {
   pname = "array-api-compat";
-  version = "1.12";
+  version = "1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "data-apis";
     repo = "array-api-compat";
     tag = version;
-    hash = "sha256-Hb0bFjVMl4CBI3gN3abTO2QUPAOvUaFE0GdPjdops5E=";
+    hash = "sha256-4ZoYtqkY/xPRyBP1xeMR80zMfwiaKtXX/3XzqiweCtc=";
   };
 
   build-system = [
@@ -35,14 +40,14 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    numpy
-    jaxlib
-    jax
-    torch
+    array-api-strict
     dask
+    jax
+    jaxlib
+    numpy
+    pytestCheckHook
     sparse
-    array-api-strict
+    torch
   ]
   ++ lib.optionals cudaSupport [ cupy ];
 
