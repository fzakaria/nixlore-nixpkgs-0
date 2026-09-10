From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.leanclient: run the Lean-free tests
Date: Thu, 10 Sep 2026 19:42:02 +0000
Message-ID: <561984.patch.dda47b0d9826@nixpkgs.nixlore.dev>
In-Reply-To: <561984@nixpkgs.nixlore.dev>
References: <561984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561984/commits/dda47b0d98262ee89114cf51cc3c2c0163c31d16
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/unit and the two aio files that need no language server run
without a Lean toolchain, so enable them rather than skipping every
test. leanclient.aio joins pythonImportsCheck because __init__.py never
imports it, so a dependency used only there goes unchecked.
---
 .../python-modules/leanclient/default.nix     | 33 +++++++++++++++++--
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
index 9c858723dadb..bdfb882af0c7 100644
--- a/pkgs/development/python-modules/leanclient/default.nix
+++ b/pkgs/development/python-modules/leanclient/default.nix
@@ -11,6 +11,10 @@
   psutil,
   tqdm,
   watchfiles,
+
+  # tests
+  pytestCheckHook,
+  pytest-timeout,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,10 +38,33 @@ buildPythonPackage (finalAttrs: {
     watchfiles
   ];
 
-  # Tests require a real Lean toolchain
-  doCheck = false;
+  # pytest-timeout enforces upstream's `timeout = 300`, which matters because
+  # the aio tests spawn subprocesses that could otherwise hang a builder.
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+  ];
+
+  # tests/integration and tests/benchmark drive a real Lean project; these do not.
+  enabledTestPaths = [
+    "tests/unit"
+    "tests/aio/test_convert.py"
+    "tests/aio/test_fake_server.py"
+  ];
 
-  pythonImportsCheck = [ "leanclient" ];
+  # These four take the test_project_dir fixture, which runs elan and builds
+  # Mathlib. Nothing else in the enabled paths needs a Lean toolchain.
+  disabledTests = [
+    "test_initial_build"
+    "test_get_env_as_dict"
+    "test_get_env_as_string"
+    "test_needs_mathlib_cache_get_real_project"
+  ];
+
+  pythonImportsCheck = [
+    "leanclient"
+    "leanclient.aio"
+  ];
 
   meta = {
     description = "Python client for the Lean theorem prover LSP";
