From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python3Packages.llama-index: update dependencies
Date: Fri, 13 Mar 2026 19:03:23 +0000
Message-ID: <499644.patch.06fa16ce5dbb@nixpkgs.nixlore.dev>
In-Reply-To: <499644@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644/commits/06fa16ce5dbb34eedaad3860ea0cc447216b8bc9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index/default.nix      | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index c0c36f235dd0..89dc79fcbc18 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -4,12 +4,8 @@
   llama-index-cli,
   llama-index-core,
   llama-index-embeddings-openai,
-  llama-index-indices-managed-llama-cloud,
-  llama-index-legacy,
   llama-index-llms-openai,
-  llama-index-multi-modal-llms-openai,
-  llama-index-readers-file,
-  llama-index-readers-llama-parse,
+  nltk,
 }:
 
 buildPythonPackage {
@@ -21,21 +17,14 @@ buildPythonPackage {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "llama-index-core"
-    "llama-index-multi-modal-llms-openai"
-  ];
+  pythonRelaxDeps = [ "llama-index-core" ];
 
   dependencies = [
     llama-index-cli
     llama-index-core
     llama-index-embeddings-openai
-    llama-index-indices-managed-llama-cloud
-    llama-index-legacy
     llama-index-llms-openai
-    llama-index-multi-modal-llms-openai
-    llama-index-readers-file
-    llama-index-readers-llama-parse
+    nltk
   ];
 
   pythonImportsCheck = [ "llama_index" ];
