From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: fix build with litellm 1.102.1
Date: Sat, 03 Oct 2026 06:19:51 +0000
Message-ID: <569679.patch.a79be6b13441@nixpkgs.nixlore.dev>
In-Reply-To: <569679@nixpkgs.nixlore.dev>
References: <569679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569679/commits/a79be6b13441efde23c3577cd0d3c01f4b02ffd1
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

litellm >= 1.101.0 exports a new top-level VectorStoreSearchError
exception (BerriAI/litellm#39516). aider's LiteLLMExceptions._load()
audits every top-level "*Error" name in litellm against a hardcoded
list and raises

  ValueError: VectorStoreSearchError is in litellm but not in
  aider's exceptions list

on every LLM send, which broke the build (25 test failures) after
litellm 1.100.1 -> 1.102.1 in #568471. Add the exception to the
list, like the earlier backports for BadGatewayError/ImageFetchError
and PermissionDeniedError. Not yet fixed upstream.

Assisted-by: Claude-Code:GLM-5.3
---
 .../ai/aider-chat/add-vector-store-search-error.patch | 11 +++++++++++
 pkgs/by-name/ai/aider-chat/package.nix                |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch

diff --git a/pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch b/pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch
new file mode 100644
index 000000000000..76394dd4bde6
--- /dev/null
+++ b/pkgs/by-name/ai/aider-chat/add-vector-store-search-error.patch
@@ -0,0 +1,11 @@
+diff --git a/aider/exceptions.py b/aider/exceptions.py
+--- a/aider/exceptions.py
++++ b/aider/exceptions.py
+@@ -49,6 +49,7 @@
+     ExInfo("ServiceUnavailableError", True, "The API provider's servers are down or overloaded."),
+     ExInfo("UnprocessableEntityError", True, None),
+     ExInfo("UnsupportedParamsError", True, None),
++    ExInfo("VectorStoreSearchError", False, None),
+     ExInfo(
+         "Timeout",
+         True,
diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index f81abd03ec89..cb33860f3073 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -173,6 +173,11 @@ let
         url = "https://github.com/Aider-AI/aider/commit/38716cc5a2621499c50454aa77ee379aa2b0c590.patch";
         hash = "sha256-uDIUHbauAmzCfaqx6aswnkUHcmgJi4X2OdMPyn4NeYU=";
       })
+
+      # litellm >= 1.101.0 exports the new VectorStoreSearchError exception at
+      # top level, which trips the strict audit in LiteLLMExceptions._load()
+      # (same failure mode as the two patches above)
+      ./add-vector-store-search-error.patch
     ];
 
     disabledTestPaths = [
