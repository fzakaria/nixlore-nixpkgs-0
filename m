From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.intake: cleanup
Date: Sat, 22 Aug 2026 21:01:46 +0000
Message-ID: <555507.patch.168103c93cf0@nixpkgs.nixlore.dev>
In-Reply-To: <555507@nixpkgs.nixlore.dev>
References: <555507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555507/commits/168103c93cf06ca18ba08846708cb27a4ddd1d0d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intake/default.nix         | 83 +++++++++++--------
 1 file changed, 47 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
index 59e9d6699785..0165169406a6 100644
--- a/pkgs/development/python-modules/intake/default.nix
+++ b/pkgs/development/python-modules/intake/default.nix
@@ -1,67 +1,75 @@
 {
   lib,
-  stdenv,
-  platformdirs,
-  bokeh,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   dask,
   entrypoints,
-  fetchFromGitHub,
   fsspec,
-  hvplot,
-  intake-parquet,
   jinja2,
   msgpack,
-  msgpack-numpy,
+  networkx,
   pandas,
-  panel,
+  platformdirs,
+  pyyaml,
+
+  # optional-dependencies
+  # server:
+  msgpack-numpy,
+  python-snappy,
+  tornado,
+  # dataframe:
   pyarrow,
+  # plot
+  hvplot,
+  bokeh,
+  panel,
+  # remote:
+  requests,
+
+  # tests
+  addBinToPathHook,
+  intake-parquet,
   pytestCheckHook,
-  python-snappy,
   pythonAtLeast,
-  pyyaml,
-  networkx,
-  requests,
-  setuptools,
-  setuptools-scm,
-  tornado,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "intake";
   version = "2.0.9";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "intake";
     repo = "intake";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-DiALGrJP4vLWygzZprjYCFM+TYtMS7NVM3+MTyjzcs0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
-    platformdirs
+  dependencies = [
     dask
     entrypoints
     fsspec
-    msgpack
     jinja2
+    msgpack
+    networkx
     pandas
+    platformdirs
     pyyaml
-    networkx
   ];
 
-  nativeCheckInputs = [
-    intake-parquet
-    pytestCheckHook
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
-
   optional-dependencies = {
     server = [
       msgpack
@@ -80,12 +88,13 @@ buildPythonPackage rec {
     remote = [ requests ];
   };
 
-  __darwinAllowLocalNetworking = true;
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-    export PATH="$PATH:$out/bin";
-  '';
+  nativeCheckInputs = [
+    addBinToPathHook
+    intake-parquet
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
     # Missing plusins
@@ -132,11 +141,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "intake" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Data load and catalog system";
     homepage = "https://github.com/ContinuumIO/intake";
-    changelog = "https://github.com/intake/intake/blob/${version}/docs/source/changelog.rst";
+    changelog = "https://github.com/intake/intake/blob/${finalAttrs.src.rev}/docs/source/changelog.rst";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
