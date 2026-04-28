From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.prefect: add check dependencies
Date: Tue, 28 Apr 2026 03:59:13 +0000
Message-ID: <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306/commits/c69e85dc55537c6ab63c517f6a22dc272604faf4
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prefect/default.nix        | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 6e5166a7930b..900f3de319e8 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -4,9 +4,11 @@
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
+  pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
   replaceVars,
+  writableTmpDirAsHomeHook,
   writeShellScriptBin,
 
   aiosqlite,
@@ -16,6 +18,7 @@
   apprise,
   asgi-lifespan,
   asyncpg,
+  boto3,
   cachetools,
   click,
   cloudpickle,
@@ -37,12 +40,15 @@
   jinja2,
   jsonpatch,
   jsonschema,
+  moto,
+  numpy,
   opentelemetry-api,
   opentelemetry-distro,
   opentelemetry-exporter-otlp,
   opentelemetry-instrumentation,
   opentelemetry-instrumentation-logging,
   opentelemetry-instrumentation-system-metrics,
+  opentelemetry-sdk,
   opentelemetry-test-utils,
   orjson,
   packaging,
@@ -55,12 +61,17 @@
   pydantic-settings,
   pydantic,
   pydocket,
+  pytest-asyncio,
+  pytest-env,
+  pytest-timeout,
+  pytest-xdist,
   python-dateutil,
   python-on-whales,
   python-slugify,
   pytz,
   pyyaml,
   readchar,
+  respx,
   rfc3339-validator,
   rich,
   ruamel-yaml-clib,
@@ -73,8 +84,10 @@
   uv,
   uvicorn,
   versioningit,
+  watchfiles,
   websockets,
   whenever,
+  yamllint,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -94,6 +107,12 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         'default-version = "3.6.24+nogit"' \
         'default-version = "${finalAttrs.version}"'
+  ''
+  + lib.optionalString finalAttrs.doCheck ''
+    substituteInPlace src/prefect/__init__.py \
+      --replace-fail \
+        '__development_base_path__: pathlib.Path = __module_path__.parents[1]' \
+        '__development_base_path__: pathlib.Path = pathlib.Path("${finalAttrs.src}")'
   '';
 
   # versioningit: NotVCSError: Git not installed; assuming this isn't a Git repository
@@ -251,6 +270,28 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
+  # FIXME: build killed at ~30%
+  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+
+    boto3
+    moto
+    numpy
+    opentelemetry-sdk
+    opentelemetry-test-utils
+    pytest-asyncio
+    pytest-env
+    pytest-timeout
+    pytest-xdist
+    respx
+    uv
+    uvicorn
+    watchfiles
+    yamllint
+  ];
+
   meta = {
     description = "Workflow orchestration framework for building resilient data pipelines in Python";
     homepage = "https://github.com/PrefectHQ/prefect";
