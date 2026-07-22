From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-ai-slim: allow nixpkgs-update to commit update
Date: Wed, 22 Jul 2026 22:29:04 +0000
Message-ID: <544708.patch.c2a681da35a0@nixpkgs.nixlore.dev>
In-Reply-To: <544708@nixpkgs.nixlore.dev>
References: <544708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544708/commits/c2a681da35a0b1b790f6d1a7c3fbee75cff209d7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs-update is unhappy if it can't commit anything.
---
 pkgs/development/python-modules/pydantic-ai-slim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index 882fdcfb150c..d43cee69d44b 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     text = ''
       nix-update --build --commit python3Packages.genai-prices
       nix-update --build --commit python3Packages.pydantic-graph
-      nix-update --build --commit python3Packages.pydantic-ai-slim
+      nix-update --build python3Packages.pydantic-ai-slim
     '';
   });
 
