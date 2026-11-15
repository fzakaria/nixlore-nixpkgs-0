From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph: 1.2.11 -> 1.2.22
Date: Sun, 15 Nov 2026 22:23:59 +0000
Message-ID: <588780.patch.36213bd9c4a3@nixpkgs.nixlore.dev>
In-Reply-To: <588780@nixpkgs.nixlore.dev>
References: <588780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588780/commits/36213bd9c4a3fec76a1437fc1c33a854741d28be
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables additional failing tests re: postgres permissions in sandbox
---
 .../python-modules/langgraph/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index ea8bd822abe4..156b0121c967 100644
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
@@ -129,14 +129,17 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # psycopg.errors.InsufficientPrivilege: permission denied to create database
     "tests/test_checkpoint_migration.py"
-    "tests/test_large_cases.py"
+    "tests/test_delta_channel_fork.py"
+    "tests/test_interrupt_state.py"
     "tests/test_large_cases_async.py"
-    "tests/test_pregel.py"
+    "tests/test_large_cases.py"
     "tests/test_pregel_async.py"
-    "tests/test_subgraph_persistence.py"
+    "tests/test_pregel.py"
+    "tests/test_strict_resume.py"
     "tests/test_subgraph_persistence_async.py"
-    "tests/test_time_travel.py"
+    "tests/test_subgraph_persistence.py"
     "tests/test_time_travel_async.py"
+    "tests/test_time_travel.py"
 
     # Race condition
     "tests/test_retry.py::test_error_handler_resumes_after_crash_multiple_nodes"
