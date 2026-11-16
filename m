From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: add cacert to check inputs of certifi dependents
Date: Mon, 16 Nov 2026 21:11:16 +0000
Message-ID: <589174.patch.a418f2bf3e87@nixpkgs.nixlore.dev>
In-Reply-To: <589174@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174/commits/a418f2bf3e8703b99d0cd9eb106d90fa18b0f05a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.certifi doesn't have cacert in propagagedBuildInputs, so
dependencies that need access to CA certificates inside the sandbox
(often for tests) now need to add cacert to nativeCheckInputs.
---
 pkgs/development/python-modules/adal/default.nix            | 2 ++
 pkgs/development/python-modules/aiointercept/default.nix    | 2 ++
 pkgs/development/python-modules/aioquic/default.nix         | 6 +++++-
 pkgs/development/python-modules/bioutils/default.nix        | 2 ++
 pkgs/development/python-modules/cdcs/default.nix            | 2 ++
 pkgs/development/python-modules/chromadb/default.nix        | 2 ++
 pkgs/development/python-modules/confluent-kafka/default.nix | 2 ++
 pkgs/development/python-modules/curl-cffi/default.nix       | 2 ++
 pkgs/development/python-modules/databricks-sdk/default.nix  | 2 ++
 pkgs/development/python-modules/docling-slim/default.nix    | 2 ++
 .../python-modules/elastic-transport/default.nix            | 2 ++
 pkgs/development/python-modules/flit/default.nix            | 2 ++
 pkgs/development/python-modules/frictionless/default.nix    | 2 ++
 pkgs/development/python-modules/gql/default.nix             | 2 ++
 pkgs/development/python-modules/groq/default.nix            | 2 ++
 pkgs/development/python-modules/grpclib/default.nix         | 2 ++
 pkgs/development/python-modules/httpcore/default.nix        | 2 ++
 pkgs/development/python-modules/httpx/default.nix           | 2 ++
 pkgs/development/python-modules/hypercorn/default.nix       | 2 ++
 pkgs/development/python-modules/ida-hcli/default.nix        | 2 ++
 pkgs/development/python-modules/jupyterlab/default.nix      | 2 ++
 .../python-modules/langchain-classic/default.nix            | 2 ++
 .../development/python-modules/langchain-openai/default.nix | 2 ++
 pkgs/development/python-modules/litellm/default.nix         | 4 ++++
 .../python-modules/microsoft-kiota-http/default.nix         | 2 ++
 pkgs/development/python-modules/mocket/default.nix          | 2 ++
 pkgs/development/python-modules/msrest/default.nix          | 2 ++
 pkgs/development/python-modules/msrestazure/default.nix     | 2 ++
 pkgs/development/python-modules/ollama/default.nix          | 2 ++
 pkgs/development/python-modules/opensearch-py/default.nix   | 2 ++
 pkgs/development/python-modules/posthog/default.nix         | 2 ++
 pkgs/development/python-modules/pyiceberg/default.nix       | 2 ++
 pkgs/development/python-modules/pytest-httpx/default.nix    | 2 ++
 pkgs/development/python-modules/python-keycloak/default.nix | 2 ++
 pkgs/development/python-modules/respx/default.nix           | 2 ++
 pkgs/development/python-modules/sentry-sdk/default.nix      | 2 ++
 pkgs/development/python-modules/signxml/default.nix         | 6 +++++-
 .../python-modules/snowflake-connector-python/default.nix   | 2 ++
 .../development/python-modules/snowplow-tracker/default.nix | 2 ++
 .../python-modules/speechrecognition/default.nix            | 2 ++
 pkgs/development/python-modules/sphinx/default.nix          | 2 ++
 pkgs/development/python-modules/tldextract/default.nix      | 2 ++
 pkgs/development/python-modules/zeep/default.nix            | 2 ++
 43 files changed, 94 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adal/default.nix b/pkgs/development/python-modules/adal/default.nix
index d02fe146d445..4229ca30c5f0 100644
--- a/pkgs/development/python-modules/adal/default.nix
+++ b/pkgs/development/python-modules/adal/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   httpretty,
   pyjwt,
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     httpretty
     pytestCheckHook
     six
diff --git a/pkgs/development/python-modules/aiointercept/default.nix b/pkgs/development/python-modules/aiointercept/default.nix
index 301e3b14d26d..18858e87ad11 100644
--- a/pkgs/development/python-modules/aiointercept/default.nix
+++ b/pkgs/development/python-modules/aiointercept/default.nix
@@ -1,6 +1,7 @@
 {
   aiohttp,
   buildPythonPackage,
+  cacert,
   ddt,
   fetchFromGitHub,
   hatchling,
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     ddt
     httpx
     pytest-asyncio
diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index d54954d777d9..ebc67223c3b2 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  cacert,
   certifi,
   cryptography,
   fetchPypi,
@@ -35,7 +36,10 @@ buildPythonPackage rec {
 
   buildInputs = [ openssl ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    cacert
+    pytestCheckHook
+  ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # QUIC needs UDP/multicast not available in sandbox.
diff --git a/pkgs/development/python-modules/bioutils/default.nix b/pkgs/development/python-modules/bioutils/default.nix
index 0125acc7de72..3e290ada8eb3 100644
--- a/pkgs/development/python-modules/bioutils/default.nix
+++ b/pkgs/development/python-modules/bioutils/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   setuptools-scm,
   lib,
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     pytestCheckHook
     pytest-cov-stub
     vcrpy
diff --git a/pkgs/development/python-modules/cdcs/default.nix b/pkgs/development/python-modules/cdcs/default.nix
index d15679e6be9e..a3493c6d7b65 100644
--- a/pkgs/development/python-modules/cdcs/default.nix
+++ b/pkgs/development/python-modules/cdcs/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   ipython,
   numpy,
@@ -40,6 +41,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     pytestCheckHook
     responses
   ];
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 3597186ad0b4..75d95a1b6d99 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   fetchurl,
 
@@ -169,6 +170,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    cacert
     chroma-hnswlib
     fastapi
     hnswlib
diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index b63cadf8c5fb..250249160b5f 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # buildInputs
@@ -116,6 +117,7 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    cacert
     cachetools
     orjson
     pyflakes
diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 8af8e49da889..58b45b72f302 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   setuptools,
   addBinToPathHook,
@@ -53,6 +54,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "curl_cffi" ];
 
   nativeCheckInputs = [
+    cacert
     addBinToPathHook
     charset-normalizer
     cryptography
diff --git a/pkgs/development/python-modules/databricks-sdk/default.nix b/pkgs/development/python-modules/databricks-sdk/default.nix
index 67af0008bedc..10fd01310f6d 100644
--- a/pkgs/development/python-modules/databricks-sdk/default.nix
+++ b/pkgs/development/python-modules/databricks-sdk/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -52,6 +53,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     langchain-openai
     openai
     pyfakefs
diff --git a/pkgs/development/python-modules/docling-slim/default.nix b/pkgs/development/python-modules/docling-slim/default.nix
index e56538d49a45..b76daf7a41d1 100644
--- a/pkgs/development/python-modules/docling-slim/default.nix
+++ b/pkgs/development/python-modules/docling-slim/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -298,6 +299,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "docling" ];
 
   nativeCheckInputs = [
+    cacert
     beautifulsoup4
     docling-ibm-models
     docling-parse
diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index d31de188f348..87150bf62228 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiohttp,
   buildPythonPackage,
+  cacert,
   certifi,
   fetchFromGitHub,
   fetchpatch,
@@ -48,6 +49,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     aiohttp
     mock
     opentelemetry-api
diff --git a/pkgs/development/python-modules/flit/default.nix b/pkgs/development/python-modules/flit/default.nix
index 8b0ee393fe67..fd8ecabf5802 100644
--- a/pkgs/development/python-modules/flit/default.nix
+++ b/pkgs/development/python-modules/flit/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     pytestCheckHook
     testpath
     responses
diff --git a/pkgs/development/python-modules/frictionless/default.nix b/pkgs/development/python-modules/frictionless/default.nix
index 6750d4787a1d..8c317287ddd1 100644
--- a/pkgs/development/python-modules/frictionless/default.nix
+++ b/pkgs/development/python-modules/frictionless/default.nix
@@ -1,6 +1,7 @@
 args@{
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -188,6 +189,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    cacert
     moto
     openpyxl
     pytest-lazy-fixtures
diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index b5e181ecdfa9..b854e7ff760d 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -5,6 +5,7 @@
   anyio,
   botocore,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   graphql-core,
   httpx,
@@ -43,6 +44,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     parse
     pytest-asyncio_0
     pytest-console-scripts
diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
index a3c6fd6f4674..aeeaff39e8e8 100644
--- a/pkgs/development/python-modules/groq/default.nix
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   anyio,
   buildPythonPackage,
+  cacert,
   dirty-equals,
   distro,
   fetchFromGitHub,
@@ -59,6 +60,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    cacert
     dirty-equals
     nest-asyncio
     pytest-asyncio
diff --git a/pkgs/development/python-modules/grpclib/default.nix b/pkgs/development/python-modules/grpclib/default.nix
index 1a538852f4b0..910d96d4cab0 100644
--- a/pkgs/development/python-modules/grpclib/default.nix
+++ b/pkgs/development/python-modules/grpclib/default.nix
@@ -2,6 +2,7 @@
   lib,
   async-timeout,
   buildPythonPackage,
+  cacert,
   certifi,
   faker,
   fetchFromGitHub,
@@ -34,6 +35,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest9_1CheckHook
+    cacert
     pytest-asyncio
     async-timeout
     faker
diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index 5685bf9550e7..94ac74e35ebe 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -2,6 +2,7 @@
   lib,
   anyio,
   buildPythonPackage,
+  cacert,
   certifi,
   fetchFromGitHub,
   hatchling,
@@ -49,6 +50,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    cacert
     pytest-httpbin
     pytest-trio
     pytestCheckHook
diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index c2af61fcd52e..35feab1d8cbd 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -5,6 +5,7 @@
   brotli,
   brotlicffi,
   buildPythonPackage,
+  cacert,
   certifi,
   chardet,
   click,
@@ -68,6 +69,7 @@ buildPythonPackage rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = [
+    cacert
     chardet
     multipart
     pytestCheckHook
diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
index 7fb79ecf800c..7a0a6a214f62 100644
--- a/pkgs/development/python-modules/hypercorn/default.nix
+++ b/pkgs/development/python-modules/hypercorn/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   fetchpatch2,
   aioquic,
@@ -58,6 +59,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    cacert
     httpx
     pytest-asyncio
     pytest-trio
diff --git a/pkgs/development/python-modules/ida-hcli/default.nix b/pkgs/development/python-modules/ida-hcli/default.nix
index 80893406f9df..1eb3d3fa4a61 100644
--- a/pkgs/development/python-modules/ida-hcli/default.nix
+++ b/pkgs/development/python-modules/ida-hcli/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   click,
   fetchFromGitHub,
   httpx,
@@ -66,6 +67,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     pyarrow
     pexpect
     pytest-asyncio
diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index b00fc771ac53..3a3192c7a7eb 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # nativeBuildInputs
@@ -111,6 +112,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "jupyterlab" ];
 
   nativeCheckInputs = [
+    cacert
     pytest-jupyter
     pytestCheckHook
     versionCheckHook
diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 0b04302bc9fc..688f85d42720 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -69,6 +70,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     blockbuster
     cffi
     freezegun
diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index b1f39e40edf8..4534659921b3 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -60,6 +61,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     freezegun
     langchain
     langchain-tests
diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index e60264992dbe..febcc3f7c893 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -13,6 +13,7 @@
   backoff,
   boto3,
   buildPythonPackage,
+  cacert,
   certifi,
   click,
   cryptography,
@@ -92,6 +93,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = with rustPlatform; [
+    # pythonImportsCheck loads the CA bundle (doCheck is off, so it can't go
+    # in nativeCheckInputs)
+    cacert
     cargoSetupHook
     maturinBuildHook
     pkg-config
diff --git a/pkgs/development/python-modules/microsoft-kiota-http/default.nix b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
index daf102d84892..5bc8c9b4a9b8 100644
--- a/pkgs/development/python-modules/microsoft-kiota-http/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   flit-core,
   httpx,
@@ -40,6 +41,7 @@ buildPythonPackage (finalAttrs: {
   ++ httpx.optional-dependencies.http2;
 
   nativeCheckInputs = [
+    cacert
     mypy
     pytest-asyncio
     pytest-mock
diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index dde07f03fa52..44f0e2ed63be 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -21,6 +21,7 @@
   # tests
   aiohttp,
   asgiref,
+  cacert,
   fastapi,
   gevent,
   httpx,
@@ -65,6 +66,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aiohttp
     asgiref
+    cacert
     fastapi
     gevent
     httpx
diff --git a/pkgs/development/python-modules/msrest/default.nix b/pkgs/development/python-modules/msrest/default.nix
index 83756a617e41..0690d77fc5fe 100644
--- a/pkgs/development/python-modules/msrest/default.nix
+++ b/pkgs/development/python-modules/msrest/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   pythonAtLeast,
 
@@ -50,6 +51,7 @@ buildPythonPackage {
   ];
 
   nativeCheckInputs = [
+    cacert
     httpretty
     pytest-aiohttp
     pytestCheckHook
diff --git a/pkgs/development/python-modules/msrestazure/default.nix b/pkgs/development/python-modules/msrestazure/default.nix
index e0c1952fe370..48b38f1dd972 100644
--- a/pkgs/development/python-modules/msrestazure/default.nix
+++ b/pkgs/development/python-modules/msrestazure/default.nix
@@ -2,6 +2,7 @@
   lib,
   adal,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   httpretty,
   mock,
@@ -31,6 +32,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     httpretty
     mock
     pytest-asyncio
diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index 5e0857d8c92f..8fc500e4f7d8 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   hatchling,
   hatch-vcs,
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     pillow
     pytest-asyncio
     pytest-httpserver
diff --git a/pkgs/development/python-modules/opensearch-py/default.nix b/pkgs/development/python-modules/opensearch-py/default.nix
index 8c881bf5ba71..833abebb1107 100644
--- a/pkgs/development/python-modules/opensearch-py/default.nix
+++ b/pkgs/development/python-modules/opensearch-py/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   fetchpatch,
 
@@ -61,6 +62,7 @@ buildPythonPackage rec {
   optional-dependencies.async = [ aiohttp ];
 
   nativeCheckInputs = [
+    cacert
     botocore
     mock
     pytest-asyncio
diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 7d6a898e024b..b98c1d0ed3ca 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -8,6 +8,7 @@
 
   # dependencies
   backoff,
+  cacert,
   distro,
   requests,
   typing-extensions,
@@ -58,6 +59,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     anthropic
     celery
     django
diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 64d03d526d40..db729ccc037a 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   # build-system
@@ -185,6 +186,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     azure-core
     azure-storage-blob
     boto3
diff --git a/pkgs/development/python-modules/pytest-httpx/default.nix b/pkgs/development/python-modules/pytest-httpx/default.nix
index ddbfe2a0e713..236fe0fe1d28 100644
--- a/pkgs/development/python-modules/pytest-httpx/default.nix
+++ b/pkgs/development/python-modules/pytest-httpx/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   httpx,
   pytest,
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "httpx" ];
 
   nativeCheckInputs = [
+    cacert
     pytest-asyncio
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
index 5d831b6951d8..72278f3730cb 100644
--- a/pkgs/development/python-modules/python-keycloak/default.nix
+++ b/pkgs/development/python-modules/python-keycloak/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiofiles,
   buildPythonPackage,
+  cacert,
   deprecation,
   fetchFromGitHub,
   httpx,
@@ -44,6 +45,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     freezegun
     pytest-asyncio
     pytestCheckHook
diff --git a/pkgs/development/python-modules/respx/default.nix b/pkgs/development/python-modules/respx/default.nix
index f0f260e5b7fb..68254dcae5be 100644
--- a/pkgs/development/python-modules/respx/default.nix
+++ b/pkgs/development/python-modules/respx/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   flask,
   httpcore,
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   dependencies = [ httpx ];
 
   nativeCheckInputs = [
+    cacert
     httpcore
     httpx
     flask
diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 2e484080a777..4b168bbe58cf 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   pythonAtLeast,
 
@@ -155,6 +156,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    cacert
     brotli
     pyrsistent
     responses
diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
index 81bcc9a12900..bed22f456590 100644
--- a/pkgs/development/python-modules/signxml/default.nix
+++ b/pkgs/development/python-modules/signxml/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   certifi,
   cryptography,
   fetchFromGitHub,
@@ -33,7 +34,10 @@ buildPythonPackage (finalAttrs: {
     lxml
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    cacert
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "signxml" ];
 
diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index 45a51aef8308..c609322fbd81 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -27,6 +27,7 @@
 
   # check inputs
   brotli,
+  cacert,
   hypothesis,
   numpy,
   pytest-rerunfailures,
@@ -117,6 +118,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     brotli
+    cacert
     hypothesis
     numpy
     pytest-rerunfailures
diff --git a/pkgs/development/python-modules/snowplow-tracker/default.nix b/pkgs/development/python-modules/snowplow-tracker/default.nix
index 9b31712d8109..6893c2cb28e5 100644
--- a/pkgs/development/python-modules/snowplow-tracker/default.nix
+++ b/pkgs/development/python-modules/snowplow-tracker/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   freezegun,
   httmock,
@@ -32,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "snowplow_tracker" ];
 
   nativeCheckInputs = [
+    cacert
     httmock
     freezegun
     pytestCheckHook
diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index 837db240d6dc..afcef9e97c31 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
 
   flac,
@@ -91,6 +92,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    cacert
     groq
     pocketsphinx
     pytest-httpserver
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index aa484e77cdfb..25eb7273cca9 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   pythonAtLeast,
   pythonOlder,
   fetchFromGitHub,
@@ -88,6 +89,7 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    cacert
     defusedxml
     pytestCheckHook
     pytest-xdist
diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index 51766a9d5e4e..9bb424db9e3d 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   filelock,
   idna,
@@ -40,6 +41,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     pytest-mock
     pytestCheckHook
     responses
diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index 8f6d7762d3bf..d134a6147622 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -4,6 +4,7 @@
   aioresponses,
   attrs,
   buildPythonPackage,
+  cacert,
   defusedxml,
   fetchFromGitHub,
   freezegun,
@@ -61,6 +62,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "zeep" ];
 
   nativeCheckInputs = [
+    cacert
     aiohttp
     aioresponses
     freezegun
