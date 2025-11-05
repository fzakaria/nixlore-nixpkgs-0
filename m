From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.slack-sdk: remove error message variations for "no internet connection"
Date: Wed, 05 Nov 2025 19:55:41 +0000
Message-ID: <458917.patch.83ad49b7a587@nixpkgs.nixlore.dev>
In-Reply-To: <458917@nixpkgs.nixlore.dev>
References: <458917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458917/commits/83ad49b7a58711673c0bb2c74f13cd3358f7b0f8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index e9b4f14bfbe2..ca5e3d9402f1 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -51,15 +51,11 @@ buildPythonPackage rec {
   disabledTests = [
     # Requires internet access (to slack API)
     "test_start_raises_an_error_if_rtm_ws_url_is_not_returned"
-    # Requires network access: [Errno 111] Connection refused
     "test_send_message_while_disconnection"
-    # [Errno 61] Connection refused
     "TestWebClient_HttpRetry"
-    # ConnectionResetError: [Errno 54] Connection reset by peer
     "test_issue_690_oauth_access"
     "test_issue_690_oauth_v2_access"
     "test_error_response"
-    # Assertion Error: unexpectedly None (while accessing instance of slack store)
     "test_issue_1441_mixing_user_and_bot_installations"
   ];
 
