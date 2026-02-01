From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.fnllm: cleanup
Date: Sun, 01 Feb 2026 10:33:32 +0000
Message-ID: <485890.patch.ddfdf9d2009e@nixpkgs.nixlore.dev>
In-Reply-To: <485890@nixpkgs.nixlore.dev>
References: <485890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485890/commits/ddfdf9d2009edf78784faa4e0c107460bf6677f5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fnllm/default.nix          | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/fnllm/default.nix b/pkgs/development/python-modules/fnllm/default.nix
index df778008efef..46e88eb9f3a6 100644
--- a/pkgs/development/python-modules/fnllm/default.nix
+++ b/pkgs/development/python-modules/fnllm/default.nix
@@ -1,34 +1,41 @@
 {
   lib,
-  aiolimiter,
-  azure-identity,
-  azure-storage-blob,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
   hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  aiolimiter,
   httpx,
   json-repair,
+  pydantic,
+  tenacity,
+
+  # optional-dependencies
+  # azure
+  azure-identity,
+  azure-storage-blob,
+  # openai
   openai,
+  tiktoken,
+
+  # tests
   polyfactory,
-  pydantic,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
-  tenacity,
-  tiktoken,
-  uv-dynamic-versioning,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fnllm";
   version = "0.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-gKdFBpNpG/CDLhKi1wQgZHv+o1pDy5HEqcteLzkXK1A=";
   };
 
@@ -62,7 +69,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "fnllm" ];
 
@@ -89,4 +96,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
