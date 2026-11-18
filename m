From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/41] python3Packages.langchain-anthropic: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:12 +0000
Message-ID: <590152.patch.679e5ffa31a7@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/679e5ffa31a7005ef6f3637aa1d7976b3f721ef3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-anthropic/default.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index d5bd2d7e4792..0940831611bb 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -39,7 +39,10 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   # Langchain always tracks the latest release of anthropic whether or not it's needed
-  pythonRelaxDeps = [ "anthropic" ];
+  pythonRelaxDeps = [
+    "anthropic"
+    "langchain-core"
+  ];
 
   dependencies = [
     anthropic
