From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/systemd-sysupdate: Fix update timer and service
Date: Wed, 02 Sep 2026 19:03:59 +0000
Message-ID: <559244.patch.80b6b5dad2d7@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244/commits/80b6b5dad2d7b4a6bc8202723a1e6d535e371e32
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/sysupdate.nix | 15 +++++++++++----
 nixos/tests/systemd-sysupdate.nix               | 15 ++++++++++++++-
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
index 91a165d7d5ab..e0356acf634e 100644
--- a/nixos/modules/system/boot/systemd/sysupdate.nix
+++ b/nixos/modules/system/boot/systemd/sysupdate.nix
@@ -131,18 +131,25 @@ in
     systemd.additionalUpstreamSystemUnits = [
       "systemd-sysupdate.service"
       "systemd-sysupdate.timer"
+      "systemd-sysupdate-update.service"
+      "systemd-sysupdate-update.timer"
       "systemd-sysupdate-reboot.service"
       "systemd-sysupdate-reboot.timer"
       "systemd-sysupdated.service"
     ];
 
-    systemd.services.systemd-sysupdated = {
-      aliases = [ "dbus-org.freedesktop.sysupdate1.service" ];
-      path = [ pkgs.gnupgMinimal ];
+    systemd.services = {
+      systemd-sysupdated = {
+        aliases = [ "dbus-org.freedesktop.sysupdate1.service" ];
+        path = [ pkgs.gnupgMinimal ];
+      };
+      systemd-sysupdate-update = {
+        path = [ pkgs.gnupgMinimal ];
+      };
     };
 
     systemd.timers = {
-      "systemd-sysupdate" = {
+      "systemd-sysupdate-update" = {
         wantedBy = [ "timers.target" ];
         timerConfig = cfg.timerConfig;
       };
diff --git a/nixos/tests/systemd-sysupdate.nix b/nixos/tests/systemd-sysupdate.nix
index 5ab5da738171..a3d22d51a9f9 100644
--- a/nixos/tests/systemd-sysupdate.nix
+++ b/nixos/tests/systemd-sysupdate.nix
@@ -40,6 +40,10 @@ in
     target = {
       systemd.sysupdate = {
         enable = true;
+        timerConfig = {
+          OnActiveSec = 0;
+          RandomizedDelaySec = 0;
+        };
         transfers = {
           "text-file" = {
             Source = {
@@ -60,10 +64,19 @@ in
   };
 
   testScript = ''
+    import datetime as dt
+
     server.wait_for_unit("nginx.service")
 
+    def update_done(_last_try: bool) -> bool:
+        info = target.get_unit_info("systemd-sysupdate-update.service")
+        return info["InactiveEnterTimestampMonotonic"] != "0"
+    retry(update_done, timeout=dt.timedelta(seconds=60))
+    assert "nixos" in target.wait_until_succeeds("cat /nixos_1.txt", timeout=dt.timedelta(seconds=5))
+    target.succeed("rm /nixos_1.txt");
+
     print(target.succeed("updatectl list"))
     target.succeed("updatectl update")
-    assert "nixos" in target.wait_until_succeeds("cat /nixos_1.txt", timeout=5)
+    assert "nixos" in target.wait_until_succeeds("cat /nixos_1.txt", timeout=dt.timedelta(seconds=5))
   '';
 }
