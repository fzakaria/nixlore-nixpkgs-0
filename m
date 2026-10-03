From: "Bradley Nelson" <bradley@nel.family>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/frigate: test custom database locations
Date: Sat, 03 Oct 2026 19:51:09 +0000
Message-ID: <569945.patch.7f62780a60b7@nixpkgs.nixlore.dev>
In-Reply-To: <569945@nixpkgs.nixlore.dev>
References: <569945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569945/commits/7f62780a60b7dbd5400dc6da2a0662d467a01849
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add two containers that place the database outside of the state
directory, once in /srv and once below /home, and check that frigate
creates it there and that ProtectHome is only disabled for the latter.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/frigate.nix | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
index ca6fc5a5c621..6f64ec2e7c2d 100644
--- a/nixos/tests/frigate.nix
+++ b/nixos/tests/frigate.nix
@@ -4,6 +4,32 @@
   ...
 }:
 
+let
+  # Frigate configured with a custom database location, the directory must be provided by the admin
+  withDatabaseAt = directory: {
+    services.frigate = {
+      enable = true;
+      hostname = "localhost";
+      settings = {
+        mqtt.enabled = false;
+        database.path = "${directory}/frigate.db";
+        cameras.test.ffmpeg.inputs = [
+          {
+            path = "http://127.0.0.1:8080";
+            roles = [ "detect" ];
+          }
+        ];
+        detect.enabled = false;
+      };
+    };
+
+    systemd.tmpfiles.settings."10-frigate-database".${directory}.d = {
+      user = "frigate";
+      group = "frigate";
+      mode = "0750";
+    };
+  };
+in
 {
   name = "frigate";
   meta = { inherit (pkgs.frigate.meta) maintainers; };
@@ -53,6 +79,10 @@
 
       environment.systemPackages = with pkgs; [ httpie ];
     };
+
+    customdb = withDatabaseAt "/srv/frigate";
+
+    homedb = withDatabaseAt "/home/frigate";
   };
 
   testScript = ''
@@ -79,5 +109,16 @@
     machine.wait_for_file("/var/cache/frigate/test@*.mp4")
 
     machine.log(machine.execute("systemd-analyze security frigate.service | grep -v ✓")[1])
+
+    # database outside the state directory
+    for (m, directory) in [(customdb, "/srv/frigate"), (homedb, "/home/frigate")]:
+      with subtest(f"database in {directory}"):
+        m.wait_for_unit("frigate.service")
+        m.wait_for_open_port(5001)
+        m.wait_for_file(f"{directory}/frigate.db")
+        m.fail("test -e /var/lib/frigate/frigate.db")
+
+    customdb.succeed("systemctl show -p ProtectHome frigate.service | grep -q ProtectHome=yes")
+    homedb.succeed("systemctl show -p ProtectHome frigate.service | grep -q ProtectHome=no")
   '';
 }
