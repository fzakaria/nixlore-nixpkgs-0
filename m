From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.dspy: disable tests broken by litellm 1.106.0
Date: Thu, 01 Oct 2026 00:47:53 +0000
Message-ID: <568832.patch.1d08d50af566@nixpkgs.nixlore.dev>
In-Reply-To: <568832@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832/commits/1d08d50af5669185771dd471053276d57d1dbcec
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/dspy/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
index e04f6f711db6..8f1e27308b9c 100644
--- a/pkgs/development/python-modules/dspy/default.nix
+++ b/pkgs/development/python-modules/dspy/default.nix
@@ -113,6 +113,14 @@ buildPythonPackage (finalAttrs: {
     "test_streamify_yields_expected_response_chunks"
     "test_streaming_response_yields_expected_response_chunks"
     "test_text_lms_can_be_queried"
+
+    # mocked response has no content
+    "test_retry_made_on_system_errors"
+    "test_exponential_backoff_retry"
+
+    # claude-3-7-sonnet missing from litellm's model map
+    "test_chat_adapter_native_reasoning"
+    "test_json_adapter_native_reasoning"
   ];
 
   meta = {
