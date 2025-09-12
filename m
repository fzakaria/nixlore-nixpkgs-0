From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python313Packages.llama-index-embeddings-ollama: 0.7.0 -> 0.8.3
Date: Fri, 12 Sep 2025 19:03:08 +0000
Message-ID: <442443.patch.648f9731c882@nixpkgs.nixlore.dev>
In-Reply-To: <442443@nixpkgs.nixlore.dev>
References: <442443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442443/commits/648f9731c8827604a60dd160eae0ede33d07d5a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-embeddings-ollama/default.nix             | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix b/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
index e912fba6adca..ec251d79a2de 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
@@ -2,15 +2,16 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  hatchling,
   llama-index-core,
   ollama,
-  hatchling,
+  pytest-asyncio,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "llama-index-embeddings-ollama";
-  version = "0.7.0";
+  version = "0.8.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -18,7 +19,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "llama_index_embeddings_ollama";
     inherit version;
-    hash = "sha256-StV3rCFInL4oi/YEytu9s1a9rx9qdC7MG6uN855pOvQ=";
+    hash = "sha256-yLPQqGDvc/FD0eYy1/iE9BuZqmXDqopvipL2Jj0Q7xU=";
   };
 
   pythonRelaxDeps = [ "ollama" ];
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   dependencies = [
     llama-index-core
     ollama
+    pytest-asyncio
   ];
 
   # Tests are only available in the mono repo
