From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] python3Packages.llm-tools-quickjs: disable tests due to a broken comparison
Date: Thu, 17 Sep 2026 21:42:37 +0000
Message-ID: <564353.patch.121ce9fcc2a5@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/121ce9fcc2a528965cbec85d84f95a044f405d6f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-tools-quickjs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/llm-tools-quickjs/default.nix b/pkgs/development/python-modules/llm-tools-quickjs/default.nix
index ad447a01ade1..7363f1ef55d3 100644
--- a/pkgs/development/python-modules/llm-tools-quickjs/default.nix
+++ b/pkgs/development/python-modules/llm-tools-quickjs/default.nix
@@ -38,6 +38,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_tools_quickjs" ];
 
+  # both tests expect a tool_call_id==None but get an actual value
+  # https://github.com/simonw/llm-tools-sqlite/issues/4 covers this repo as well
+  doCheck = false;
+
   passthru.tests = llm.mkPluginTest llm-tools-quickjs;
 
   meta = {
