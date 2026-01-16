From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.dask: 2025.12.0 -> 2026.1.2
Date: Fri, 16 Jan 2026 14:04:05 +0000
Message-ID: <480703.patch.2f1f60ed9305@nixpkgs.nixlore.dev>
In-Reply-To: <480703@nixpkgs.nixlore.dev>
References: <480703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480703/commits/2f1f60ed93056d8cdf6226e72968d73870485542
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/2025.12.0...2026.1.2

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 .../python-modules/dask/default.nix           | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index cb7ae00121df..0fc701ab53fb 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonAtLeast,
+  util-linux,
 
   # build-system
   setuptools,
@@ -29,6 +31,7 @@
 
   # tests
   hypothesis,
+  psutil,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
@@ -39,22 +42,23 @@
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dask";
-  version = "2025.12.0";
+  version = "2026.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask";
-    tag = version;
-    hash = "sha256-oGBOt2ULLn0Kx1rOVNWaC3l1ECotMC2yNeCHya9Tx+s=";
+    tag = finalAttrs.version;
+    hash = "sha256-cyeAU5r8uYb7aAII9HztKY+3On44/nOC9eU9stYYWzE=";
   };
 
-  # https://github.com/dask/dask/issues/12043
-  postPatch = lib.optionalString (pythonAtLeast "3.14") ''
-    substituteInPlace dask/dataframe/dask_expr/tests/_util.py \
-      --replace-fail "except AttributeError:" "except (AttributeError, pickle.PicklingError):"
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace dask/tests/test_system.py \
+      --replace-fail \
+        '"taskset",' \
+        '"${lib.getExe' util-linux "taskset"}",'
   '';
 
   build-system = [
@@ -97,6 +101,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     hypothesis
+    psutil
     pyarrow
     pytest-asyncio
     pytest-cov-stub
@@ -107,8 +112,8 @@ buildPythonPackage rec {
     pytestCheckHook
     versionCheckHook
   ]
-  ++ optional-dependencies.array
-  ++ optional-dependencies.dataframe;
+  ++ finalAttrs.passthru.optional-dependencies.array
+  ++ finalAttrs.passthru.optional-dependencies.dataframe;
 
   pytestFlags = [
     # Rerun failed tests up to three times
@@ -149,4 +154,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
