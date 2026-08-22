From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.prefect: 3.7.0 -> 3.8.3 update prefect to latest stable
Date: Sat, 22 Aug 2026 09:54:26 +0000
Message-ID: <555344.patch.240d6afc6919@nixpkgs.nixlore.dev>
In-Reply-To: <555344@nixpkgs.nixlore.dev>
References: <555344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555344/commits/240d6afc69195cc531bf590f099042af5343bb9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c48666242eb41ca78385fc5d07f4f60ea227a6e9)
---
 .../python-modules/prefect/default.nix        | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 900f3de319e8..4d83c32958dc 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -7,7 +7,6 @@
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
-  replaceVars,
   writableTmpDirAsHomeHook,
   writeShellScriptBin,
 
@@ -79,6 +78,7 @@
   semver,
   sniffio,
   sqlalchemy,
+  starlette,
   toml,
   typing-extensions,
   uv,
@@ -92,14 +92,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.7.0";
+  version = "3.8.3";
   pyproject = true;
 
+  # keeps list elements containing spaces intact, which disabledTests below needs
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-AfiXH9u6W6UpE8hepNzPGIm1cxC+5RonhtBYWMu2IaQ=";
+    hash = "sha256-C20gFzsswVOVfJiz2UcDamUSSMbvm+KVIM115ZAzEyM=";
   };
 
   postPatch = ''
@@ -115,9 +118,11 @@ buildPythonPackage (finalAttrs: {
         '__development_base_path__: pathlib.Path = pathlib.Path("${finalAttrs.src}")'
   '';
 
-  # versioningit: NotVCSError: Git not installed; assuming this isn't a Git repository
   nativeBuildInputs = [
+    # versioningit: NotVCSError: Git not installed; assuming this isn't a Git repository
     (writeShellScriptBin "git" "false")
+    # prefect wants to create ~/.prefect on import, which pythonImportsCheck triggers
+    writableTmpDirAsHomeHook
   ];
 
   build-system = [
@@ -177,6 +182,7 @@ buildPythonPackage (finalAttrs: {
     ruamel-yaml-clib
     semver
     sniffio
+    starlette
     toml
     typing-extensions
     uvicorn
@@ -258,12 +264,15 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  passthru.tests = {
-    inherit (nixosTests) prefect;
+  passthru = {
+    tests = {
+      inherit (nixosTests) prefect;
+    };
 
+    # Upstream publishes every pre‐release (3.8.4.dev1, …) as a GitHub release,
+    # so restrict the updater to plain three‐component stable tags.
     updateScript = nix-update-script {
       extraArgs = [
-        # avoid pre‐releases
         "--version-regex"
         "^(\\d+\\.\\d+\\.\\d+)$"
       ];
@@ -271,6 +280,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   # FIXME: build killed at ~30%
+
   doCheck = false;
   nativeCheckInputs = [
     pytestCheckHook
@@ -295,6 +305,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Workflow orchestration framework for building resilient data pipelines in Python";
     homepage = "https://github.com/PrefectHQ/prefect";
+    changelog = "https://github.com/PrefectHQ/prefect/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       happysalada
