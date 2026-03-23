From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: disable failing test on aarch64-darwin
Date: Mon, 23 Mar 2026 12:33:22 +0000
Message-ID: <502578.patch.23886ff699d9@nixpkgs.nixlore.dev>
In-Reply-To: <502578@nixpkgs.nixlore.dev>
References: <502578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502578/commits/23886ff699d9da6f09ff1de2bbcc318814c3376c
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 5a2abe2cb25e..a8b23ccc86b5 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   aiodns,
   aiohttp,
   aiosqlite,
@@ -57,6 +58,10 @@ buildPythonPackage rec {
     "test_issue_690_oauth_v2_access"
     "test_error_response"
     "test_issue_1441_mixing_user_and_bot_installations"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
+    # ConnectionResetError in webhook test server
+    "test_send_dict"
   ];
 
   disabledTestPaths = [
