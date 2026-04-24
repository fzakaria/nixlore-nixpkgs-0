From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/usbguard: configurable audit backend
Date: Fri, 24 Apr 2026 00:54:41 +0000
Message-ID: <512952.patch.f6ff6fdba928@nixpkgs.nixlore.dev>
In-Reply-To: <512952@nixpkgs.nixlore.dev>
References: <512952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512952/commits/f6ff6fdba9287840188dd0ce37740a57643932f8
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
