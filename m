From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] nixos-vars: Fix test nixos-vars: nixos-vars: I forgot I hadn't yet merged generate & regenerate in the commited nixos-vars: version :p
Date: Wed, 29 Jul 2026 18:51:32 +0000
Message-ID: <547171.patch.324721520884@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/324721520884ec616134e91f2060b2bc8a75b30e
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../ni/nixos-vars/tests/basic-generators/test.nix    | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index 91d3af78c208..70f42a5c1b3e 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -15,6 +15,12 @@ pkgs.testers.runNixOSTest {
       "nix-command"
       "flakes"
     ];
+
+    system.extraDependencies = [
+      pkgs.python314
+      pkgs.cowsay
+      pkgs.coreutils
+    ];
   };
 
   testScript = ''
@@ -35,8 +41,8 @@ pkgs.testers.runNixOSTest {
     machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
 
     # "derived" depends on "example"
-    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
+    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars regenerate -f /etc/nixos/config2.nix -g derived"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars regenerate -f /etc/nixos/config2.nix -g example"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars regenerate -f /etc/nixos/config2.nix -g example -g derived"))
   '';
 }
