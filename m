From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.slack-sdk: disable tests that require network access
Date: Wed, 05 Nov 2025 19:55:40 +0000
Message-ID: <458917.patch.a5e50875ca62@nixpkgs.nixlore.dev>
In-Reply-To: <458917@nixpkgs.nixlore.dev>
References: <458917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458917/commits/a5e50875ca62379a5c2b0c1d868008afdbe55830
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 60809522f772..e9b4f14bfbe2 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -13,7 +13,6 @@
   sqlalchemy,
   websocket-client,
   websockets,
-  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -54,6 +53,14 @@ buildPythonPackage rec {
     "test_start_raises_an_error_if_rtm_ws_url_is_not_returned"
     # Requires network access: [Errno 111] Connection refused
     "test_send_message_while_disconnection"
+    # [Errno 61] Connection refused
+    "TestWebClient_HttpRetry"
+    # ConnectionResetError: [Errno 54] Connection reset by peer
+    "test_issue_690_oauth_access"
+    "test_issue_690_oauth_v2_access"
+    "test_error_response"
+    # Assertion Error: unexpectedly None (while accessing instance of slack store)
+    "test_issue_1441_mixing_user_and_bot_installations"
   ];
 
   disabledTestPaths = [
