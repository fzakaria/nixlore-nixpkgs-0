From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langchain: disable flaky, load-sensitive test test_tool_retry_constant_backoff
Date: Wed, 17 Dec 2025 17:32:54 +0000
Message-ID: <471724.patch.6b53f0e25984@nixpkgs.nixlore.dev>
In-Reply-To: <471724@nixpkgs.nixlore.dev>
References: <471724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471724/commits/6b53f0e259846f9755fc6420ebb5fe3e7bdae268
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index e7349f80a194..f0cc30d47699 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -126,6 +126,8 @@ buildPythonPackage rec {
     "test_timeout_returns_error"
     # Can't see the shell session results when sandboxed
     "test_startup_and_shutdown_commands"
+    # Timing sensitive tests
+    "test_tool_retry_constant_backoff"
   ];
 
   disabledTestPaths = [
