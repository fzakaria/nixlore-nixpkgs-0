From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] nixos-vars: Oops, the test should pass now! (with no sandbox though :(...)
Date: Wed, 29 Jul 2026 18:51:42 +0000
Message-ID: <547171.patch.2707f94f3753@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/2707f94f3753bfc19c3d4592ece2ee9b33eda7ba
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index ef43810cabd6..d55be827d5f4 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -36,7 +36,7 @@ pkgs.testers.runNixOSTest {
     machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
 
     machine.succeed("nix-vars generate -f /etc/nixos/config2.nix")
-    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
+    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
 
     # Should be a no-op
     machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
