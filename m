From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ollama: migrate to finalAttrs
Date: Wed, 02 Dec 2026 08:40:09 +0000
Message-ID: <596496.patch.dc8842bad672@nixpkgs.nixlore.dev>
In-Reply-To: <596496@nixpkgs.nixlore.dev>
References: <596496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596496/commits/dc8842bad672ab46a395a955ba124c7210d876c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ollama/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index 5711a97c8a00..8d38c62a43df 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -12,15 +12,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ollama";
   version = "0.6.4";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6e4Xiis1vBh/896rMEN/WLXoNLPgF+ExLCoWu5N2qEU=";
   };
 
@@ -43,8 +45,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  __darwinAllowLocalNetworking = true;
-
   pythonImportsCheck = [ "ollama" ];
 
   disabledTestPaths = [
@@ -55,8 +55,8 @@ buildPythonPackage rec {
   meta = {
     description = "Ollama Python library";
     homepage = "https://github.com/ollama/ollama-python";
-    changelog = "https://github.com/ollama/ollama-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/ollama/ollama-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
