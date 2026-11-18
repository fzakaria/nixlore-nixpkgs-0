From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] python3Packages.langgraph: 1.2.11 -> 1.2.22
Date: Wed, 18 Nov 2026 23:29:59 +0000
Message-ID: <590152.patch.41b793aacff4@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/41b793aacff474f15b1d3beb58479825e30f575b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables additional failing tests re: postgres permissions in sandbox
---
 .../python-modules/langchain/default.nix      |  7 ++++++
 .../python-modules/langgraph/default.nix      | 22 ++++++++++++++-----
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 78eaef7c531e..6db168933ccc 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -136,6 +136,13 @@ buildPythonPackage (finalAttrs: {
     # langchain.mcp requires fastmcp>=4 (nixpkgs has 3.x) and jsonschema
     "test_import_all"
     "test_import_all_using_dir"
+    # Mermaid graph snapshots drifted vs langgraph 1.2.22's rendering
+    "test_create_agent_jump"
+    "test_simple_agent_graph"
+    "test_agent_graph_with_jump_to_end_as_after_agent"
+    "test_agent_graph_with_return_direct_tool"
+    "test_agent_graph_with_mixed_tools"
+    "test_agent_graph_without_return_direct_tools"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index ea8bd822abe4..18332ae771cc 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -41,14 +41,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "langgraph";
-  version = "1.2.11";
+  version = "1.2.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = finalAttrs.version;
-    hash = "sha256-5CUQh9KNYQ0HBIuREOP0MxZgn5Z1MxMuqB9Be4e6AJo=";
+    hash = "sha256-+uJMkun2WH7ImxnrgfD5mRG1iY3VcJAE4D5WiLHgLcE=";
   };
 
   postgresqlTestSetupPost = ''
@@ -129,14 +129,24 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # psycopg.errors.InsufficientPrivilege: permission denied to create database
     "tests/test_checkpoint_migration.py"
-    "tests/test_large_cases.py"
+    "tests/test_delta_channel_exit_mode.py"
+    "tests/test_delta_channel_fork.py"
+    "tests/test_delta_channel_parallel_order.py"
+    "tests/test_delta_channel_subgraph.py"
+    "tests/test_delta_channel_to_plain.py"
+    "tests/test_delta_channel_update_state.py"
+    "tests/test_interrupt_state.py"
+    "tests/test_interruption.py"
     "tests/test_large_cases_async.py"
-    "tests/test_pregel.py"
+    "tests/test_large_cases.py"
     "tests/test_pregel_async.py"
-    "tests/test_subgraph_persistence.py"
+    "tests/test_pregel.py"
+    "tests/test_prune_postgres.py"
+    "tests/test_strict_resume.py"
     "tests/test_subgraph_persistence_async.py"
-    "tests/test_time_travel.py"
+    "tests/test_subgraph_persistence.py"
     "tests/test_time_travel_async.py"
+    "tests/test_time_travel.py"
 
     # Race condition
     "tests/test_retry.py::test_error_handler_resumes_after_crash_multiple_nodes"
