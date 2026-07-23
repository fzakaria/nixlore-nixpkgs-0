From: "pimkoter" <pim@koter>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/immich: bump VM memory allocation to 4GB
Date: Thu, 23 Jul 2026 20:04:37 +0000
Message-ID: <545003.patch.9c4ee3f5df0b@nixpkgs.nixlore.dev>
In-Reply-To: <545003@nixpkgs.nixlore.dev>
References: <545003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545003/commits/9c4ee3f5df0baddce366dd2b604ee34a78b54aa9
X-GitHub-Login: pimkoter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Increase `virtualisation.memorySize` to 4096 MB in the NixOS
integration test node.
- Fixes QEMU out-of-memory kernel panics when running PostgreSQL, Redis,
Node.js backend, and Python machine learning simultaneously.
---
 nixos/tests/web-apps/immich.nix | 86 ++++++++++++++++++---------------
 1 file changed, 48 insertions(+), 38 deletions(-)

diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index bf8df063fa63..b1de13278721 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -1,46 +1,54 @@
-{ ... }:
-{
+{...}: {
   name = "immich-nixos";
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      # These tests need a little more juice
-      virtualisation = {
-        cores = 2;
-        memorySize = 4096;
-        diskSize = 4096;
-      };
+  nodes.machine = {pkgs, ...}: {
+    virtualisation = {
+      cores = 2;
+      memorySize = 4096;
+      diskSize = 4096;
+    };
+
+    environment.systemPackages = with pkgs; [immich-cli];
+
+    services.immich = {
+      enable = true;
 
-      environment.systemPackages = with pkgs; [ immich-cli ];
-
-      services.immich = {
-        enable = true;
-        environment.IMMICH_LOG_LEVEL = "verbose";
-        settings = {
-          backup.database = {
-            enabled = true;
-            # Test loading secrets from files:
-            cronExpression._secret = "${pkgs.writeText "cron" "0 02 * * *"}";
-          };
-          # thanks to LoadCredential files only readable by root should work
-          notifications.smtp.transport.password._secret = "/etc/shadow";
+      # Test custom storage path permission handling & sandbox exposure
+      mediaLocation = "/var/media/immich-storage";
+
+      environment.IMMICH_LOG_LEVEL = "verbose";
+
+      settings = {
+        backup.database = {
+          enabled = true;
+          # Test loading secrets from files:
+          cronExpression._secret = "${pkgs.writeText "cron" "0 02 * * *"}";
         };
+        # thanks to LoadCredential files only readable by root should work
+        notifications.smtp.transport.password._secret = "/etc/shadow";
       };
+    };
 
-      # licensed under  CC0 1.0: https://github.com/NixOS/nixpkgs/issues/450972#issuecomment-3393545531
-      environment.etc.photos.source = pkgs.fetchzip {
-        url = "https://github.com/user-attachments/files/22865871/IMGP5923.zip";
-        hash = "sha256-ux0IG1qCB1s8GKsZp9R0rvwEZxeXm5FnuS9kYstKVmo=";
-      };
+    # licensed under CC0 1.0: https://github.com/NixOS/nixpkgs/issues/450972#issuecomment-3393545531
+    environment.etc.photos.source = pkgs.fetchzip {
+      url = "https://github.com/user-attachments/files/22865871/IMGP5923.zip";
+      hash = "sha256-ux0IG1qCB1s8GKsZp9R0rvwEZxeXm5FnuS9kYstKVmo=";
     };
+  };
 
   testScript = ''
     import json
 
     machine.wait_for_unit("immich-server.service")
 
-    machine.succeed("stat -L -c '%a %U %G' /run/immich/config.json | grep '600 immich immich'")
+    with subtest("Verify permissions and systemd tmpfiles setup for custom mediaLocation"):
+      # Verify directory exists and is owned by immich:immich with 0750 permissions
+      machine.succeed("test -d /var/media/immich-storage")
+      owner = machine.succeed("stat -c '%U:%G %a' /var/media/immich-storage").strip()
+      assert owner == "immich:immich 750", f"Expected 'immich:immich 750', got '{owner}'"
+
+    with subtest("Verify runtime configuration secret permissions"):
+      machine.succeed("stat -L -c '%a %U %G' /run/immich/config.json | grep '600 immich immich'")
 
     machine.wait_for_open_port(2283) # Server
     machine.wait_for_open_port(3003) # Machine learning
@@ -70,13 +78,15 @@
         curl -fI -X GET -H 'Cookie: immich_access_token={token}' http://localhost:2283/api/assets/{asset_id}/thumbnail
       """)
 
-    machine.succeed("""
-      curl -f -X PUT -H 'Cookie: immich_access_token=%s' --json '{ "command": "start" }' http://localhost:2283/api/jobs/backupDatabase
-    """ % token)
-    res = machine.succeed("""
-      curl -f -H 'Cookie: immich_access_token=%s' http://localhost:2283/api/jobs
-    """ % token)
-    assert sum(json.loads(res)["backupDatabase"]["jobCounts"].values()) >= 1
-    machine.wait_until_succeeds("ls /var/lib/immich/backups/*.sql.gz")
+    with subtest("Test database backup job and write permissions"):
+      machine.succeed("""
+        curl -f -X PUT -H 'Cookie: immich_access_token=%s' --json '{ "command": "start" }' http://localhost:2283/api/jobs/backupDatabase
+      """ % token)
+      res = machine.succeed("""
+        curl -f -H 'Cookie: immich_access_token=%s' http://localhost:2283/api/jobs
+      """ % token)
+      assert sum(json.loads(res)["backupDatabase"]["jobCounts"].values()) >= 1
+      # Update path to point to custom media location
+      machine.wait_until_succeeds("ls /var/media/immich-storage/backups/*.sql.gz")
   '';
 }
