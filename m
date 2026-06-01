From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/user-activation-scripts: refactor assert
Date: Mon, 01 Jun 2026 21:23:18 +0000
Message-ID: <526877.patch.673c35de5eba@nixpkgs.nixlore.dev>
In-Reply-To: <526877@nixpkgs.nixlore.dev>
References: <526877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526877/commits/673c35de5eba4f39045d250f8d82d1ce9ec7d140
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using unittest's assertEqual you actually see how often the
activation script was being run, i.e. the expected value.

(cherry picked from commit 864a84d3e9dff8cbc24ebdadfd8fbae2d2b5e3b7)
(cherry picked from commit b1a881edb95a7caa4b9afbf8114fa718e106dbe1)
---
 nixos/tests/user-activation-scripts.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/user-activation-scripts.nix b/nixos/tests/user-activation-scripts.nix
index 8e29a0ab3ae1..f43332af033f 100644
--- a/nixos/tests/user-activation-scripts.nix
+++ b/nixos/tests/user-activation-scripts.nix
@@ -18,8 +18,9 @@
 
   testScript = ''
     def verify_user_activation_run_count(n):
-        machine.succeed(
-            '[[ "$(find /home/alice/ -name user-activation-ran.\\* | wc -l)" == %s ]]' % n
+        t.assertEqual(
+            n,
+            int(machine.succeed('find /home/alice/ -name user-activation-ran.\\* | wc -l').rstrip())
         )
 
 
