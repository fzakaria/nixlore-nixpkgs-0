From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: disable failing tests on darwin
Date: Sun, 15 Nov 2026 12:27:31 +0000
Message-ID: <588578.patch.bc16070e16f4@nixpkgs.nixlore.dev>
In-Reply-To: <588578@nixpkgs.nixlore.dev>
References: <588578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588578/commits/bc16070e16f44cde52c81a348a971841e7b21f4b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 8dad46def125..d2d8c6d19166 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -64,6 +64,8 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
     # ConnectionResetError in webhook test server
     "test_send_dict"
+    "test_ratelimited"
+    "test_run_on_returns_callback"
   ];
 
   disabledTestPaths = [
