From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smolagents: 1.21.3 -> 1.23.0; fix python3.14 build
Date: Thu, 08 Jan 2026 05:56:14 +0000
Message-ID: <477978.patch.4d6203cc4589@nixpkgs.nixlore.dev>
In-Reply-To: <477978@nixpkgs.nixlore.dev>
References: <477978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477978/commits/4d6203cc45896e2f6e899c5a602dc3babb1d847b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/huggingface/smolagents/releases/tag/v1.23.0
DIFF: https://github.com/huggingface/smolagents/compare/v1.21.3...v1.23.0
---
 .../python-modules/smolagents/default.nix          | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 15c74d3454de..57278687743d 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -47,13 +47,14 @@
   # tests
   ipython,
   pytest-datadir,
+  pytest-timeout,
   pytestCheckHook,
   wikipedia-api,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "smolagents";
-  version = "1.21.3";
+  version = "1.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -129,6 +130,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     wikipedia-api
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ pytest-timeout ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "smolagents" ];
@@ -173,6 +175,16 @@ buildPythonPackage (finalAttrs: {
     "test_init_agent_with_different_toolsets"
     "test_multiagents_save"
     "test_new_instance"
+
+    # Requires optional "blaxel" dependencies
+    "test_blaxel_executor_instantiation_with_blaxel_sdk"
+    "test_blaxel_executor_custom_parameters"
+    "test_blaxel_executor_cleanup"
+    # Requires optional "modal" dependencies
+    "test_sandbox_lifecycle"
+    # TypeError: 'function' object is not subscriptable
+    "test_stream_to_gradio_memory_step"
+
   ];
 
   __darwinAllowLocalNetworking = true;
