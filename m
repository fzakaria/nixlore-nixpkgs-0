From: "Juan Herruzo" <juan@herruzo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.dspy: drop a test that asserts on litellm's response shape
Date: Thu, 10 Dec 2026 14:22:55 +0000
Message-ID: <600360.patch.aad84c2bfcc0@nixpkgs.nixlore.dev>
In-Reply-To: <600360@nixpkgs.nixlore.dev>
References: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360/commits/aad84c2bfcc0d63f0038ca0de1c347af523ab716
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_logprobs_included_when_requested asserts on the exact key set of the
dependency's response, which 1.113 extended with `refusal`.

Assisted-by: pi 1.7.0 (deepseek-v4.1-flash, opencode-go)
---
 .../aider-chat/add-litellm-exceptions.patch   | 28 +++++++------------
 .../python-modules/dspy/default.nix           |  3 ++
 2 files changed, 13 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
index edf897a7d8c1..88128b329aa9 100644
--- a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
+++ b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
@@ -1,14 +1,6 @@
 --- a/aider/exceptions.py
 +++ b/aider/exceptions.py
-@@ -20,6 +20,7 @@
-         "The API provider is not able to authenticate you. Check your API key.",
-     ),
-     ExInfo("AzureOpenAIError", True, None),
-+    ExInfo("BadGatewayError", True, None),
-     ExInfo("BadRequestError", False, None),
-     ExInfo("BudgetExceededError", True, None),
-     ExInfo(
-@@ -27,10 +28,18 @@
+@@ -28,11 +28,17 @@
          True,
          "The API provider has refused the request due to a safety policy about the content.",
      ),
@@ -16,8 +8,7 @@
 +    ExInfo("CallerCredentialRateLimitError", True, None),
      ExInfo("ContextWindowExceededError", False, None),  # special case handled in base_coder
 +    ExInfo("DocumentFetchError", False, None),
-+    ExInfo("ErrorEventError", False, None),
-+    ExInfo("ImageFetchError", False, None),
+     ExInfo("ImageFetchError", False, None),
      ExInfo("InternalServerError", True, "The API provider's servers are down or overloaded."),
      ExInfo("InvalidRequestError", True, None),
      ExInfo("JSONSchemaValidationError", True, None),
@@ -25,14 +16,13 @@
 +    ExInfo("MissingMessageRoleError", False, None),
 +    ExInfo("ModelNotMappedError", False, None),
      ExInfo("NotFoundError", False, None),
-     ExInfo("OpenAIError", True, None),
      ExInfo(
-@@ -38,9 +47,13 @@
+         "PermissionDeniedError",
+@@ -45,15 +51,21 @@
          True,
          "The API provider has rate limited you. Try again later or check your quotas.",
      ),
 +    ExInfo("PaymentRequiredError", False, None),
-+    ExInfo("PermissionDeniedError", False, None),
 +    ExInfo("RequestOverDeploymentTpmError", True, None),
      ExInfo("RouterRateLimitError", True, None),
      ExInfo("ServiceUnavailableError", True, "The API provider's servers are down or overloaded."),
@@ -41,10 +31,12 @@
      ExInfo("UnsupportedParamsError", True, None),
      ExInfo(
          "Timeout",
-@@ -105,3 +118,6 @@
-             # Fall through to default APIError handling if not the specific credits error
- 
-         return self.exceptions.get(ex.__class__, ExInfo(None, None, None))
+         True,
+         "The API provider timed out without returning a response. They may be down or overloaded.",
+     ),
 +    ExInfo("ValidationError", False, None),
 +    ExInfo("VectorStoreSearchError", False, None),
 +    ExInfo("ZoneInfoNotFoundError", False, None),
+ ]
+ 
+ 
diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
index 98774adb58d2..ee2d7d5cf5ae 100644
--- a/pkgs/development/python-modules/dspy/default.nix
+++ b/pkgs/development/python-modules/dspy/default.nix
@@ -112,6 +112,9 @@ buildPythonPackage (finalAttrs: {
     "test_streamify_yields_expected_response_chunks"
     "test_streaming_response_yields_expected_response_chunks"
     "test_text_lms_can_be_queried"
+    # litellm 1.113 adds a `refusal` field to responses; this test asserts on
+    # the exact key set of the dependency response, not on dspy behaviour.
+    "test_logprobs_included_when_requested"
 
     # mocked response has no content
     "test_retry_made_on_system_errors"
