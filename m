From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.ntfy-sh: migrate to runTest
Date: Sun, 18 Oct 2026 05:48:51 +0000
Message-ID: <575495.patch.b5f9e812ae4d@nixpkgs.nixlore.dev>
In-Reply-To: <575495@nixpkgs.nixlore.dev>
References: <575495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575495/commits/b5f9e812ae4dbde6ce469f07ff8f74ecd5317e51
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/ntfy-sh.nix   | 62 +++++++++++++++++++--------------------
 2 files changed, 31 insertions(+), 33 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a56849c29d5..eb2c6d565d99 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1349,7 +1349,7 @@ in
   npmrc = runTest ./npmrc.nix;
   nscd = runTest ./nscd.nix;
   nsd = runTest ./nsd.nix;
-  ntfy-sh = handleTest ./ntfy-sh.nix { };
+  ntfy-sh = runTest ./ntfy-sh.nix;
   ntfy-sh-migration = handleTest ./ntfy-sh-migration.nix { };
   ntpd = runTest ./ntpd.nix;
   ntpd-rs = runTest ./ntpd-rs.nix;
diff --git a/nixos/tests/ntfy-sh.nix b/nixos/tests/ntfy-sh.nix
index a2bf0d6e4faa..0b5025823454 100644
--- a/nixos/tests/ntfy-sh.nix
+++ b/nixos/tests/ntfy-sh.nix
@@ -1,42 +1,40 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "ntfy-sh";
+{ pkgs, ... }:
+{
+  name = "ntfy-sh";
 
-    nodes.machine =
-      { ... }:
-      {
-        services.ntfy-sh.enable = true;
-        services.ntfy-sh.settings.base-url = "http://localhost:2586";
+  nodes.machine =
+    { ... }:
+    {
+      services.ntfy-sh.enable = true;
+      services.ntfy-sh.settings.base-url = "http://localhost:2586";
 
-        # Create a user with user:123
-        services.ntfy-sh.environmentFile = pkgs.writeText "ntfy.env" ''
-          NTFY_AUTH_DEFAULT_ACCESS='deny-all'
-          NTFY_AUTH_USERS='user:$2a$12$W2v7IQhkayvJOYRpg6YEruxj.jUO3R2xQOU7s1vC3HzLLB9gSKJ9.:user'
-          NTFY_AUTH_ACCESS='user:test:rw'
-        '';
-      };
+      # Create a user with user:123
+      services.ntfy-sh.environmentFile = pkgs.writeText "ntfy.env" ''
+        NTFY_AUTH_DEFAULT_ACCESS='deny-all'
+        NTFY_AUTH_USERS='user:$2a$12$W2v7IQhkayvJOYRpg6YEruxj.jUO3R2xQOU7s1vC3HzLLB9gSKJ9.:user'
+        NTFY_AUTH_ACCESS='user:test:rw'
+      '';
+    };
 
-    testScript = ''
-      import json
+  testScript = ''
+    import json
 
-      msg = "Test notification"
+    msg = "Test notification"
 
-      machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("multi-user.target")
 
-      machine.wait_for_open_port(2586)
+    machine.wait_for_open_port(2586)
 
-      machine.succeed(f"curl -u user:1234 -d '{msg}' localhost:2586/test")
+    machine.succeed(f"curl -u user:1234 -d '{msg}' localhost:2586/test")
 
-      # If we have a user, receive a message
-      notif = json.loads(machine.succeed("curl -u user:1234 -s localhost:2586/test/json?poll=1"))
-      assert msg == notif["message"], "Wrong message"
+    # If we have a user, receive a message
+    notif = json.loads(machine.succeed("curl -u user:1234 -s localhost:2586/test/json?poll=1"))
+    assert msg == notif["message"], "Wrong message"
 
-      # If we have no user, we should get forbidden, making sure the default access config works
-      notif = json.loads(machine.succeed("curl -s localhost:2586/test/json?poll=1"))
-      assert 403 == notif["http"], f"Should return 403, got {notif["http"]}"
+    # If we have no user, we should get forbidden, making sure the default access config works
+    notif = json.loads(machine.succeed("curl -s localhost:2586/test/json?poll=1"))
+    assert 403 == notif["http"], f"Should return 403, got {notif["http"]}"
 
-      machine.succeed("ntfy user list")
-    '';
-  }
-)
+    machine.succeed("ntfy user list")
+  '';
+}
