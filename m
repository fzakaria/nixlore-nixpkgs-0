From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/audit: add `package` option
Date: Sat, 03 Jan 2026 12:15:43 +0000
Message-ID: <476568.patch.80187003fb89@nixpkgs.nixlore.dev>
In-Reply-To: <476568@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568/commits/80187003fb89242cf783f410bcbef80a0a5bedc2
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/audit.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/audit.nix b/nixos/modules/security/audit.nix
index 849ff57c662c..8ef3505952bf 100644
--- a/nixos/modules/security/audit.nix
+++ b/nixos/modules/security/audit.nix
@@ -41,6 +41,8 @@ in
         '';
       };
 
+      package = lib.mkPackageOption pkgs "audit" { };
+
       failureMode = lib.mkOption {
         type = lib.types.enum [
           "silent"
@@ -93,7 +95,7 @@ in
       "audit_backlog_limit=${toString cfg.backlogLimit}"
     ];
 
-    environment.systemPackages = [ pkgs.audit ];
+    environment.systemPackages = [ cfg.package ];
 
     # upstream contains a audit-rules.service, which uses augenrules.
     # That script does not handle cleanup correctly and insists on loading from /etc/audit.
@@ -119,12 +121,12 @@ in
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
-        ExecStart = "${lib.getExe' pkgs.audit "auditctl"} -R ${rules}/audit.rules";
+        ExecStart = "${lib.getExe' cfg.package "auditctl"} -R ${rules}/audit.rules";
         ExecStopPost = [
           # Disable auditing
-          "${lib.getExe' pkgs.audit "auditctl"} -e 0"
+          "${lib.getExe' cfg.package "auditctl"} -e 0"
           # Delete all rules
-          "${lib.getExe' pkgs.audit "auditctl"} -D"
+          "${lib.getExe' cfg.package "auditctl"} -D"
         ];
       };
     };
