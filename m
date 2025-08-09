From: "yorenapu" <yorenapu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errbot: fix build
Date: Sat, 09 Aug 2025 01:48:10 +0000
Message-ID: <432150.patch.074465065221@nixpkgs.nixlore.dev>
In-Reply-To: <432150@nixpkgs.nixlore.dev>
References: <432150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432150/commits/074465065221dc33b3fa97b263e42c3e2222ae26
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/errbot/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/er/errbot/package.nix b/pkgs/by-name/er/errbot/package.nix
index d164c7be9c78..5c3b421698b3 100644
--- a/pkgs/by-name/er/errbot/package.nix
+++ b/pkgs/by-name/er/errbot/package.nix
@@ -50,9 +50,6 @@ python3.pkgs.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  # errbot-backend-slackv3 has not been packaged
-  disabledTestPaths = [ "tests/backend_tests/slack_test.py" ];
-
   disabledTests = [
     # require networking
     "test_backup"
