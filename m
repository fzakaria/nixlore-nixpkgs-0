From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.dvc-render: modernize
Date: Sun, 01 Mar 2026 10:05:34 +0000
Message-ID: <495478.patch.586135643b67@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/586135643b678c1f328dfe7387d0c7eb0a3e9df5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc-render/default.nix     | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-render/default.nix b/pkgs/development/python-modules/dvc-render/default.nix
index 213d3903d5d5..ef572d0909e3 100644
--- a/pkgs/development/python-modules/dvc-render/default.nix
+++ b/pkgs/development/python-modules/dvc-render/default.nix
@@ -10,10 +10,11 @@
   pytestCheckHook,
   pytest-mock,
   pytest-test-utils,
+  setuptools,
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-render";
   version = "1.0.2";
   pyproject = true;
@@ -21,13 +22,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvc-render";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-V4QVZu4PSOW9poT6YUWbgTjJpIJ8YUtGDAE4Ijgm5Ac=";
   };
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  optional-dependencies = {
+  passthru.optional-dependencies = {
     table = [
       flatten-dict
       tabulate
@@ -44,8 +48,8 @@ buildPythonPackage rec {
     pytest-mock
     pytest-test-utils
   ]
-  ++ optional-dependencies.table
-  ++ optional-dependencies.markdown;
+  ++ finalAttrs.passthru.optional-dependencies.table
+  ++ finalAttrs.passthru.optional-dependencies.markdown;
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_vega.py" ];
 
@@ -54,8 +58,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for rendering DVC plots";
     homepage = "https://github.com/iterative/dvc-render";
-    changelog = "https://github.com/iterative/dvc-render/releases/tag/${version}";
+    changelog = "https://github.com/iterative/dvc-render/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
