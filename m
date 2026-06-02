From: "OttNorml" <2350859+ottnorml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] semgrep: sort inputs, dependencies, and tests
Date: Tue, 02 Jun 2026 21:25:38 +0000
Message-ID: <527300.patch.33e0aef37813@nixpkgs.nixlore.dev>
In-Reply-To: <527300@nixpkgs.nixlore.dev>
References: <527300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527300/commits/33e0aef37813b7f2e7a5b095031128fc1007d19f
X-GitHub-Login: ottnorml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Group runtime and check inputs, and sort dependency and test-related lists to make future updates easier to review.
---
 .../python-modules/semgrep/default.nix        | 70 ++++++++++---------
 .../python-modules/semgrep/semgrep-core.nix   |  3 +-
 2 files changed, 39 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 7b5adc161094..0b4f5d0c8382 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -1,34 +1,31 @@
 {
   lib,
+  buildPythonPackage,
   callPackage,
   fetchFromGitHub,
   semgrep-core,
-  buildPythonPackage,
 
-  pytestCheckHook,
+  # check tools
   git,
+  pytestCheckHook,
 
-  # python packages
+  # python runtime dependencies
   attrs,
   boltons,
   click,
   click-option-group,
   colorama,
   defusedxml,
-  flaky,
   glom,
   jsonschema,
+  mcp,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
   opentelemetry-instrumentation-requests,
   opentelemetry-instrumentation-threading,
   opentelemetry-sdk,
-  mcp,
   packaging,
   peewee,
-  pytest-freezegun,
-  pytest-mock,
-  pytest-snapshot,
   python-lsp-jsonrpc,
   requests,
   rich,
@@ -36,10 +33,16 @@
   semantic-version,
   tomli,
   tqdm,
-  types-freezegun,
   typing-extensions,
   urllib3,
   wcmatch,
+
+  # python check dependencies
+  flaky,
+  pytest-freezegun,
+  pytest-mock,
+  pytest-snapshot,
+  types-freezegun,
 }:
 
 # testing locally post build:
@@ -89,30 +92,30 @@ buildPythonPackage rec {
   dependencies = [
     attrs
     boltons
-    colorama
     click
     click-option-group
+    colorama
+    defusedxml
     glom
-    requests
-    rich
-    ruamel-yaml
-    semantic-version
-    tqdm
-    packaging
     jsonschema
-    wcmatch
     mcp
-    peewee
-    defusedxml
-    urllib3
-    typing-extensions
-    python-lsp-jsonrpc
-    tomli
     opentelemetry-api
-    opentelemetry-sdk
     opentelemetry-exporter-otlp-proto-http
     opentelemetry-instrumentation-requests
     opentelemetry-instrumentation-threading
+    opentelemetry-sdk
+    packaging
+    peewee
+    python-lsp-jsonrpc
+    requests
+    rich
+    ruamel-yaml
+    semantic-version
+    tomli
+    tqdm
+    typing-extensions
+    urllib3
+    wcmatch
   ];
 
   doCheck = true;
@@ -120,31 +123,32 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     git
     pytestCheckHook
+
     flaky
-    pytest-snapshot
-    pytest-mock
     pytest-freezegun
+    pytest-mock
+    pytest-snapshot
     types-freezegun
   ];
 
   disabledTestPaths = [
     "tests/default/e2e"
-    "tests/default/e2e-pysemgrep"
     "tests/default/e2e-other"
+    "tests/default/e2e-pysemgrep"
     "tests/default/mcp"
   ];
 
   disabledTests = [
-    # requires networking
-    "test_send"
+    # requires .git directory
+    "clean_project_url"
+    # doesn't start flaky plugin correctly
+    "test_debug_performance"
     # requires networking
     "test_parse_exclude_rules_auto"
+    # requires networking
+    "test_send"
     # many child tests require networking to download files
     "TestConfigLoaderForProducts"
-    # doesn't start flaky plugin correctly
-    "test_debug_performance"
-    # requires .git directory
-    "clean_project_url"
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/semgrep/semgrep-core.nix b/pkgs/development/python-modules/semgrep/semgrep-core.nix
index 97012ad1912e..b71eecfdcbe4 100644
--- a/pkgs/development/python-modules/semgrep/semgrep-core.nix
+++ b/pkgs/development/python-modules/semgrep/semgrep-core.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchPypi,
-  unzip,
+
   autoPatchelfHook,
+  unzip,
 }:
 
 let
