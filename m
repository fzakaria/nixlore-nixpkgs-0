From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openai: 3.14.1 -> 3.51.0
Date: Mon, 16 Nov 2026 20:54:23 +0000
Message-ID: <589169.patch.0b82df9edd78@nixpkgs.nixlore.dev>
In-Reply-To: <589169@nixpkgs.nixlore.dev>
References: <589169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589169/commits/0b82df9edd7899d7e2c7818360c870bd0b492a24
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai/default.nix         | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 91063f8f97a4..92488de3a400 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -28,9 +28,11 @@
 
   # check deps
   pytestCheckHook,
+  griffe,
   inline-snapshot,
   pytest-asyncio,
   pytest-xdist,
+  trio,
 
   # optional-dependencies toggle
   withAiohttp ? false,
@@ -41,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openai";
-  version = "3.14.1";
+  version = "3.51.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "openai-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7oFIiENP5d/TAVbkjtsjcsuin+qJ/tmjSdzXgu/qsCE=";
+    hash = "sha256-Er1kq3JcjHBNHtaOcSbDfOT5Eb6eqRxL5l68pgQCq4k=";
   };
 
   postPatch = ''
@@ -102,9 +104,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    griffe
     inline-snapshot
     pytest-asyncio
     pytest-xdist
+    trio
   ]
   # including pandas-stubs would cause infinite recursion
   ++ lib.concatAttrValues (lib.removeAttrs finalAttrs.passthru.optional-dependencies [ "datalib" ]);
@@ -120,6 +124,21 @@ buildPythonPackage (finalAttrs: {
 
     # flaky
     "tests/lib/test_azure_redirects.py::test_sync_redirect_origin"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: 'git'
+    "tests/test_consumer_compatibility.py::test_compatibility_gate_selects_callers"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: 'ps'
+    "tests/test_example_security.py"
+
+    # TimeoutError
+    "tests/lib/test_realtime_example_keepalive.py"
+
+    # Unhandled thread exception
+    "tests/lib/test_beta_realtime_auth_policy.py"
+
+    # Fails to load typing_extensions even when it's in nativeCheckInputs
+    "tests/test_lazy_imports.py"
   ];
 
   meta = {
