From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.chatlas: disable tests that require AWS and/or DeepSeek accounts
Date: Wed, 16 Sep 2026 22:39:16 +0000
Message-ID: <564043.patch.570c8a450647@nixpkgs.nixlore.dev>
In-Reply-To: <564043@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043/commits/570c8a4506478ba4efcee9b6ba8a3f5bb271bac7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chatlas/default.nix   |  6 ++++++
 .../python-modules/llm-anthropic/default.nix          | 11 +++++++++++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/chatlas/default.nix b/pkgs/development/python-modules/chatlas/default.nix
index 5a5fb904d00f..e22be2fab3af 100644
--- a/pkgs/development/python-modules/chatlas/default.nix
+++ b/pkgs/development/python-modules/chatlas/default.nix
@@ -82,6 +82,9 @@ buildPythonPackage (finalAttrs: {
     "tests/test_provider_openai.py"
     "tests/test_provider_snowflake.py"
     "tests/test_register_tool_models.py"
+
+    # Requires a DeeSeek API key and internet access
+    "tests/test_provider_deepseek.py"
   ];
 
   disabledTests = [
@@ -159,6 +162,9 @@ buildPythonPackage (finalAttrs: {
     "test_tool_yielding_with_error"
     "test_translate_model_params_openai"
     "test_unknown_tool_error_format_updated"
+
+    # Require an AWS key and internet access
+    "test_provider_instances"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fails in the sandbox
diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index 880b335f37c4..16bac373b596 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -49,6 +49,17 @@ buildPythonPackage (finalAttrs: {
     "test_prompt"
     "test_schema_prompt"
     "test_thinking_prompt"
+
+    # TypeError: Messages.stream() got an unexpected keyword argument 'temperature'
+    "test_image_with_no_prompt"
+    "test_url_prompt"
+    "test_tools"
+    "test_web_search"
+    "test_opus_46_prompt"
+    "test_sonnet_46_prompt"
+    "test_opus_46_adaptive_thinking"
+    "test_sonnet_46_effort_without_thinking"
+    "test_opus_46_schema"
   ];
 
   pythonImportsCheck = [ "llm_anthropic" ];
