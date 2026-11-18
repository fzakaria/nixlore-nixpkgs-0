From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/41] python3Packages.langchain-azure-dynamic-sessions: migrate to finalAttrs
Date: Wed, 18 Nov 2026 23:30:31 +0000
Message-ID: <590152.patch.2f8f758b7910@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/2f8f758b7910f4c29b193f6c7e367d3811a8dcd6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-azure-dynamic-sessions/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
index 77a07af63eca..6189847b70c8 100644
--- a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
+++ b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
@@ -29,7 +29,7 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langchain-azure-dynamic-sessions";
   version = "1.0.4";
   pyproject = true;
@@ -37,11 +37,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-azure";
-    tag = "libs/azure-dynamic-sessions/v${version}";
+    tag = "libs/azure-dynamic-sessions/v${finalAttrs.version}";
     hash = "sha256-kxj1LotC3MgdWHuOpWHNJvjuCvd/nyLDvmgvm42aA/k=";
   };
 
-  sourceRoot = "${src.name}/libs/azure-dynamic-sessions";
+  sourceRoot = "${finalAttrs.src.name}/libs/azure-dynamic-sessions";
 
   postPatch = ''
     sed -i -E 's/"uv_build[^"]*"/"uv_build"/' pyproject.toml
@@ -88,11 +88,11 @@ buildPythonPackage rec {
   meta = {
     description = "Integration package connecting Azure Container Apps dynamic sessions and LangChain";
     homepage = "https://github.com/langchain-ai/langchain-azure/tree/main/libs/azure-dynamic-sessions";
-    changelog = "https://github.com/langchain-ai/langchain-azure/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain-azure/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium
       sarahec
     ];
   };
-}
+})
