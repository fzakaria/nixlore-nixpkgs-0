From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.pydocket: 0.17.1 -> 0.20.1
Date: Tue, 28 Apr 2026 03:59:09 +0000
Message-ID: <514306.patch.ceeb4f09855d@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306/commits/ceeb4f09855d4dcd58be6d90875ac2267c11215b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydocket/default.nix       | 46 +++++++++++++------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index 0bbd557b70de..256562709b55 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -2,17 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytestCheckHook,
 
   # build-system
   hatch-vcs,
   hatchling,
 
   # dependencies
+  burner-redis,
   cloudpickle,
-  fakeredis,
+  cronsim,
   opentelemetry-api,
-  opentelemetry-exporter-prometheus,
-  opentelemetry-instrumentation,
+  opentelemetry-sdk,
   prometheus-client,
   py-key-value-aio,
   python-json-logger,
@@ -20,18 +21,25 @@
   rich,
   typer,
   typing-extensions,
+  uncalled-for,
+
+  docker,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-timeout,
+  pytest-xdist,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pydocket";
-  version = "0.17.1";
+  version = "0.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "docket";
     tag = finalAttrs.version;
-    hash = "sha256-p3FqIHulsBxI7oyiahEruARXBuA2QAYdQeVh83OFHbg=";
+    hash = "sha256-QCx1tpiMkyIveay3OwnjcTRb8pTJNcTjOyor59oYHqQ=";
   };
 
   build-system = [
@@ -39,17 +47,11 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "fakeredis"
-    "opentelemetry-exporter-prometheus"
-    "opentelemetry-instrumentation"
-  ];
   dependencies = [
+    burner-redis
     cloudpickle
-    fakeredis
+    cronsim
     opentelemetry-api
-    opentelemetry-exporter-prometheus
-    opentelemetry-instrumentation
     prometheus-client
     py-key-value-aio
     python-json-logger
@@ -57,15 +59,31 @@ buildPythonPackage (finalAttrs: {
     rich
     typer
     typing-extensions
+    uncalled-for
   ]
-  ++ fakeredis.optional-dependencies.lua
   ++ py-key-value-aio.optional-dependencies.memory
   ++ py-key-value-aio.optional-dependencies.redis;
 
+  optional-dependencies = {
+    metrics = [
+      opentelemetry-sdk
+    ];
+  };
+
   pythonImportsCheck = [ "docket" ];
 
   # All tests require internet access
   doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    docker
+    opentelemetry-sdk
+    pytest-asyncio
+    pytest-cov
+    pytest-timeout
+    pytest-xdist
+  ];
 
   meta = {
     description = "Distributed background task system for Python";
