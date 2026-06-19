From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python3Packages.jupyterlab-execute-time: cleanup, fix build
Date: Fri, 19 Jun 2026 02:56:56 +0000
Message-ID: <533165.patch.dcaa00acf049@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/dcaa00acf049953fe46fcbe56ba23783d11fea2b
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tagged v3.3.0 without bumping the version in `pyproject.toml`,
which trips `pythonMetadataCheckPhase`.
---
 .../jupyterlab-execute-time/default.nix       | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
index 208cc7dad923..8cadb7216adf 100644
--- a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
 
   # build-system
-  hatchling,
   hatch-jupyter-builder,
-
-  # build inputs
+  hatchling,
   jupyterlab,
+
+  # nativeBuildInputs
   nodejs,
+  pyprojectVersionPatchHook,
   writableTmpDirAsHomeHook,
   yarn-berry_3,
 
@@ -17,15 +18,16 @@
   jupyter-packaging,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyterlab-execute-time";
   version = "3.3.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deshaw";
     repo = "jupyterlab-execute-time";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1eNv6yTyorg64PXQm68eqp56Ig0eUbhPWluI/s4oijE=";
   };
 
@@ -38,20 +40,24 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    hatchling
     hatch-jupyter-builder
+    hatchling
+    jupyterlab
   ];
 
+  # `pyprojectVersionPatchHook`: upstream forgot to bump the version in
+  # `pyproject.toml` when tagging v3.3.0, so it still declares 3.2.0:
+  # https://github.com/deshaw/jupyterlab-execute-time/blob/v3.3.0/pyproject.toml#L39
   nativeBuildInputs = [
-    jupyterlab
     nodejs
+    pyprojectVersionPatchHook
     writableTmpDirAsHomeHook
     yarn-berry_3
     yarn-berry_3.yarnBerryConfigHook
   ];
 
   offlineCache = yarn-berry_3.fetchYarnBerryDeps {
-    yarnLock = "${src}/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-aCuw+4FqA0JPMr++AgE4WI+KmXda1IosaU2yk/vE7vw=";
   };
 
@@ -62,10 +68,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jupyterlab_execute_time" ];
 
+  # The package ships no Python test suite (it is a JS/TS JupyterLab extension)
+  doCheck = false;
+
   meta = {
     description = "JupyterLab extension for displaying cell timings";
     homepage = "https://github.com/deshaw/jupyterlab-execute-time";
+    changelog = "https://github.com/deshaw/jupyterlab-execute-time/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.vglfr ];
   };
-}
+})
