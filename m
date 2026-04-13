From: "tgys" <tgys@teiyg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 1.3.5 -> 2.7.4
Date: Mon, 13 Apr 2026 15:49:51 +0000
Message-ID: <509611.patch.446ec4c96639@nixpkgs.nixlore.dev>
In-Reply-To: <509611@nixpkgs.nixlore.dev>
References: <509611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509611/commits/446ec4c9663942956842a579e82f345d6f384ca2
X-GitHub-Login: tgys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update mistral-vibe and related dependencies:
- mistralai: 1.10.1 -> 2.3.2
- textual: 7.3.0 -> 8.2.3
- opentelemetry-api: 1.34.0 -> 1.39.0
- opentelemetry-instrumentation: 0.55b0 -> 0.60b1
---
 pkgs/by-name/mi/mistral-vibe/package.nix             | 10 ++++++++--
 .../development/python-modules/mistralai/default.nix | 12 ++++++++++++
 .../python-modules/opentelemetry-api/default.nix     |  4 ++--
 .../opentelemetry-instrumentation/default.nix        |  4 ++--
 pkgs/development/python-modules/textual/default.nix  | 12 +++++-------
 5 files changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 106771c98c97..5cc5f74dac65 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -28,14 +28,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.7.3";
+  version = "2.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XRBrBd7X8HewrUJ7K8wQMcVJz3ITPKzyKpyCi7detsE=";
+    hash = "sha256-SPn6YaGmEt2r9Fm3Eagubqw0Q2U5bSvNUY1qo2XfVlE=";
   };
 
   build-system = with python3Packages; [
@@ -48,11 +48,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "agent-client-protocol"
     "cryptography"
     "gitpython"
+    "mcp"
     "mistralai"
+    "opentelemetry-api"
     "opentelemetry-exporter-otlp-proto-http"
     "opentelemetry-sdk"
     "opentelemetry-semantic-conventions"
+    "pydantic"
     "pydantic-settings"
+    "rich"
+    "textual"
+    "watchfiles"
     "zstandard"
   ];
   dependencies = with python3Packages; [
diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index da0f242ec1fe..18b1765af0b3 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -22,6 +22,7 @@
   mcp,
   google-auth,
   requests,
+  websockets,
 
   # tests
   opentelemetry-sdk,
@@ -72,6 +73,9 @@ buildPythonPackage (finalAttrs: {
       google-auth
       requests
     ];
+    realtime = [
+      websockets
+    ];
   };
 
   pythonImportsCheck = [ "mistralai" ];
@@ -88,6 +92,14 @@ buildPythonPackage (finalAttrs: {
     "TestOtelTracing"
   ];
 
+  disabledTestPaths = [
+    # Require GCP credentials
+    "tests/test_gcp_integration.py"
+    "tests/test_gcp_v2_parity.py"
+    # Extra tests require additional dependencies (mcp, etc.)
+    "src/mistralai/extra/tests"
+  ];
+
   meta = {
     description = "Python client library for Mistral AI platform";
     homepage = "https://github.com/mistralai/client-python";
diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index eb4afad2436f..8ce6d4f03e07 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentelemetry-api";
-    version = "1.34.0";
+    version = "1.39.0";
     pyproject = true;
 
     # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
@@ -22,7 +22,7 @@ let
       owner = "open-telemetry";
       repo = "opentelemetry-python";
       tag = "v${version}";
-      hash = "sha256-fAXcS2VyDMk+UDW3ru5ZvwzXjydsY1uFcT2GvZuiGWw=";
+      hash = "sha256-JimYrjqXRCaFC4ki4Q8tUCQg0S11S/W16JMtXk0sVKU=";
     };
 
     sourceRoot = "${src.name}/opentelemetry-api";
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 80c5e8536de1..2c341ecfd026 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "opentelemetry-instrumentation";
-  version = "0.55b0";
+  version = "0.60b1";
   pyproject = true;
 
   # To avoid breakage, every package in opentelemetry-python-contrib must inherit this version, src, and meta
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${version}";
-    hash = "sha256-UM9ezCh3TVwyj257O0rvTCIgfrddobWcVIgJmBUj/Vo=";
+    hash = "sha256-/xTv/JovC8IVZz14ygnEL5vg/W8xR4Ie78hTi+gG58M=";
   };
 
   sourceRoot = "${src.name}/opentelemetry-instrumentation";
diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 27eed625fc07..e9f7777ab01f 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -8,23 +8,22 @@
 
   # dependencies
   markdown-it-py,
+  mdit-py-plugins,
   platformdirs,
+  pygments,
   rich,
   typing-extensions,
-  mdit-py-plugins,
 
   # optional-dependencies
   tree-sitter,
-  tree-sitter-c-sharp,
   tree-sitter-html,
   tree-sitter-javascript,
-  tree-sitter-make,
+  tree-sitter-json,
   tree-sitter-markdown,
   tree-sitter-python,
   tree-sitter-rust,
   tree-sitter-sql,
   tree-sitter-yaml,
-  tree-sitter-zeek,
 
   # tests
   jinja2,
@@ -56,6 +55,7 @@ buildPythonPackage rec {
     markdown-it-py
     mdit-py-plugins
     platformdirs
+    pygments
     rich
     typing-extensions
   ]
@@ -65,16 +65,14 @@ buildPythonPackage rec {
   optional-dependencies = {
     syntax = [
       tree-sitter
-      tree-sitter-c-sharp
       tree-sitter-html
       tree-sitter-javascript
-      tree-sitter-make
+      tree-sitter-json
       tree-sitter-markdown
       tree-sitter-python
       tree-sitter-rust
       tree-sitter-sql
       tree-sitter-yaml
-      tree-sitter-zeek
     ];
   };
 
