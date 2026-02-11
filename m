From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-vibe: 2.0.2 -> 2.1.0
Date: Wed, 11 Feb 2026 20:37:02 +0000
Message-ID: <489527.patch.9dd951af18dc@nixpkgs.nixlore.dev>
In-Reply-To: <489527@nixpkgs.nixlore.dev>
References: <489527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489527/commits/9dd951af18dcff2b87db5c3a057831250ae39409
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 615784301b3a..c258d84f9af6 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZqNxibJ0Ps65tHT6msaizRxvUPNNq0OZ++aAYvUi0E=";
+    hash = "sha256-Xeb16Ravk60DXAjRs1OcCl8axCRwTf9yqXWnva9VQro=";
   };
 
   build-system = with python3Packages; [
@@ -29,16 +29,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "agent-client-protocol"
+    "gitpython"
     "mistralai"
     "pydantic"
     "pydantic-settings"
     "watchfiles"
+    "zstandard"
   ];
   dependencies = with python3Packages; [
     agent-client-protocol
     anyio
+    cryptography
+    gitpython
+    giturlparse
     httpx
+    keyring
     mcp
     mistralai
     packaging
@@ -51,10 +56,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rich
     textual
     textual-speedups
+    tomli-w
     tree-sitter
     tree-sitter-grammars.tree-sitter-bash
-    tomli-w
     watchfiles
+    zstandard
   ];
 
   pythonImportsCheck = [ "vibe" ];
