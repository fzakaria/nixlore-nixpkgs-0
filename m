From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.snowflake-connector-python: 4.8.1 -> 5.2.0
Date: Mon, 30 Nov 2026 23:09:18 +0000
Message-ID: <595841.patch.07183b3dd038@nixpkgs.nixlore.dev>
In-Reply-To: <595841@nixpkgs.nixlore.dev>
References: <595841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595841/commits/07183b3dd038f570f2aaf112ac8b2b98f9871e23
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes migration to new home repo
---
 .../snowflake-connector-python/default.nix    | 197 +++++++++---------
 pkgs/top-level/python-packages.nix            |   6 +-
 2 files changed, 100 insertions(+), 103 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index 6f4ef189b11f..45a51aef8308 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -1,91 +1,114 @@
 {
   lib,
-  aioboto3,
-  aiohttp,
-  asn1crypto,
-  azure-identity,
-  boto3,
-  botocore,
   buildPythonPackage,
-  certifi,
-  charset-normalizer,
-  cryptography,
-  cython,
   fetchFromGitHub,
-  filelock,
-  idna,
-  keyring,
-  numpy,
-  packaging,
+
+  # build-system
+  cython,
+  editables,
+  hatchling,
+  mypy-protobuf,
+  setuptools,
+
+  # build inputs
+  cargo,
+  cmake,
+  protoc,
+  rustc,
+  rustPlatform,
+
+  # dependencies (including optional)
+  cryptography,
   pandas,
-  platformdirs,
+  protobuf,
   pyarrow,
-  pyjwt,
-  pyopenssl,
-  pytest-asyncio,
+  pytz,
+  tomlkit,
+
+  # check inputs
+  brotli,
+  hypothesis,
+  numpy,
+  pytest-rerunfailures,
+  pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
-  pytz,
   requests,
-  responses,
-  setuptools,
-  sortedcontainers,
-  tomlkit,
-  typing-extensions,
+  tzdata,
+  zstandard,
+
+  # passthru
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "snowflake-connector-python";
-  version = "4.8.1";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
-    repo = "snowflake-connector-python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Jz2HzSwio1RNx5Fl7QX+1AQ43DYsnLZHnC8BJTreLiU=";
+    repo = "drivers";
+    tag = "snowflake-connector-python/${finalAttrs.version}";
+    hash = "sha256-DN0leGnaDXorOApbEnEnSdHGKK55v5h+LLGWBrwWrag=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  cargoRoot = "..";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-bNaQWBONerocQhBVsZS54SQwZsurry6Q+0JjaI97VI8=";
   };
 
   build-system = [
     cython
+    editables
+    hatchling
+    mypy-protobuf
     setuptools
   ];
 
+  nativeBuildInputs = [
+    cargo
+    cmake
+    protoc
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  # aws-lc-sys / zstd-sys build C code via cmake
+  dontUseCmakeConfigure = true;
+
+  env.PROTOC = lib.getExe' protoc "protoc";
+
+  preBuild = ''
+    export PROTO_CARGO_TARGET_DIR=$NIX_BUILD_TOP/proto-cargo-target
+    export CORE_CARGO_TARGET_DIR=$NIX_BUILD_TOP/core-cargo-target
+  '';
+
   dependencies = [
-    asn1crypto
-    certifi
-    charset-normalizer
     cryptography
-    filelock
-    idna
-    packaging
-    platformdirs
-    pyjwt
-    pyopenssl
+    protobuf
     pytz
-    requests
-    sortedcontainers
     tomlkit
-    typing-extensions
   ];
 
   pythonRelaxDeps = [
-    "pyopenssl"
+    "protobuf"
   ];
 
   optional-dependencies = {
-    azure = [
-      azure-identity
-    ];
-    boto = [
-      boto3
-      botocore
-    ];
     pandas = [
       pandas
       pyarrow
     ];
-    secure-local-storage = [ keyring ];
+    pyarrow = [ pyarrow ];
   };
 
   preCheck = ''
@@ -93,60 +116,24 @@ buildPythonPackage (finalAttrs: {
   '';
 
   nativeCheckInputs = [
-    aioboto3
-    aiohttp
+    brotli
+    hypothesis
     numpy
-    pytest-asyncio
+    pytest-rerunfailures
+    pytest-timeout
     pytest-xdist
     pytestCheckHook
-    responses
+    requests
+    tzdata
+    zstandard
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
+  enabledTestPaths = [ "tests/unit" ];
+
   disabledTestPaths = [
-    # Tests require encrypted secrets, see
-    # https://github.com/snowflakedb/snowflake-connector-python/tree/master/.github/workflows/parameters
-    "test/extras/simple_select1.py"
-    "test/integ"
-    # error getting schema from stream, error code: 0, error info: Expected to
-    # be able to read 19504 bytes for message body but got 19503
-    "test/unit/test_connection.py"
-    "test/unit/test_cursor.py"
-    "test/unit/test_error_arrow_stream.py"
-    "test/unit/test_ocsp.py"
-    "test/unit/test_retry_network.py"
-    "test/unit/test_s3_util.py"
-    # AssertionError: /build/source/.wiremock/wiremock-standalone.jar does not exist
-    "test/unit/test_programmatic_access_token.py"
-    "test/unit/test_oauth_token.py"
-    "test/unit/test_proxies.py"
-    "test/unit/aio/test_programmatic_access_token_async.py"
-    "test/unit/aio/test_oauth_token_async.py"
-    "test/unit/aio/test_proxies_async.py"
-    # aio tests that connect to the internet
-    "test/unit/aio/test_connection_async_unit.py"
-    "test/unit/aio/test_ocsp.py"
-    "test/unit/aio/test_s3_util_async.py::test_accelerate_in_china_endpoint"
-    "test/unit/aio/test_s3_util_async.py::test_download_expiry_error"
-    "test/unit/aio/test_s3_util_async.py::test_download_retry_exceeded_error"
-    "test/unit/aio/test_s3_util_async.py::test_get_header_expiry_error"
-    "test/unit/aio/test_s3_util_async.py::test_upload_expiry_error"
-    "test/unit/aio/test_telemetry_async.py"
-    "test/unit/test_storage_client.py"
-
-    # snowflake.connector.errors.ProgrammingError: 251008: 251008: Failed to load private key:
-    # argument 'password': Cannot convert "<class 'int'>" instance to a buffer.
-    "test/unit/aio/test_auth_keypair_async.py::test_auth_keypair"
-    # test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread 'MainThread'.
-    "test/unit/aio/test_connection_async_unit.py"
-    # test/unit/aio/test_secondary_roles_async.py - Failed: 'anyio' not found in `markers` configuration option
-    "test/unit/aio/test_secondary_roles_async.py"
-    # AssertionError: /build/source/.wiremock/wiremock-standalone.jar does not exist
-    "test/unit/aio/test_auth_jwt_error_codes_async.py"
-    "test/unit/aio/test_result_batch_async.py"
-    "test/unit/test_auth_jwt_error_codes.py"
-    "test/unit/test_redirect_retry.py"
-    "test/unit/test_result_batch.py"
+    # Requires a running WireMock server (Java jar not packaged)
+    "tests/unit/test_log_batch_telemetry_async.py"
   ];
 
   disabledTests = [
@@ -158,19 +145,29 @@ buildPythonPackage (finalAttrs: {
     "test_wiremock"
     # Timing-sensitive, flaky on busy builders
     "test_get_application_path_is_fast_on_deep_call_stacks"
+    # expectes an older (pinned) numpy
+    "test_dict_cursor_fetch_rows_are_dicts"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^snowflake-connector-python/([0-9.]+)$"
+    ];
+  };
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [
-    "snowflake"
     "snowflake.connector"
+    "snowflake.connector._core.sf_core_python"
+    "snowflake.connector._internal.arrow_stream_iterator"
   ];
 
   meta = {
     description = "Snowflake Connector for Python";
-    homepage = "https://github.com/snowflakedb/snowflake-connector-python";
-    changelog = "https://github.com/snowflakedb/snowflake-connector-python/blob/${finalAttrs.src.tag}/DESCRIPTION.md";
+    homepage = "https://github.com/snowflakedb/drivers/tree/main/python";
+    changelog = "https://github.com/snowflakedb/drivers/blob/${finalAttrs.src.tag}/python/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9198f18b7c50..b5aab5d129ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19779,9 +19779,9 @@ self: super: with self; {
 
   snowballstemmer = callPackage ../development/python-modules/snowballstemmer { };
 
-  snowflake-connector-python =
-    callPackage ../development/python-modules/snowflake-connector-python
-      { };
+  snowflake-connector-python = callPackage ../development/python-modules/snowflake-connector-python {
+    protoc = pkgs.protobuf;
+  };
 
   snowflake-core = callPackage ../development/python-modules/snowflake-core { };
 
