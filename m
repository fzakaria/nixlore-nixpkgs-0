From: "david" <david@glaesle.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auditd: reload on configuration changes
Date: Tue, 08 Dec 2026 16:29:15 +0000
Message-ID: <599478.patch.62e3a6676f13@nixpkgs.nixlore.dev>
In-Reply-To: <599478@nixpkgs.nixlore.dev>
References: <599478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599478/commits/62e3a6676f1356fa35c9820df24ef90214de1fc1
X-GitHub-Login: dav354
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (OpenAI gpt-6.2-sol)
---
 nixos/modules/security/auditd.nix |  4 ++++
 nixos/tests/audit.nix             | 11 ++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index d971b5db2e86..177eefca9f44 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -261,7 +261,11 @@ in
     systemd.services.auditd = {
       wantedBy = [ "multi-user.target" ];
 
+      # The upstream unit refuses manual stops, so reload when configuration changes.
+      reloadTriggers = [ (builtins.toJSON { inherit (cfg) settings plugins; }) ];
+
       serviceConfig = {
+        ExecReload = "${lib.getExe' cfg.package "auditctl"} --signal reload";
         # https://github.com/linux-audit/audit-userspace/pull/501
         # set up audit directories using systemd service instead of tmpfiles
         LogsDirectory = "audit";
diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
index d3fc558aeec8..08ff2c310883 100644
--- a/nixos/tests/audit.nix
+++ b/nixos/tests/audit.nix
@@ -20,12 +20,13 @@
         };
         security.auditd = {
           enable = true;
-          plugins.af_unix.active = true;
           plugins.syslog.active = true;
           # plugins.remote.active = true; # needs configuring a remote server for logging
           # plugins.filter.active = true; # needs configuring allowlist/denylist
         };
 
+        specialisation.enable-audit-socket.configuration.security.auditd.plugins.af_unix.active = true;
+
         environment.systemPackages = [ pkgs.hello ];
       };
   };
@@ -39,8 +40,12 @@
       t.assertIn("enabled 1", audit_status)
       t.assertIn("backlog_limit 512", audit_status)
 
-    with subtest("unix socket plugin activated"):
-      machine.succeed("stat /run/audit/audispd_events")
+    with subtest("Plugin changes reload auditd without restarting it"):
+      main_pid = machine.succeed("systemctl show -p MainPID --value auditd.service")
+      machine.succeed("test ! -S /run/audit/audispd_events")
+      machine.succeed("/run/booted-system/specialisation/enable-audit-socket/bin/switch-to-configuration test")
+      machine.wait_until_succeeds("test -S /run/audit/audispd_events")
+      t.assertEqual(machine.succeed("systemctl show -p MainPID --value auditd.service"), main_pid)
 
     with subtest("Custom rule produces audit traces"):
       machine.succeed("hello")
