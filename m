From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: fix runtime crash with litellm 1.108.0
Date: Sat, 14 Nov 2026 01:14:01 +0000
Message-ID: <587923.patch.aee517684816@nixpkgs.nixlore.dev>
In-Reply-To: <587923@nixpkgs.nixlore.dev>
References: <587923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587923/commits/aee5176848165d1949b50284cb1fdd3d2b01a993
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

litellm 1.108.0 added CallerCredentialAuthenticationError,
CallerCredentialRateLimitError, and MalformedRequestFieldError, and
re-exported Pydantic's ValidationError. LiteLLMExceptions._load() raises
ValueError at runtime when litellm exposes an unhandled exception class
(upstream: Aider-AI/aider#5945).

#587598 added the resulting 24 unit test failures to disabledTests as
network tests, masking the runtime crash. Update
add-litellm-exceptions.patch, re-enable those 24 tests, and drop three
duplicate entries from disabledTests.

Assisted-by: Antigravity (Gemini 4 Carbon)
---
 .../aider-chat/add-litellm-exceptions.patch   | 23 ++++++++++++--
 pkgs/by-name/ai/aider-chat/package.nix        | 31 ++-----------------
 2 files changed, 23 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
index f54c17ead19f..ef957232ca1b 100644
--- a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
+++ b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
@@ -1,17 +1,27 @@
 diff --git a/aider/exceptions.py b/aider/exceptions.py
 --- a/aider/exceptions.py
 +++ b/aider/exceptions.py
-@@ -33,7 +33,9 @@
+@@ -23,6 +23,8 @@
+     ExInfo("BadGatewayError", True, None),
+     ExInfo("BadRequestError", False, None),
+     ExInfo("BudgetExceededError", True, None),
++    ExInfo("CallerCredentialAuthenticationError", False, None),
++    ExInfo("CallerCredentialRateLimitError", True, None),
+     ExInfo(
+         "ContentPolicyViolationError",
+         True,
+@@ -33,7 +35,10 @@
      ExInfo("InternalServerError", True, "The API provider's servers are down or overloaded."),
      ExInfo("InvalidRequestError", True, None),
      ExInfo("JSONSchemaValidationError", True, None),
++    ExInfo("MalformedRequestFieldError", False, None),
 +    ExInfo("ModelNotMappedError", False, None),
      ExInfo("NotFoundError", False, None),
 +    ExInfo("PaymentRequiredError", False, None),
      ExInfo(
          "PermissionDeniedError",
          False,
-@@ -49,6 +51,8 @@
+@@ -49,6 +54,8 @@
      ExInfo("ServiceUnavailableError", True, "The API provider's servers are down or overloaded."),
      ExInfo("UnprocessableEntityError", True, None),
      ExInfo("UnsupportedParamsError", True, None),
@@ -20,3 +30,12 @@ diff --git a/aider/exceptions.py b/aider/exceptions.py
      ExInfo(
          "Timeout",
          True,
+@@ -69,7 +76,7 @@
+ 
+         for var in dir(litellm):
+             if var.endswith("Error"):
+-                if var not in self.exception_info and var not in [ "ErrorEventError" ]:
++                if var not in self.exception_info and var not in ["ErrorEventError", "ValidationError"]:
+                     raise ValueError(f"{var} is in litellm but not in aider's exceptions list")
+ 
+         for var in self.exception_info:
diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 5303873e0d5f..e22ce009e76b 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -174,7 +174,8 @@ let
         hash = "sha256-uDIUHbauAmzCfaqx6aswnkUHcmgJi4X2OdMPyn4NeYU=";
       })
 
-      # add exceptions exported by newer litellm
+      # Map newer litellm exceptions so test_litellm_exceptions (_load(strict=True)) passes;
+      # upstream tracks a non-strict fallback in https://github.com/Aider-AI/aider/pull/5945
       ./add-litellm-exceptions.patch
     ];
 
@@ -194,30 +195,6 @@ let
       "test_cmd_read_only_with_image_file"
       "test_cmd_tokens_output"
       "test_max_context_tokens"
-      "test_choose_fence"
-      "test_gpt_edit_to_dirty_file"
-      "test_gpt_edit_to_existing_file_not_in_repo"
-      "test_keyboard_interrupt_handling"
-      "test_message_sanity_after_partial_response"
-      "test_new_file_edit_one_commit"
-      "test_only_commit_gpt_edited_file"
-      "test_run_with_file_deletion"
-      "test_run_with_file_unicode_error"
-      "test_run_with_file_utf_unicode_error"
-      "test_suggest_shell_commands"
-      "test_token_limit_error_handling"
-      "test_create_new_file_with_other_file_in_chat"
-      "test_full_edit"
-      "test_full_edit_dry_run"
-      "test_litellm_exceptions_load"
-      "test_exceptions_tuple"
-      "test_get_ex_info"
-      "test_rate_limit_error"
-      "test_context_window_error"
-      "test_openrouter_error"
-      "test_basic_scripting"
-      "test_litellm_exceptions"
-      "test_simple_send_attribute_error"
       # FileNotFoundError
       "test_get_commit_message"
       # Expected 'launch_gui' to have been called once
@@ -228,10 +205,6 @@ let
       "test_main_exit_calls_version_check"
       # AssertionError: assert 2 == 1
       "test_simple_send_non_retryable_error"
-      # Upstream tests incompatible with current litellm version
-      "test_max_context_tokens"
-      "test_cmd_tokens_output"
-      "test_cmd_read_only_with_image_file"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Tests fails on darwin
