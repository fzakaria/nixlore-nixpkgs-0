From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.cohere: 5.16.2 -> 5.17.0
Date: Sun, 10 Aug 2025 19:09:09 +0000
Message-ID: <432596.patch.01c4d563f153@nixpkgs.nixlore.dev>
In-Reply-To: <432596@nixpkgs.nixlore.dev>
References: <432596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432596/commits/01c4d563f15356264eaae33bfd21bbe6dd4fb120
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cohere-ai/cohere-python/releases/tag/5.17.0
---
 pkgs/development/python-modules/cohere/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index bcc2fb709123..b860838120bd 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -20,16 +20,18 @@
 
 buildPythonPackage rec {
   pname = "cohere";
-  version = "5.16.2";
+  version = "5.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cohere-ai";
     repo = "cohere-python";
     tag = version;
-    hash = "sha256-/knKmNbvMC+efdY+0adM62W81e/pMhGCxLU0KwxUhOE=";
+    hash = "sha256-spnkDzkPAjf/4vG7bB4d9RBc3tES+Va4wzmFJFA2/NI=";
   };
 
+  pythonRelaxDeps = [ "httpx-sse" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
