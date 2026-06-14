From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] python3Packages.langchain-groq: migrate to finalAttrs
Date: Sun, 14 Jun 2026 22:27:44 +0000
Message-ID: <531801.patch.a2b642e994bd@nixpkgs.nixlore.dev>
In-Reply-To: <531801@nixpkgs.nixlore.dev>
References: <531801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531801/commits/a2b642e994bd16b6df3dbaaa70e0aff05592834e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-groq/default.nix         | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index d333d139dae2..8bbe83ebfd57 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -18,19 +18,20 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langchain-groq";
   version = "1.1.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
-    tag = "langchain-groq==${version}";
+    tag = "langchain-groq==${finalAttrs.version}";
     hash = "sha256-OS9i4o8UhEmRFgZEKB5owWx2hJuVBRV5XvQLCQnBi9g=";
   };
 
-  sourceRoot = "${src.name}/libs/partners/groq";
+  sourceRoot = "${finalAttrs.src.name}/libs/partners/groq";
 
   build-system = [ hatchling ];
 
@@ -71,7 +72,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/langchain-ai/langchain/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain/releases/tag/${finalAttrs.src.tag}";
     description = "Integration package connecting Groq and LangChain";
     homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/groq";
     license = lib.licenses.mit;
@@ -79,4 +80,4 @@ buildPythonPackage rec {
       sarahec
     ];
   };
-}
+})
