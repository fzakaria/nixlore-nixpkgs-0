From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/ups: use notify service type instead of forking
Date: Wed, 10 Jun 2026 03:16:11 +0000
Message-ID: <530197.patch.9feaa4d1f677@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197/commits/9feaa4d1f67706eb7307bc490896a0face1a5fb7
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 6995c9fe03d9..babddc2ac868 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -606,14 +606,15 @@ in
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
-          Type = "forking";
+          Type = "notify-reload";
           ExecStartPre = "${createUpsmonConf}";
-          ExecStart = "${cfg.package}/sbin/upsmon -u ${cfg.upsmon.user}";
-          ExecReload = "${cfg.package}/sbin/upsmon -c reload";
+          ExecStart = "${cfg.package}/sbin/upsmon -F -u ${cfg.upsmon.user}";
           LoadCredential = lib.mapAttrsToList (
             name: monitor: "upsmon_password_${name}:${monitor.passwordFile}"
           ) cfg.upsmon.monitor;
           Slice = "system-ups.slice";
+          NotifyAccess = "all";
+          PIDFile = "/run/upsmon.pid";
         };
         environment = envVars;
       };
@@ -632,15 +633,16 @@ in
         ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
-          Type = "forking";
+          Type = "notify-reload";
           ExecStartPre = "${createUpsdUsers}";
           # TODO: replace 'root' by another username.
-          ExecStart = "${cfg.package}/sbin/upsd -u root";
-          ExecReload = "${cfg.package}/sbin/upsd -c reload";
+          ExecStart = "${cfg.package}/sbin/upsd -FF -u root";
           LoadCredential = lib.mapAttrsToList (
             name: user: "upsdusers_password_${name}:${user.passwordFile}"
           ) cfg.users;
           Slice = "system-ups.slice";
+          NotifyAccess = "main";
+          PIDFile = "/var/lib/nut/upsd.pid";
         };
         environment = envVars;
         restartTriggers = [
