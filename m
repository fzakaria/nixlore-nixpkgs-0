From: "sdaqo" <sdaqo.dev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.llama-index-llms-openai: fix build
Date: Sat, 15 Nov 2025 23:37:55 +0000
Message-ID: <462083.patch.b863460ba64b@nixpkgs.nixlore.dev>
In-Reply-To: <462083@nixpkgs.nixlore.dev>
References: <462083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462083/commits/b863460ba64b5b6638e82f63626e5855a5aedd00
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-llms-openai/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/llama-index-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
index c0f82167d880..56c53f20b629 100644
--- a/pkgs/development/python-modules/llama-index-llms-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
@@ -38,6 +38,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llama_index.llms.openai" ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail ">=1.81.0,<2" ""
+  '';
+
   meta = with lib; {
     description = "LlamaIndex LLMS Integration for OpenAI";
     homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/llms/llama-index-llms-openai";
