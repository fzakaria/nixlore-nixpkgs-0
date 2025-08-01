From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] langgraph-cli: 0.2.10 -> 0.3.6
Date: Fri, 01 Aug 2025 20:19:04 +0000
Message-ID: <430208.patch.c5b84bff0cf5@nixpkgs.nixlore.dev>
In-Reply-To: <430208@nixpkgs.nixlore.dev>
References: <430208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430208/commits/c5b84bff0cf5353aa7b609306c7e409c81534b45
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/langchain-ai/langgraph/releases/tag/cli%3D%3D0.3.6
---
 .../python-modules/langgraph-cli/default.nix  | 31 +++++++++++++++----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index e9f342771f9b..faaab1ce7e80 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -4,10 +4,11 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   click,
+  langgraph-sdk,
 
   # testing
   pytest-asyncio,
@@ -20,21 +21,34 @@
 
 buildPythonPackage rec {
   pname = "langgraph-cli";
-  version = "0.2.10";
+  version = "0.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "cli==${version}";
-    hash = "sha256-gSiyFjk1lXiCv7JpX4J00WAPoMv4VsXDuCswbFhP2kY=";
+    hash = "sha256-tBMdFOHSRjw0PtE19XytLU4MmjR3NBLJxUqWoG4L2F8=";
   };
 
   sourceRoot = "${src.name}/libs/cli";
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
-  dependencies = [ click ];
+  dependencies = [
+    click
+    langgraph-sdk
+  ];
+
+  # Not yet. Depemnds on `langgraph-runtime-inmem` which isn't in github yet
+  # https://github.com/langchain-ai/langgraph/issues/5802
+  # optional-dependencies = {
+  #   "inmem" = [
+  #     langgraph-api
+  #     langgraph-runtime-inmem
+  #     python-dotenv
+  #   ]
+  # }
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -55,8 +69,13 @@ buildPythonPackage rec {
     "test_config_to_compose_end_to_end"
     "test_config_to_compose_simple_config"
     "test_config_to_compose_watch"
-    # Tests exit value, needs to happen in a passthru test
+
+    # Tests that require docker
     "test_dockerfile_command_with_docker_compose"
+    "test_build_command_with_api_version_and_base_image"
+    "test_build_command_with_api_version"
+    "test_build_generate_proper_build_context"
+    "test_build_command_shows_wolfi_warning"
   ];
 
   passthru.updateScript = gitUpdater {
