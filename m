From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_python3Packages.openai:_2.53.0_=E2=86=92_3.14.1?=
Date: Tue, 25 Aug 2026 22:28:01 +0000
Message-ID: <556554.patch.8bcf5fac2256@nixpkgs.nixlore.dev>
In-Reply-To: <556554@nixpkgs.nixlore.dev>
References: <556554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556554/commits/8bcf5fac225695ce9f8374ec1070bcf47d52a518
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai/default.nix         | 71 ++++++++++---------
 1 file changed, 38 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 60af6eade212..d06cee849b89 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -1,36 +1,32 @@
 {
   lib,
+  bash,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   # build-system
   hatchling,
-  hatch-fancy-pypi-readme,
 
   # dependencies
   anyio,
-  distro,
   httpx,
+  httpx2,
   jiter,
   pydantic,
   sniffio,
-  tqdm,
   typing-extensions,
 
   # optional-dependencies (aiohttp)
   aiohttp,
-  httpx-aiohttp,
 
-  # optional-dependencies (bedock)
+  # optional-dependencies (bedrock)
   botocore,
+  urllib3,
 
   # optional-dependencies (datalib)
   numpy,
   pandas,
-  pandas-stubs,
-
-  # optional-dependencies (httpx2)
-  httpx2,
 
   # optional-dependencies (realtime)
   websockets,
@@ -40,13 +36,10 @@
 
   # check deps
   pytestCheckHook,
-  dirty-equals,
   inline-snapshot,
-  jsonschema,
   pytest-asyncio,
-  pytest-mock,
   pytest-xdist,
-  respx,
+  rich,
 
   # optional-dependencies toggle
   withAiohttp ? false,
@@ -57,31 +50,38 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openai";
-  version = "2.53.0";
+  version = "3.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "openai-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XwiSIKjYD07zhx8uIO8wsPWdAASBCJ5KqFUgdk+uaUU=";
+    hash = "sha256-7oFIiENP5d/TAVbkjtsjcsuin+qJ/tmjSdzXgu/qsCE=";
   };
 
-  postPatch = ''substituteInPlace pyproject.toml --replace-fail "hatchling==1.26.3" "hatchling"'';
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "hatchling==1.27.0" "hatchling"
+    # tests/test_uv_workflows.py invokes /bin/bash directly
+    substituteInPlace tests/test_uv_workflows.py \
+      --replace-fail '"/bin/bash"' "\"${lib.getExe bash}\""
+  '';
+
+  # scripts/build and scripts/test-pydantic-v1 are executed by tests/test_uv_workflows.py
+  preCheck = ''
+    patchShebangs scripts
+  '';
 
   build-system = [
     hatchling
-    hatch-fancy-pypi-readme
   ];
 
   dependencies = [
     anyio
-    distro
-    httpx
+    httpx2
     jiter
     pydantic
     sniffio
-    tqdm
     typing-extensions
   ]
   ++ lib.optionals withAiohttp finalAttrs.passthru.optional-dependencies.aiohttp
@@ -92,20 +92,14 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies = {
     aiohttp = [
       aiohttp
-      httpx-aiohttp
     ];
     bedrock = [
       botocore
+      urllib3
     ];
     datalib = [
       numpy
       pandas
-      pandas-stubs
-    ];
-    httpx2 = [
-      anyio
-      httpx
-      httpx2
     ];
     realtime = [
       websockets
@@ -120,25 +114,36 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    dirty-equals
     inline-snapshot
-    jsonschema
     pytest-asyncio
-    pytest-mock
     pytest-xdist
-    respx
+    rich
+    httpx
   ]
-  # including pandas-stubs would cause infinite recursion
-  ++ lib.concatAttrValues (lib.removeAttrs finalAttrs.passthru.optional-dependencies [ "datalib" ]);
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
     # Test makes network requests
     "tests/api_resources"
+    # Requires the Prism mock server
+    "tests/lib/test_fine_tuning_positional_arguments.py"
     # E   TypeError: Unexpected type for 'content', <class 'inline_snapshot._external.external'>
     # This seems to be due to `inline-snapshot` being disabled when `pytest-xdist` is used.
     "tests/lib/chat/test_completions_streaming.py"
   ];
 
+  disabledTests = [
+    # Starts a local TLS server
+    "test_async_tls_verifies_configured_hostname[aiohttp"
+    # Runs upstream's CI dependency-provenance check against the uv lock file
+    "test_dependency_lock_source_check_accepts_the_committed_lock"
+    # Flaky: unraisable exception warnings from the TLS mock server
+    "test_async_request_preserves_tls_hostname"
+    "test_sync_request_preserves_tls_hostname"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python client library for the OpenAI API";
     homepage = "https://github.com/openai/openai-python";
