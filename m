From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pdm: 2.27.0 -> 2.29.8
Date: Tue, 08 Dec 2026 18:30:57 +0000
Message-ID: <599524.patch.21165c8811cf@nixpkgs.nixlore.dev>
In-Reply-To: <599524@nixpkgs.nixlore.dev>
References: <599524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599524/commits/21165c8811cf3f12d548b53bb7ddccdca1886c98
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdm-project/pdm/compare/2.27.0...2.29.8

Changelog: https://github.com/pdm-project/pdm/releases/tag/2.29.8
---
 pkgs/by-name/pd/pdm/package.nix | 53 ++++++++++++++-------------------
 1 file changed, 23 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 61a5d40c1b05..8d7add3396cd 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -1,58 +1,48 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   runtimeShell,
   installShellFiles,
+  dash,
   testers,
   pdm,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = _: super: {
-      # pdm requires ...... -> ghostscript-with-X which is AGPL only
-      matplotlib = super.matplotlib.override { enableTk = false; };
-      # pdm requires ...... -> jbig2dec which is AGPL only
-      moto = super.moto.overridePythonAttrs (old: {
-        doCheck = false;
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "pdm";
-  version = "2.27.0";
+  version = "2.29.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "pdm";
     tag = version;
-    hash = "sha256-Ju1UoyThWoPnU9HJzdgA9ry+G1pXOhXmPIoydTg7VXo=";
+    hash = "sha256-7ys3IJxi8KtbqL1m3X36UvREna0cudVoc4xTZzdchts=";
   };
 
-  pythonRelaxDeps = [ "hishel" ];
+  postPatch = ''
+    ${python3Packages.python.pythonOnBuildForHost.interpreter} tasks/complete.py
+  '';
 
   nativeBuildInputs = [ installShellFiles ];
 
-  build-system = with python.pkgs; [
+  build-system = with python3Packages; [
     pdm-backend
     pdm-build-locked
   ];
 
   dependencies =
-    with python.pkgs;
+    with python3Packages;
     [
+      argcomplete
       blinker
       dep-logic
       filelock
       findpython
       hishel
-      httpx
+      httpx2
       installer
-      msgpack
       packaging
       pbs-installer
       platformdirs
@@ -67,7 +57,9 @@ python.pkgs.buildPythonApplication rec {
       id
       virtualenv
     ]
-    ++ httpx.optional-dependencies.socks;
+    ++ hishel.optional-dependencies.httpx2
+    ++ httpx2.optional-dependencies.socks
+    ++ pbs-installer.optional-dependencies.download;
 
   makeWrapperArgs = [
     "--set"
@@ -90,13 +82,16 @@ python.pkgs.buildPythonApplication rec {
     unset PDM_LOG_DIR
   '';
 
-  nativeCheckInputs = with python.pkgs; [
+  nativeCheckInputs = [
+    dash
+  ]
+  ++ (with python3Packages; [
     first
     pytestCheckHook
     pytest-mock
     pytest-xdist
     pytest-httpserver
-  ];
+  ]);
 
   disabledTestMarks = [ "network" ];
 
@@ -107,8 +102,9 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   disabledTests = [
-    # fails to locate setuptools (maybe upstream bug)
-    "test_convert_setup_py_project"
+    "test_completion_bash_runs_without_bash_completion_pkg"
+    "test_completion_engine_uses_file_directives"
+
     # pythonfinder isn't aware of nix's python infrastructure
     "test_use_wrapper_python"
     "test_build_with_no_isolation"
@@ -123,9 +119,6 @@ python.pkgs.buildPythonApplication rec {
     "test_use_python_write_file_multiple_versions"
     "test_repository_get_token_from_oidc"
     "test_repository_get_token_misconfigured_github"
-
-    # https://github.com/pdm-project/pdm/issues/3590
-    "test_install_from_lock_with_higher_version"
   ];
 
   __darwinAllowLocalNetworking = true;
