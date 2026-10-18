From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fastmcp: disable broken tests
Date: Sun, 18 Oct 2026 23:22:42 +0000
Message-ID: <575786.patch.1445eb74c0cb@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786/commits/1445eb74c0cb2643fd48d0d158e7482983b52cab
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 31ceae12d38d..25efc1870dd8 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -141,6 +141,13 @@ buildPythonPackage (finalAttrs: {
     "test_rate_limiting_recovery_over_time"
     "test_rate_limiting_with_different_operations"
     "test_timeout"
+
+    # TypeError: 'typing.Union' object is not callable
+    "test_convert_messages_with_tool_use_content"
+    "test_convert_sampling_messages_to_anthropic_messages"
+    "test_convert_single_image_content_to_anthropic_message"
+    "test_convert_list_content_with_image_and_text"
+    "test_convert_messages_with_tool_result_content"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # floating point error
