From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] aider-chat: fix build with litellm 1.106.0
Date: Fri, 23 Oct 2026 07:24:05 +0000
Message-ID: <577695.patch.9a65abf5f913@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/9a65abf5f91348124fe3c6a445134edb93afccad
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../aider-chat/add-litellm-exceptions.patch   | 22 +++++++++++++++++++
 .../add-vector-store-search-error.patch       | 11 ----------
 pkgs/by-name/ai/aider-chat/package.nix        |  6 ++---
 3 files changed, 24 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
 delete mode 100644 pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch

diff --git a/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
new file mode 100644
index 000000000000..f54c17ead19f
--- /dev/null
+++ b/pkgs/by-name/ai/aider-chat/add-litellm-exceptions.patch
@@ -0,0 +1,22 @@
+diff --git a/aider/exceptions.py b/aider/exceptions.py
+--- a/aider/exceptions.py
++++ b/aider/exceptions.py
+@@ -33,7 +33,9 @@
+     ExInfo("InternalServerError", True, "The API provider's servers are down or overloaded."),
+     ExInfo("InvalidRequestError", True, None),
+     ExInfo("JSONSchemaValidationError", True, None),
++    ExInfo("ModelNotMappedError", False, None),
+     ExInfo("NotFoundError", False, None),
++    ExInfo("PaymentRequiredError", False, None),
+     ExInfo(
+         "PermissionDeniedError",
+         False,
+@@ -49,6 +51,8 @@
+     ExInfo("ServiceUnavailableError", True, "The API provider's servers are down or overloaded."),
+     ExInfo("UnprocessableEntityError", True, None),
+     ExInfo("UnsupportedParamsError", True, None),
++    ExInfo("VectorStoreSearchError", False, None),
++    ExInfo("ZoneInfoNotFoundError", False, None),
+     ExInfo(
+         "Timeout",
+         True,
diff --git a/pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch b/pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch
deleted file mode 100644
index 76394dd4bde6..000000000000
--- a/pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/aider/exceptions.py b/aider/exceptions.py
---- a/aider/exceptions.py
-+++ b/aider/exceptions.py
-@@ -49,6 +49,7 @@
-     ExInfo("ServiceUnavailableError", True, "The API provider's servers are down or overloaded."),
-     ExInfo("UnprocessableEntityError", True, None),
-     ExInfo("UnsupportedParamsError", True, None),
-+    ExInfo("VectorStoreSearchError", False, None),
-     ExInfo(
-         "Timeout",
-         True,
diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index cb33860f3073..083112a94d47 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -174,10 +174,8 @@ let
         hash = "sha256-uDIUHbauAmzCfaqx6aswnkUHcmgJi4X2OdMPyn4NeYU=";
       })
 
-      # litellm >= 1.101.0 exports the new VectorStoreSearchError exception at
-      # top level, which trips the strict audit in LiteLLMExceptions._load()
-      # (same failure mode as the two patches above)
-      ./add-vector-store-search-error.patch
+      # add exceptions exported by newer litellm
+      ./add-litellm-exceptions.patch
     ];
 
     disabledTestPaths = [
