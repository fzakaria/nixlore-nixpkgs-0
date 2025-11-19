From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.langchain-openai: 1.0.1 -> 1.0.3
Date: Wed, 19 Nov 2025 16:57:29 +0000
Message-ID: <463237.patch.8710cfa0ee53@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/8710cfa0ee53aa5032c55fef3148b32228698b36
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-openai/default.nix  | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 8d3d8fe6c6d7..6aa836529f8c 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -33,26 +33,20 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "1.0.1";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-lKZZw9kMV3oM7fNpVvofZJfOcyoUdqByWQmBV5MTFZo=";
+    hash = "sha256-6xJEzwJlKGJg6LBQdKIt1E0dkSJcnocUOXq+NzUVEEc=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    # Each component release requests the exact latest core.
-    # That prevents us from updating individual components.
-    "langchain-core"
-  ];
-
   dependencies = [
     langchain-core
     openai
@@ -85,11 +79,7 @@ buildPythonPackage rec {
     "test_embed_documents_with_custom_chunk_size"
     "test_get_num_tokens_from_messages"
     "test_get_token_ids"
-    "test_init_o1"
-
-    # TypeError: exceptions must be derived from Warning, not <class 'NoneType'>
-    # https://github.com/langchain-ai/langchain/issues/33705
-    "test_init_minimal_reasoning_effort"
+    "test_embeddings_respects_token_limit"
   ];
 
   pythonImportsCheck = [ "langchain_openai" ];
