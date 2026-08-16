From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Sun, 16 Aug 2026 21:18:58 +0000
Message-ID: <553444.patch.29df4769793e@nixpkgs.nixlore.dev>
In-Reply-To: <553444@nixpkgs.nixlore.dev>
References: <553444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553444/commits/29df4769793e6eab2d8a8c4e3321936656e5f5f0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bqplot/bqplot/compare/0.12.46...0.13.1

Changelog: https://github.com/bqplot/bqplot/releases/tag/0.13.1
---
 .../python-modules/bqplot/default.nix         | 66 ++++++++++++++-----
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index 11d8d7a832a2..590614e4d586 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -1,38 +1,68 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  nodejs,
+  yarn-berry_3,
+
+  # build-system
   jupyter-packaging,
   jupyterlab,
+  setuptools,
+
+  # dependencies
   bqscales,
   ipywidgets,
   numpy,
   pandas,
   traitlets,
   traittypes,
+
+  # tests
+  nbval,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bqplot";
-  version = "0.12.46";
+  version = "0.13.1";
   pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bqplot";
+    repo = "bqplot";
+    tag = finalAttrs.version;
+    hash = "sha256-mYeQzmUa7WFDL8o6xsRD2bZ+3E9y4K/KyGE0zr0V4BA=";
+  };
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-lBdL4+skHJ+h1pelQxMomgvT/ogK3ZbGZA0xY73T0io=";
+  yarnOfflineCache = yarn-berry_3.fetchYarnBerryDeps {
+    src = "${finalAttrs.src}/js";
+    hash = "sha256-/QSZoanK92pV8g3n92g2pK17XjNgyerSe4UCV1/stXY=";
   };
 
-  # upstream seems in flux for 0.13 release. they seem to want to migrate from
-  # jupyter_packaging to hatch, so let's patch instead of fixing upstream
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "jupyter_packaging~=" "jupyter_packaging>=" \
-      --replace "jupyterlab~=" "jupyterlab>="
+  nativeBuildInputs = [
+    nodejs
+    yarn-berry_3
+    yarn-berry_3.yarnBerryConfigHook
+  ];
+
+  # The yarn workspace lives in `js/`, so the offline install has to run from there.
+  dontYarnBerryInstallDeps = true;
+
+  preBuild = ''
+    pushd js
+    yarnBerryConfigHook
+    npm run build
+    popd
   '';
 
   build-system = [
     jupyter-packaging
     jupyterlab
+    setuptools
   ];
 
   dependencies = [
@@ -44,8 +74,12 @@ buildPythonPackage rec {
     traittypes
   ];
 
-  # no tests in PyPI dist, and not obvious to me how to build the js files from GitHub
-  doCheck = false;
+  nativeCheckInputs = [
+    nbval
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "tests/" ];
 
   pythonImportsCheck = [
     "bqplot"
@@ -55,7 +89,9 @@ buildPythonPackage rec {
   meta = {
     description = "2D plotting library for Jupyter based on Grammar of Graphics";
     homepage = "https://bqplot.github.io/bqplot";
+    downloadPage = "https://github.com/bqplot/bqplot";
+    changelog = "https://github.com/bqplot/bqplot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
