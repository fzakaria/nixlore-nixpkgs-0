From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fnllm: fix build
Date: Mon, 17 Aug 2026 10:11:56 +0000
Message-ID: <553599.patch.09f6ab3fad8e@nixpkgs.nixlore.dev>
In-Reply-To: <553599@nixpkgs.nixlore.dev>
References: <553599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553599/commits/09f6ab3fad8e2d91e412425e3c830ca5b1d4f0ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- cleanup
- add changelog to meta
---
 .../python-modules/fnllm/default.nix          | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/fnllm/default.nix b/pkgs/development/python-modules/fnllm/default.nix
index 94f182abc218..3d4ddba7fde9 100644
--- a/pkgs/development/python-modules/fnllm/default.nix
+++ b/pkgs/development/python-modules/fnllm/default.nix
@@ -1,33 +1,23 @@
 {
   lib,
+  aiolimiter,
+  azure-identity,
+  azure-storage-blob,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
-
-  # build-system
   hatchling,
-  uv-dynamic-versioning,
-
-  # dependencies
-  aiolimiter,
   httpx,
   json-repair,
-  pydantic,
-  tenacity,
-
-  # optional-dependencies
-  # azure
-  azure-identity,
-  azure-storage-blob,
-  # openai
   openai,
-  tiktoken,
-
-  # tests
   polyfactory,
+  pydantic,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  pythonAtLeast,
+  tenacity,
+  tiktoken,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -90,7 +80,7 @@ buildPythonPackage (finalAttrs: {
     "test_handles_common_errors"
     "test_children"
   ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
+  ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError: There is no current event loop in thread 'MainThread'
     "test_call_batch_raises_if_response_length_mismatch"
   ];
@@ -98,6 +88,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Function-based LLM protocol and wrapper";
     homepage = "https://github.com/microsoft/essex-toolkit/tree/main/python/fnllm";
+    changelog = "https://github.com/microsoft/essex-toolkit/blob/fnllm-v${finalAttrs.version}/python/fnllm/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
