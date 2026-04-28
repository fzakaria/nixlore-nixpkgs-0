From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.langchain-perplexity: migrate to finalAttrs
Date: Tue, 28 Apr 2026 20:17:01 +0000
Message-ID: <514534.patch.a85cee2e313e@nixpkgs.nixlore.dev>
In-Reply-To: <514534@nixpkgs.nixlore.dev>
References: <514534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514534/commits/a85cee2e313ebcb63bb3970297de607f5fb12b64
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-perplexity/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-perplexity/default.nix b/pkgs/development/python-modules/langchain-perplexity/default.nix
index 00c410464b0a..15f1c51a091d 100644
--- a/pkgs/development/python-modules/langchain-perplexity/default.nix
+++ b/pkgs/development/python-modules/langchain-perplexity/default.nix
@@ -21,7 +21,7 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langchain-perplexity";
   version = "1.1.0";
   pyproject = true;
@@ -29,11 +29,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
-    tag = "langchain-perplexity==${version}";
+    tag = "langchain-perplexity==${finalAttrs.version}";
     hash = "sha256-bm7sIa62CIvsYNDdaN+XZKpRnCv5bg9kPZ1Ym8utFcM=";
   };
 
-  sourceRoot = "${src.name}/libs/partners/perplexity";
+  sourceRoot = "${finalAttrs.src.name}/libs/partners/perplexity";
 
   build-system = [ hatchling ];
 
@@ -69,7 +69,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/langchain-ai/langchain-perplexity/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain-perplexity/releases/tag/${finalAttrs.src.tag}";
     description = "Build LangChain applications with Perplexity";
     homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/perplexity";
     license = lib.licenses.mit;
@@ -77,4 +77,4 @@ buildPythonPackage rec {
       sarahec
     ];
   };
-}
+})
