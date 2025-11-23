From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.langsmith: 0.4.41 -> 0.4.45
Date: Sun, 23 Nov 2025 20:11:11 +0000
Message-ID: <464365.patch.9612bcf4369e@nixpkgs.nixlore.dev>
In-Reply-To: <464365@nixpkgs.nixlore.dev>
References: <464365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464365/commits/9612bcf4369e583800efc2c71e0ddaa3eaf95a2d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 1607f4b261a9..311fa9fb0c37 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "langsmith";
-  version = "0.4.41";
+  version = "0.4.45";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-sdk";
     tag = "v${version}";
-    hash = "sha256-hZRZ4IAPKxCtvDZfk9D5irkYk0KM6pG2l+HSq742KYw=";
+    hash = "sha256-m5JzGAi+l57F0Sg/KcUSDRiLXF0kh6inqpF7EktgwrQ=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -85,6 +85,10 @@ buildPythonPackage rec {
     "test_chat_sync_api"
     "test_completions_async_api"
     "test_completions_sync_api"
+    # flaky -- compares two timestamps that can differ by a small amount
+    # ex: `assert 1763763094282 == 1763763094283`
+    "test_traceable_uses_uuidv7_and_start_time_matches_run_id"
+    "test_run_tree_default_uuidv7_and_start_time_match"
   ];
 
   disabledTestPaths = [
