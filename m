From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pkg-resources-backport: reduce test dependencies
Date: Wed, 25 Nov 2026 02:56:23 +0000
Message-ID: <592798.patch.088aab7f886d@nixpkgs.nixlore.dev>
In-Reply-To: <592798@nixpkgs.nixlore.dev>
References: <592798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592798/commits/088aab7f886dc80d5089c4305ab179297a8d26a5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pkg-resources-backport/default.nix        | 36 +++----------------
 1 file changed, 4 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/pkg-resources-backport/default.nix b/pkgs/development/python-modules/pkg-resources-backport/default.nix
index 3ecf2311db6d..c187f679579d 100644
--- a/pkgs/development/python-modules/pkg-resources-backport/default.nix
+++ b/pkgs/development/python-modules/pkg-resources-backport/default.nix
@@ -1,25 +1,12 @@
 {
   lib,
-  build,
   buildPythonPackage,
+  distutils,
   fetchPypi,
-  filelock,
-  ini2toml,
-  jaraco-envs,
   jaraco-path,
-  jaraco-test,
-  nix-update-script,
-  packaging,
-  pip,
-  pyproject-hooks,
-  pytest-subprocess,
-  pytest-timeout,
-  pytest-xdist,
   pytestCheckHook,
   setuptools,
-  tomli-w,
-  virtualenv,
-  wheel,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -38,34 +25,19 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ setuptools ];
 
   nativeCheckInputs = [
-    build
-    filelock
-    ini2toml
-    jaraco-envs
+    distutils
     jaraco-path
-    jaraco-test
-    packaging
-    pip
-    pyproject-hooks
     pytestCheckHook
-    pytest-subprocess
-    pytest-timeout
-    pytest-xdist
-    tomli-w
-    virtualenv
-    wheel
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "pkg_resources" ];
 
   disabledTests = [
     "test_get_cache_path"
-    "test_resource_filename_rewrites_on_change"
     "test_interop_pkg_resources_iter_entry_points"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Snapshot of last pkg_resources module from setuptools";
     homepage = "https://pypi.org/project/pkg-resources-backport";
