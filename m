From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixos/sshguard: extend `services` type, automatically handle socket activated sshd
Date: Sat, 18 Oct 2025 17:39:54 +0000
Message-ID: <453278.patch.ba3726f35e37@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/ba3726f35e37566a778621121427ae8f39e7b2a0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 84 ++++++++++++++++++--
 1 file changed, 78 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index b4351a1088d2..850adc0b1ec1 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -72,12 +72,82 @@ in
       };
 
       services = lib.mkOption {
-        default = [ "sshd" ];
-        example = [
-          "sshd"
-          "exim"
+        default = [
+          (
+            if config.services.openssh.startWhenNeeded then
+              {
+                name = "sshd-session";
+                type = "syslog-id";
+              }
+            else
+              {
+                name = "sshd.service";
+                type = "service-name";
+              }
+          )
         ];
-        type = lib.types.listOf lib.types.str;
+        defaultText = lib.literalExpression ''
+          [
+            (
+              if config.services.openssh.startWhenNeeded then
+                {
+                  name = "sshd-session";
+                  type = "syslog-id";
+                }
+              else
+                {
+                  name = "sshd.service";
+                  type = "service-name";
+                }
+            )
+          ]
+        '';
+        example = lib.literalExpression ''
+          [
+            (
+              if config.services.openssh.startWhenNeeded then
+                {
+                  name = "sshd-session";
+                  type = "syslog-id";
+                }
+              else
+                {
+                  name = "sshd.service";
+                  type = "service-name";
+                }
+            )
+            {
+              name = "exim.service";
+              type = "service-name";
+            }
+          ]
+        '';
+        type =
+          let
+            logTarget = lib.types.submodule {
+              options = {
+                name = lib.mkOption {
+                  description = "Syslog identifier or service unit pattern to include as a log target";
+                  type = lib.types.str;
+                  example = "sshd@*.service";
+                };
+                type = lib.mkOption {
+                  description = "Whether the log target is a syslog id or a servic unit pattern";
+                  type = lib.types.enum [
+                    "service-name"
+                    "syslog-id"
+                  ];
+                };
+              };
+            };
+
+            coerce = name: {
+              type = "service";
+              inherit name;
+            };
+          in
+          with lib.types;
+          listOf (coercedTo str coerce logTarget);
         description = ''
           Systemd services or syslog identifiers sshguard should receive logs of.
 
@@ -128,13 +198,15 @@ in
 
         ExecStart =
           let
+            logTargets = lib.partition ({ type, ... }: type == "service-name") cfg.services;
             args = lib.cli.toGNUCommandLineShell { } {
               all = true;
               follow = true;
               priority = "info";
               output = "cat";
               lines = 1;
-              unit = cfg.services;
+              unit = map (x: x.name) logTargets.right;
+              identifier = map (x: x.name) logTargets.wrong;
             };
           in
           if cfg.enableInspectableLogStream then
