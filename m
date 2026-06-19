From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] python3Packages.jupyterlab-git-core: 0.54.0 -> 0.54.1
Date: Fri, 19 Jun 2026 02:57:04 +0000
Message-ID: <533165.patch.691bd18e958f@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/691bd18e958fbf30cab0494adad9e7e86e306312
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyterlab/jupyterlab-git/compare/v0.54.0...v0.54.1

Changelog: https://github.com/jupyterlab/jupyterlab-git/blob/v0.54.1/CHANGELOG.md
---
 .../jupyterlab-git-core/default.nix           | 60 +++++++++++--------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-git-core/default.nix b/pkgs/development/python-modules/jupyterlab-git-core/default.nix
index 087b6e42e175..9f51b0a75638 100644
--- a/pkgs/development/python-modules/jupyterlab-git-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-git-core/default.nix
@@ -2,57 +2,68 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
-  nodejs,
-  writableTmpDirAsHomeHook,
-  yarn-berry_3,
-  anyio,
+
+  # build-system
   hatch-jupyter-builder,
   hatch-nodejs-version,
   hatchling,
   jupyterlab,
-  nbdime,
+
+  # nativeBuildInputs
+  nodejs,
+  yarn-berry_3,
+
+  # dependencies
+  anyio,
   nbformat,
   packaging,
   pexpect,
+  traitlets,
+
+  # propagatedBuildInputs
+  git,
+
+  # tests
+  nbdime,
   pytest-asyncio,
   pytestCheckHook,
-  traitlets,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyterlab-git-core";
-  version = "0.54.0";
+  version = "0.54.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlab";
     repo = "jupyterlab-git";
-    tag = "v${version}";
-    hash = "sha256-oTXvugfBay2cmRDu4yo6eFm3qGal3wgxc83dFeKs5Gw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-huVsVpMgsSrrIvsu4dvmbOoRxGDlM2rkBy6hsZSw1as=";
   };
 
+  build-system = [
+    hatch-jupyter-builder
+    hatch-nodejs-version
+    hatchling
+    jupyterlab
+  ];
+
   nativeBuildInputs = [
     nodejs
     yarn-berry_3.yarnBerryConfigHook
   ];
 
   offlineCache = yarn-berry_3.fetchYarnBerryDeps {
-    inherit src;
-    hash = "sha256-gJvrR/4Ov9jHjhPtlqYe9ZfMYOd2WtGQdbDGv/JikJA=";
+    inherit (finalAttrs) src;
+    hash = "sha256-+Dz3qQcSYDiuFsOKbmRmdFE4LCGXVL4jkusH+IfU28E=";
   };
 
   preBuild = ''
     cd packages/core
   '';
 
-  build-system = [
-    hatch-jupyter-builder
-    hatch-nodejs-version
-    hatchling
-    jupyterlab
-  ];
-
   dependencies = [
     anyio
     nbformat
@@ -77,8 +88,9 @@ buildPythonPackage rec {
         src/__tests__/test-components/NotebookDiff.spec.tsx \
         src/__tests__/test-components/PlainTextDiff.spec.tsx
     )
-
-    # Upstream's Core tests import the sibling server package from the workspace.
+  ''
+  # Upstream's Core tests import the sibling server package from the workspace.
+  + ''
     export PYTHONPATH="$PWD/../jupyterlab''${PYTHONPATH:+:$PYTHONPATH}"
   '';
 
@@ -89,8 +101,8 @@ buildPythonPackage rec {
   meta = {
     description = "Core package for the JupyterLab Git extension";
     homepage = "https://github.com/jupyterlab/jupyterlab-git";
-    changelog = "https://github.com/jupyterlab/jupyterlab-git/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/jupyterlab/jupyterlab-git/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ chiroptical ];
   };
-}
+})
