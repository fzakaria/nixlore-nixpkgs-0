From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.haystack-ai: migrate to finalAttrs
Date: Sat, 02 May 2026 16:41:52 +0000
Message-ID: <515908.patch.ed32ecc7baee@nixpkgs.nixlore.dev>
In-Reply-To: <515908@nixpkgs.nixlore.dev>
References: <515908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515908/commits/ed32ecc7baee2754c91bbe39c59d78ecfa7054df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/haystack-ai/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/haystack-ai/default.nix b/pkgs/development/python-modules/haystack-ai/default.nix
index 07252bc18662..912fcd90180f 100644
--- a/pkgs/development/python-modules/haystack-ai/default.nix
+++ b/pkgs/development/python-modules/haystack-ai/default.nix
@@ -89,7 +89,7 @@
   weaviate-client,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "haystack-ai";
   version = "2.22.0";
   pyproject = true;
@@ -97,13 +97,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "deepset-ai";
     repo = "haystack";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QqQTlyVUJU90lzMUe43Qd0WXXaxUi/53apvz/GlrsY0=";
   };
 
-  nativeBuildInputs = [
-    hatchling
-  ];
+  nativeBuildInputs = [ hatchling ];
 
   pythonRemoveDeps = [
     # We call it faiss, not faiss-cpu.
@@ -260,13 +258,16 @@ buildPythonPackage rec {
   meta = {
     description = "LLM orchestration framework to build customizable, production-ready LLM applications";
     longDescription = ''
-      LLM orchestration framework to build customizable, production-ready LLM applications. Connect components (models, vector DBs, file converters) to pipelines or agents that can interact with your data. With advanced retrieval methods, it's best suited for building RAG, question answering, semantic search or conversational agent chatbots
+      LLM orchestration framework to build customizable, production-ready LLM applications. Connect components
+      (models, vector DBs, file converters) to pipelines or agents that can interact with your data. With
+      advanced retrieval methods, it's best suited for building RAG, question answering, semantic search
+      or conversational agent chatbots
     '';
-    changelog = "https://github.com/deepset-ai/haystack/releases/tag/${src.tag}";
+    changelog = "https://github.com/deepset-ai/haystack/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/deepset-ai/haystack";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
     # https://github.com/deepset-ai/haystack/issues/5304
     broken = lib.versionAtLeast pydantic.version "2";
   };
-}
+})
