From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.langchain-google-genai: migrate to finalAttrs
Date: Fri, 06 Mar 2026 05:23:03 +0000
Message-ID: <497099.patch.e89680a39422@nixpkgs.nixlore.dev>
In-Reply-To: <497099@nixpkgs.nixlore.dev>
References: <497099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497099/commits/e89680a39422f05c5a6901bd8edf184e6f0ba5de
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index b15581788231..c8f240af4b32 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -27,7 +27,7 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langchain-google-genai";
   version = "4.2.1";
   pyproject = true;
@@ -35,11 +35,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-google";
-    tag = "libs/genai/v${version}";
+    tag = "libs/genai/v${finalAttrs.version}";
     hash = "sha256-aNmYj5eOWDgHYlSLElwQXQByQg8gHqiybM19JQlkluk=";
   };
 
-  sourceRoot = "${src.name}/libs/genai";
+  sourceRoot = "${finalAttrs.src.name}/libs/genai";
 
   build-system = [ hatchling ];
 
@@ -86,7 +86,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/langchain-ai/langchain-google/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain-google/releases/tag/${finalAttrs.src.tag}";
     description = "LangChain integrations for Google Gemini";
     homepage = "https://github.com/langchain-ai/langchain-google/tree/main/libs/genai";
     license = lib.licenses.mit;
@@ -95,4 +95,4 @@ buildPythonPackage rec {
       sarahec
     ];
   };
-}
+})
