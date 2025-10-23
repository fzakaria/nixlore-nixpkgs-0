From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] python3Packages.langchain-fireworks: 0.3.0 -> 1.0.0
Date: Thu, 23 Oct 2025 21:30:23 +0000
Message-ID: <455030.patch.6c322b7a8e96@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030/commits/6c322b7a8e960a57454c0108d1357f853c08819b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-fireworks/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 3a614511e244..e30ec4de5018 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  pdm-backend,
+  hatchling,
 
   # dependencies
   aiohttp,
@@ -24,19 +24,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-fireworks";
-  version = "0.3.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${version}";
-    hash = "sha256-OZou323FAk2I4YuQV7sllbzDwFQWy/90FK3gIHnEBd0=";
+    hash = "sha256-JULxbSSSerM7HifVBRxkv5YgpP5jFdm3XzHIJbM8T1Y=";
   };
 
   sourceRoot = "${src.name}/libs/partners/fireworks";
 
-  build-system = [ pdm-backend ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -75,8 +75,8 @@ buildPythonPackage rec {
     description = "Build LangChain applications with Fireworks";
     homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/fireworks";
     license = lib.licenses.mit;
-    maintainers = [
-      lib.maintainers.sarahec
+    maintainers = with lib.maintainers; [
+      sarahec
     ];
   };
 }
