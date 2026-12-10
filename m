From: "Juan Herruzo" <juan@herruzo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] aider-chat: map the exception classes litellm 1.113 exports
Date: Thu, 10 Dec 2026 14:22:54 +0000
Message-ID: <600360.patch.1ffd10a095e9@nixpkgs.nixlore.dev>
In-Reply-To: <600360@nixpkgs.nixlore.dev>
References: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360/commits/1ffd10a095e95e6ca5229b29c93bffe9696832ba
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aider/exceptions.py raises for any *Error in dir(litellm) that its list does not
name, so the new classes abort aider at startup. Generated from the built
package (dir(litellm)), not from a grep of exceptions.py, which over-reports
classes that are defined but not exported.

Assisted-by: pi 1.7.0 (deepseek-v4.1-flash, opencode-go)
---
 .../aider-chat/add-litellm-exceptions.patch   | 53 +++++++++++--------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
index ef957232ca1b..edf897a7d8c1 100644
--- a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
+++ b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
@@ -1,41 +1,50 @@
-diff --git a/aider/exceptions.py b/aider/exceptions.py
 --- a/aider/exceptions.py
 +++ b/aider/exceptions.py
-@@ -23,6 +23,8 @@
-     ExInfo("BadGatewayError", True, None),
+@@ -20,6 +20,7 @@
+         "The API provider is not able to authenticate you. Check your API key.",
+     ),
+     ExInfo("AzureOpenAIError", True, None),
++    ExInfo("BadGatewayError", True, None),
      ExInfo("BadRequestError", False, None),
      ExInfo("BudgetExceededError", True, None),
-+    ExInfo("CallerCredentialAuthenticationError", False, None),
-+    ExInfo("CallerCredentialRateLimitError", True, None),
      ExInfo(
-         "ContentPolicyViolationError",
+@@ -27,10 +28,18 @@
          True,
-@@ -33,7 +35,10 @@
+         "The API provider has refused the request due to a safety policy about the content.",
+     ),
++    ExInfo("CallerCredentialAuthenticationError", False, None),
++    ExInfo("CallerCredentialRateLimitError", True, None),
+     ExInfo("ContextWindowExceededError", False, None),  # special case handled in base_coder
++    ExInfo("DocumentFetchError", False, None),
++    ExInfo("ErrorEventError", False, None),
++    ExInfo("ImageFetchError", False, None),
      ExInfo("InternalServerError", True, "The API provider's servers are down or overloaded."),
      ExInfo("InvalidRequestError", True, None),
      ExInfo("JSONSchemaValidationError", True, None),
 +    ExInfo("MalformedRequestFieldError", False, None),
++    ExInfo("MissingMessageRoleError", False, None),
 +    ExInfo("ModelNotMappedError", False, None),
      ExInfo("NotFoundError", False, None),
-+    ExInfo("PaymentRequiredError", False, None),
+     ExInfo("OpenAIError", True, None),
      ExInfo(
-         "PermissionDeniedError",
-         False,
-@@ -49,6 +54,8 @@
+@@ -38,9 +47,13 @@
+         True,
+         "The API provider has rate limited you. Try again later or check your quotas.",
+     ),
++    ExInfo("PaymentRequiredError", False, None),
++    ExInfo("PermissionDeniedError", False, None),
++    ExInfo("RequestOverDeploymentTpmError", True, None),
+     ExInfo("RouterRateLimitError", True, None),
      ExInfo("ServiceUnavailableError", True, "The API provider's servers are down or overloaded."),
      ExInfo("UnprocessableEntityError", True, None),
++    ExInfo("UnsupportedEndpointError", False, None),
      ExInfo("UnsupportedParamsError", True, None),
-+    ExInfo("VectorStoreSearchError", False, None),
-+    ExInfo("ZoneInfoNotFoundError", False, None),
      ExInfo(
          "Timeout",
-         True,
-@@ -69,7 +76,7 @@
+@@ -105,3 +118,6 @@
+             # Fall through to default APIError handling if not the specific credits error
  
-         for var in dir(litellm):
-             if var.endswith("Error"):
--                if var not in self.exception_info and var not in [ "ErrorEventError" ]:
-+                if var not in self.exception_info and var not in ["ErrorEventError", "ValidationError"]:
-                     raise ValueError(f"{var} is in litellm but not in aider's exceptions list")
- 
-         for var in self.exception_info:
+         return self.exceptions.get(ex.__class__, ExInfo(None, None, None))
++    ExInfo("ValidationError", False, None),
++    ExInfo("VectorStoreSearchError", False, None),
++    ExInfo("ZoneInfoNotFoundError", False, None),
