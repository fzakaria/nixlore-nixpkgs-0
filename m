From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] python3Packages.langchain-openai: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:16 +0000
Message-ID: <590152.patch.8c74855b9ebc@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/8c74855b9ebc3ddf8d2582f678e728abc8ed68e0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-openai/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 0483fe9f44a5..b1f39e40edf8 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -48,7 +48,10 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   # The python3Packages.openai update has to go through staging, so be open to newer versions
-  pythonRelaxDeps = [ "openai" ];
+  pythonRelaxDeps = [
+    "langchain-core"
+    "openai"
+  ];
 
   dependencies = [
     langchain-core
