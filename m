From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/usbguard: configurable audit backend
Date: Wed, 11 Mar 2026 22:56:33 +0000
Message-ID: <499067.patch.a34d08227843@nixpkgs.nixlore.dev>
In-Reply-To: <499067@nixpkgs.nixlore.dev>
References: <499067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499067/commits/a34d08227843d6dea212012b0c5295a437fddd12
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/usbguard.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index ef06910b1497..04a934116c48 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -35,6 +35,7 @@ let
     IPCAllowedGroups=${lib.concatStringsSep " " cfg.IPCAllowedGroups}
     IPCAccessControlFiles=/var/lib/usbguard/IPCAccessControl.d/
     DeviceRulesWithPort=${lib.boolToString cfg.deviceRulesWithPort}
+    AuditBackend=${cfg.AuditBackend}
     # HACK: that way audit logs still land in the journal
     AuditFilePath=/dev/null
   '';
@@ -167,6 +168,15 @@ in
         '';
       };
 
+      AuditBackend = lib.mkOption {
+        type = lib.types.enum ["FileAudit" "LinuxAudit"];
+        default = "FileAudit";
+        example = "LinuxAudit";
+        description = ''
+          USBGuard audit events log backend.
+        '';
+      };
+
       deviceRulesWithPort = lib.mkOption {
         type = lib.types.bool;
         default = false;
