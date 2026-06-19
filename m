From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] python3Packages.jupyter-server: 2.17.0 -> 2.20.0
Date: Fri, 19 Jun 2026 02:56:49 +0000
Message-ID: <533165.patch.a60f517b667e@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/a60f517b667ed2b10032d5404b1a542cb51a3416
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/jupyter-server/jupyter_server/compare/v2.17.0...v2.20.0

Changelog:
https://github.com/jupyter-server/jupyter_server/blob/v2.20.0/CHANGELOG.md

Co-authored-by: Stefan Haan <stefan@kikeriki.at>
---
 .../python-modules/jupyter-server/default.nix | 86 ++++++++++---------
 1 file changed, 44 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index df50cfdf82f9..db0e3f691d23 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -3,43 +3,54 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
   hatch-jupyter-builder,
   hatchling,
-  pytestCheckHook,
-  pytest-console-scripts,
-  pytest-jupyter,
-  pytest-timeout,
+
+  # dependencies
+  anyio,
   argon2-cffi,
   jinja2,
-  tornado,
-  pyzmq,
-  ipykernel,
-  traitlets,
-  jupyter-core,
   jupyter-client,
+  jupyter-core,
   jupyter-events,
   jupyter-server-terminals,
-  nbformat,
   nbconvert,
+  nbformat,
+  overrides,
   packaging,
+  prometheus-client,
+  pyzmq,
   send2trash,
   terminado,
-  prometheus-client,
-  anyio,
+  tornado,
+  traitlets,
   websocket-client,
-  overrides,
-  requests,
+
+  # tests
+  addBinToPathHook,
   flaky,
+  ipykernel,
+  pytest-console-scripts,
+  pytest-jupyter,
+  pytest-timeout,
+  pytestCheckHook,
+  requests,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyter-server";
   version = "2.20.0";
   pyproject = true;
+  __structuredAttrs = true;
 
+  # Using the pypi archive to avoid building the node artifacts from source
   src = fetchPypi {
     pname = "jupyter_server";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-tXeLozfYAVo9wrgIA+zdWsGNN5f932GlDqX7RytOvhQ=";
   };
 
@@ -49,24 +60,24 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    anyio
     argon2-cffi
     jinja2
-    tornado
-    pyzmq
-    traitlets
-    jupyter-core
     jupyter-client
+    jupyter-core
     jupyter-events
     jupyter-server-terminals
-    nbformat
     nbconvert
+    nbformat
+    overrides
     packaging
+    prometheus-client
+    pyzmq
     send2trash
     terminado
-    prometheus-client
-    anyio
+    tornado
+    traitlets
     websocket-client
-    overrides
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/299427
@@ -75,28 +86,23 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "jupyter_server" ];
 
   nativeCheckInputs = [
+    addBinToPathHook
+    flaky
     ipykernel
-    pytestCheckHook
     pytest-console-scripts
     pytest-jupyter
     pytest-timeout
+    pytestCheckHook
     requests
-    flaky
+    versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pytestFlags = [
+    # AssertionError
     "-Wignore::DeprecationWarning"
-    # 19 failures on python 3.13:
-    # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7ffff2a0cc70>
-    # TODO: Can probably be removed at the next update
-    "-Wignore::pytest.PytestUnraisableExceptionWarning"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH=$out/bin:$PATH
-  '';
-
   disabledTests = [
     "test_cull_idle"
     "test_server_extension_list"
@@ -116,10 +122,6 @@ buildPythonPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Failed: DID NOT RAISE <class 'tornado.web.HTTPError'>
     "test_copy_big_dir"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # TypeError: the JSON object must be str, bytes or bytearray, not NoneType
-    "test_terminal_create_with_cwd"
   ];
 
   disabledTestPaths = [
@@ -133,11 +135,11 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    changelog = "https://github.com/jupyter-server/jupyter_server/blob/v${version}/CHANGELOG.md";
     description = "Backend—i.e. core services, APIs, and REST endpoints—to Jupyter web applications";
-    mainProgram = "jupyter-server";
     homepage = "https://github.com/jupyter-server/jupyter_server";
+    changelog = "https://github.com/jupyter-server/jupyter_server/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsdOriginal;
     teams = [ lib.teams.jupyter ];
+    mainProgram = "jupyter-server";
   };
-}
+})
