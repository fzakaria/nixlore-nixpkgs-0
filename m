From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.chromadb: move fastapi dependency to optional/test
Date: Thu, 29 Oct 2026 13:32:45 +0000
Message-ID: <580508.patch.3d5b7909646f@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508/commits/3d5b7909646f61b2a870470f13534fd980d491a4
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastapi and opentelemetry-instrumentation-fastapi are only needed for
test cases and development purposes, not for production use
(https://github.com/chroma-core/chroma/pull/4706)
---
 .../python-modules/chromadb/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index db6dd68e2068..62d01a5cbbae 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -16,7 +16,6 @@
 
   # dependencies
   bcrypt,
-  fastapi,
   grpcio,
   httpx,
   importlib-resources,
@@ -27,7 +26,6 @@
   onnxruntime,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-grpc,
-  opentelemetry-instrumentation-fastapi,
   opentelemetry-sdk,
   orjson,
   overrides,
@@ -45,6 +43,8 @@
 
   # optional dependencies
   chroma-hnswlib,
+  fastapi,
+  opentelemetry-instrumentation-fastapi,
 
   # tests
   hnswlib,
@@ -113,10 +113,6 @@ buildPythonPackage (finalAttrs: {
     "build"
   ];
 
-  pythonRelaxDeps = [
-    "fastapi"
-  ];
-
   build-system = [ rustPlatform.maturinBuildHook ];
 
   nativeBuildInputs = [
@@ -134,7 +130,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     bcrypt
-    fastapi
     grpcio
     httpx
     importlib-resources
@@ -145,7 +140,6 @@ buildPythonPackage (finalAttrs: {
     onnxruntime
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-grpc
-    opentelemetry-instrumentation-fastapi
     opentelemetry-sdk
     orjson
     overrides
@@ -163,11 +157,16 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    dev = [ chroma-hnswlib ];
+    dev = [
+      chroma-hnswlib
+      fastapi
+      opentelemetry-instrumentation-fastapi
+    ];
   };
 
   nativeCheckInputs = [
     chroma-hnswlib
+    fastapi
     hnswlib
     hypothesis
     pandas
@@ -177,6 +176,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     sqlite
     starlette
+    opentelemetry-instrumentation-fastapi
     writableTmpDirAsHomeHook
   ];
 
