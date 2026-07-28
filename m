From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bqplot: cleanup; build frontend from source
Date: Tue, 28 Jul 2026 20:15:59 +0000
Message-ID: <546811.patch.7804f89a4585@nixpkgs.nixlore.dev>
In-Reply-To: <546811@nixpkgs.nixlore.dev>
References: <546811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546811/commits/7804f89a45852675a9c7007bfffaa32ff2dc6c94
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bqplot/default.nix         | 96 +++++++++++++++----
 1 file changed, 80 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index 76760f6771b2..3732fe13b476 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -1,33 +1,89 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  fetchPypi,
-  jupyter-packaging,
+  fetchFromGitHub,
+  writeText,
+  nodejs,
+  yarn-berry_3,
   jupyterlab,
+  jupyter-packaging,
   bqscales,
   ipywidgets,
   numpy,
   pandas,
   traitlets,
   traittypes,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
-  pname = "bqplot";
+let
   version = "0.13.1";
-  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3R9Vyb+XGxw+31caI+3s1weqtacsP12sPLmO4jP8YhY=";
+  src = fetchFromGitHub {
+    owner = "bqplot";
+    repo = "bqplot";
+    tag = version;
+    hash = "sha256-mYeQzmUa7WFDL8o6xsRD2bZ+3E9y4K/KyGE0zr0V4BA=";
   };
 
-  # upstream seems in flux for 0.13 release. they seem to want to migrate from
-  # jupyter_packaging to hatch, so let's patch instead of fixing upstream
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "jupyter_packaging~=" "jupyter_packaging>=" \
-      --replace "jupyterlab~=" "jupyterlab>="
+  frontend = stdenv.mkDerivation {
+    pname = "bqplot-frontend";
+    inherit version src;
+
+    sourceRoot = "${src.name}/js";
+
+    # no hashes are missing
+    missingHashes = writeText "missing-hashes.json" /* json */ ''
+      {}
+    '';
+
+    yarnOfflineCache = yarn-berry_3.fetchYarnBerryDeps {
+      inherit src;
+      yarnLock = "js/yarn.lock";
+      hash = "sha256-g7G+NsVDxWZ9wM0TrJC2ew28rUKQUFL5MMcQVWpe9jo=";
+    };
+
+    postPatch = ''
+      substituteInPlace package.json \
+        --replace-fail "jlpm run" "yarn run"
+
+      substituteInPlace package.json webpack.config.js \
+        --replace-fail "../share/jupyter" "share/jupyter"
+    '';
+
+    nativeBuildInputs = [
+      nodejs
+      yarn-berry_3
+      yarn-berry_3.yarnBerryConfigHook
+      jupyterlab
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      yarn run build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r share $out/share
+
+      runHook postInstall
+    '';
+  };
+in
+buildPythonPackage {
+  inherit version src;
+  pname = "bqplot";
+  pyproject = true;
+
+  preBuild = ''
+    cp -r ${frontend}/share ./share
   '';
 
   build-system = [
@@ -44,8 +100,16 @@ buildPythonPackage rec {
     traittypes
   ];
 
-  # no tests in PyPI dist, and not obvious to me how to build the js files from GitHub
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # clear upstreams `addopts = --nbval --current-env`
+  pytestFlags = [
+    "-o"
+    "addopts="
+  ];
+  enabledTestPaths = [ "tests/" ];
 
   pythonImportsCheck = [
     "bqplot"
