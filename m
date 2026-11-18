From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/41] python3Packages.langchain-community: migrate to finalAttrs
Date: Wed, 18 Nov 2026 23:30:32 +0000
Message-ID: <590152.patch.b46fbe03e381@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/b46fbe03e38135456943ec67eddebdf623cfa6a6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-community/default.nix     | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 491ed2163719..4f1ed714bb17 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -38,7 +38,7 @@
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langchain-community";
   version = "0.4.2";
   pyproject = true;
@@ -46,11 +46,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-community";
-    tag = "libs/community/v${version}";
+    tag = "libs/community/v${finalAttrs.version}";
     hash = "sha256-I9xULsg+tlXM3Brh6Xa5xvFENx8zn4FRZ1/evNEh8UY=";
   };
 
-  sourceRoot = "${src.name}/libs/community";
+  sourceRoot = "${finalAttrs.src.name}/libs/community";
 
   build-system = [ hatchling ];
 
@@ -130,11 +130,11 @@ buildPythonPackage rec {
   meta = {
     description = "Community contributed LangChain integrations";
     homepage = "https://github.com/langchain-ai/langchain-community";
-    changelog = "https://github.com/langchain-ai/langchain-community/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain-community/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium
       sarahec
     ];
   };
-}
+})
