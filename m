From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.langgraph-sdk: 0.3.6 -> 0.3.9
Date: Mon, 09 Mar 2026 01:35:50 +0000
Message-ID: <498090.patch.0dc4e47b400f@nixpkgs.nixlore.dev>
In-Reply-To: <498090@nixpkgs.nixlore.dev>
References: <498090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498090/commits/0dc4e47b400f6201829759482327ee2ed1629b0e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0679e6989e9d8c5ddc4fb5075be59ea2feeab2d5)
---
 pkgs/development/python-modules/langgraph-sdk/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index 37c75b631fe8..781ec3e84dcd 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-sdk";
-  version = "0.3.1";
+  version = "0.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "sdk==${version}";
-    hash = "sha256-pIQuvOYyjXajPxqoRDHuolxNgaBeSmJvPRskinXkkDo=";
+    hash = "sha256-E/GM0p9x2/hNfL2u4TsG9UxnnMX42f5PjeIo9KfRY0k=";
   };
 
   sourceRoot = "${src.name}/libs/sdk-py";
@@ -39,6 +39,8 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  pythonRelaxDeps = [ "orjson" ];
+
   disabledTests = [ "test_aevaluate_results" ]; # Compares execution time to magic number
 
   pythonImportsCheck = [ "langgraph_sdk" ];
