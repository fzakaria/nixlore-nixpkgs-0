From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langchain-mongodb: apply finalAttrs fix
Date: Sat, 10 Jan 2026 21:56:52 +0000
Message-ID: <478833.patch.73743b2b7a52@nixpkgs.nixlore.dev>
In-Reply-To: <478833@nixpkgs.nixlore.dev>
References: <478833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478833/commits/73743b2b7a52e9669c265ef0d4f5fc3f20e27075
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-mongodb/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index e47503549425..36b83a96122b 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -33,7 +33,7 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langchain-mongodb";
   version = "0.9.0";
   pyproject = true;
@@ -41,11 +41,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
-    tag = "libs/langchain-mongodb/v${version}";
+    tag = "libs/langchain-mongodb/v${finalAttrs.version}";
     hash = "sha256-g2FEowzGvP7a/zx/qn8EUxj5s6j/miMlzkRJEE64G0k=";
   };
 
-  sourceRoot = "${src.name}/libs/langchain-mongodb";
+  sourceRoot = "${finalAttrs.src.name}/libs/langchain-mongodb";
 
   build-system = [ hatchling ];
 
@@ -104,7 +104,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/langchain-ai/langchain-mongodb/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain-mongodb/releases/tag/${finalAttrs.src.tag}";
     description = "Integration package connecting MongoDB and LangChain";
     homepage = "https://github.com/langchain-ai/langchain-mongodb";
     license = lib.licenses.mit;
@@ -113,4 +113,4 @@ buildPythonPackage rec {
       sarahec
     ];
   };
-}
+})
