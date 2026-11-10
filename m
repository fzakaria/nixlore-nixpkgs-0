From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nemo-relay: 0.7.3 -> 0.11.1
Date: Tue, 10 Nov 2026 14:14:07 +0000
Message-ID: <586110.patch.6060838b1afd@nixpkgs.nixlore.dev>
In-Reply-To: <586110@nixpkgs.nixlore.dev>
References: <586110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586110/commits/6060838b1afda0e2324e2685fd6d43426a4e51fe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nemo-relay/compare/0.7.3...0.11.1

Changelog: https://github.com/NVIDIA/NeMo-Relay/releases/tag/0.11.1
---
 .../python-modules/nemo-relay/default.nix     | 57 +++++++++++++++----
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index 5ff99cb54e2d..abf278847817 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -1,45 +1,55 @@
 {
   lib,
+  aws-lc,
   buildPythonPackage,
   fetchFromGitHub,
+  pkg-config,
   rustPlatform,
+  zstd,
 
   # optional-dependencies
   # langchain:
   langchain,
+  langchain-anthropic,
   langchain-core,
   langgraph,
   langgraph-checkpoint,
+  langgraph-sdk,
   langsmith,
+  pydantic,
   # deepagents:
-  langchain-anthropic,
+  cryptography,
+  pyasn1,
   # langchain-nvidia:
   aiohttp,
+  idna,
+  multidict,
+  # google-adk:
+  typing-extensions,
 
   # tests
   cacert,
+  grpcio,
   opentelemetry-proto,
-  pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "nemo-relay";
-  version = "0.7.3";
+  version = "0.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nemo-relay";
     tag = finalAttrs.version;
-    hash = "sha256-g7xHQOcccuyHIBiVY5GQHpd1vk99RMwuw923OR4+x3E=";
+    hash = "sha256-BwoeCwHbvVNtx4fkR1uIRh95T63UBMbvrJtiE6+/BWY=";
   };
 
   postPatch = ''
     substituteInPlace Cargo.toml \
-      --replace-fail '"0.7.0"' '"${finalAttrs.version}"'
+      --replace-fail '"0.11.0"' '"${finalAttrs.version}"'
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -48,39 +58,56 @@ buildPythonPackage (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-Re/R/0aSxFNNG9jnbSg+3D0OhQV1mPyxmIJT7ExFaP0=";
+    hash = "sha256-xjImAQmLLOzSuO0LMRnoIZ5SoYMv7WBFSkJxgL+AOX4=";
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
   optional-dependencies = {
     cli = [
       # no-op, placeholder for platform specific wheels
     ];
     langchain = [
       langchain
+      langchain-anthropic
       langchain-core
       langgraph
       langgraph-checkpoint
+      langgraph-sdk
       langsmith
+      pydantic
     ];
     langgraph = [
       langgraph
     ]
     ++ finalAttrs.passthru.optional-dependencies.langchain;
     deepagents = [
+      cryptography
       # deepagents # not packaged
       langchain-anthropic
+      pyasn1
     ]
     ++ finalAttrs.passthru.optional-dependencies.langgraph;
     langchain-nvidia = [
-      # langchain-nvidia-ai-endpoints # not packaged
       aiohttp
+      idna
+      # langchain-nvidia-ai-endpoints # not packaged
+      multidict
     ]
     ++ finalAttrs.passthru.optional-dependencies.langchain;
+    google-adk = [
+      # google-adk # not packaged
+      typing-extensions
+    ];
   };
 
   preCheck = ''
@@ -88,12 +115,10 @@ buildPythonPackage (finalAttrs: {
   '';
 
   nativeCheckInputs = [
-    cacert
+    grpcio
     opentelemetry-proto
-    pydantic
     pytest-asyncio
     pytestCheckHook
-    typing-extensions
   ]
   ++ finalAttrs.passthru.optional-dependencies.langchain;
 
@@ -103,6 +128,16 @@ buildPythonPackage (finalAttrs: {
     # wants to call cargo
     "python/tests/test_dynamic_plugin_host.py::test_worker_activation_executes_and_releases_callbacks"
     "python/tests/test_dynamic_plugin_host.py::test_worker_activation_finalizer_never_waits_on_python_thread"
+    # nemo_relay_plugin is not packaged
+    "python/tests/plugin/"
+    # re-execs python without PYTHONPATH
+    "python/tests/test_observability_type_contracts.py"
+    "python/tests/test_public_type_contracts.py"
+    # requires some test fixtures to be set up
+    "python/tests/test_dynamic_plugin_host.py"
+    # failed to build the OTLP exporter: tls.certificate/client_certificate/private_key: invalid TLS trust or client identity
+    "python/tests/test_observability_plugin.py"
+    "python/tests/test_types.py"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..8bd5e3b6d6a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12075,7 +12075,9 @@ self: super: with self; {
 
   nebula3-python = callPackage ../development/python-modules/nebula3-python { };
 
-  nemo-relay = callPackage ../development/python-modules/nemo-relay { };
+  nemo-relay = callPackage ../development/python-modules/nemo-relay {
+    inherit (pkgs) zstd;
+  };
 
   nemosis = callPackage ../development/python-modules/nemosis { };
 
