From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] python3Packages.llama-index-core: fix dependencies
Date: Thu, 17 Sep 2026 21:42:44 +0000
Message-ID: <564353.patch.04b13f1267d5@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/04b13f1267d52288a7e778710e32aae35a52005e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-core/default.nix              | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 555b7b9d1967..cc0a0de38ada 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -11,29 +11,32 @@
   filetype,
   fsspec,
   hatchling,
-  jsonpath-ng,
+  httpx,
   llama-index-workflows,
   nest-asyncio,
   networkx,
-  nltk-data,
   nltk,
+  nltk-data,
   numpy,
   openai,
-  pandas,
   pillow,
+  platformdirs,
+  pydantic,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pyvis,
   pyyaml,
   requests,
-  spacy,
+  setuptools,
   sqlalchemy,
   tenacity,
-  tinytag,
   tiktoken,
+  tinytag,
+  tqdm,
   tree-sitter,
+  typing-extensions,
   typing-inspect,
+  wrapt,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -64,11 +67,6 @@ buildPythonPackage (finalAttrs: {
     cp -r ${nltk-data.punkt}/tokenizers/punkt/* llama_index/core/_static/nltk_cache/tokenizers/punkt/
   '';
 
-  pythonRelaxDeps = [
-    "setuptools"
-    "tenacity"
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -80,27 +78,31 @@ buildPythonPackage (finalAttrs: {
     dirtyjson
     filetype
     fsspec
-    jsonpath-ng
+    httpx
     llama-index-workflows
     nest-asyncio
     networkx
     nltk
     numpy
-    openai
-    pandas
     pillow
-    pyvis
+    platformdirs
+    pydantic
     pyyaml
     requests
-    spacy
+    setuptools
     sqlalchemy
     tenacity
-    tinytag
     tiktoken
+    tinytag
+    tqdm
+    typing-extensions
     typing-inspect
-  ];
+    wrapt
+  ]
+  ++ sqlalchemy.optional-dependencies.asyncio;
 
   nativeCheckInputs = [
+    openai
     tree-sitter
     pytest-asyncio
     pytest-mock
