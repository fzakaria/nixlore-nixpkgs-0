From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.xscreensaver: ensure hooks script behaviour
Date: Sun, 09 Nov 2025 01:55:57 +0000
Message-ID: <459937.patch.eec3fb0c3a5d@nixpkgs.nixlore.dev>
In-Reply-To: <459937@nixpkgs.nixlore.dev>
References: <459937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459937/commits/eec3fb0c3a5d7b3852a9f60d37bab1d424555733
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xscreensaver.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/xscreensaver.nix b/nixos/tests/xscreensaver.nix
index 27f496cb9def..9b62bdab07d2 100644
--- a/nixos/tests/xscreensaver.nix
+++ b/nixos/tests/xscreensaver.nix
@@ -1,6 +1,6 @@
 { lib, ... }:
 {
-  name = "pass-secret-service";
+  name = "xscreensaver";
   meta.maintainers = with lib.maintainers; [
     vancluever
   ];
@@ -54,9 +54,25 @@
           })
         ];
       };
+
+    hooks =
+      { lib, ... }:
+      {
+        imports = [
+          ./common/x11.nix
+          ./common/user-account.nix
+        ];
+        test-support.displayManager.auto.user = "alice";
+        services.xscreensaver = {
+          enable = true;
+          hooks = {
+            "UNBLANK" = ":> /home/alice/xscreensaver-works";
+          };
+        };
+      };
   };
 
-  testScript = ''
+  testScript = /* python */ ''
     ok.wait_for_x()
     ok.wait_for_unit("xscreensaver", "alice")
     _, output_ok = ok.systemctl("status xscreensaver", "alice")
@@ -77,5 +93,10 @@
     assert 'To prevent the kernel from randomly unlocking' in output_bad_wrapperPrefix
     assert 'your screen via the out-of-memory killer' in output_bad_wrapperPrefix
     assert '"xscreensaver-auth" must be setuid root' in output_bad_wrapperPrefix
+
+    hooks.wait_for_x()
+    hooks.wait_for_unit("xscreensaver", "alice")
+    hooks.wait_for_unit("xscreensaver-hooks", "alice")
+    hooks.wait_for_file("/home/alice/xscreensaver-works")
   '';
 }
