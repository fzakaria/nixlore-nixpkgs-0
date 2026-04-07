From: "Prunkles" <prunkles@pawuq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault-agent: add `serviceName` for better overriding
Date: Tue, 07 Apr 2026 07:42:37 +0000
Message-ID: <507512.patch.ef467ba33421@nixpkgs.nixlore.dev>
In-Reply-To: <507512@nixpkgs.nixlore.dev>
References: <507512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507512/commits/ef467ba334212765694756cf63267fd463abccc9
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vault-agent.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index 98c692ca8eb5..e16e564afedd 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -21,7 +21,7 @@ let
         with lib.types;
         attrsOf (
           submodule (
-            { name, ... }:
+            { name, config, ... }:
             {
               options = {
                 enable = lib.mkEnableOption "this ${flavour} instance" // {
@@ -46,13 +46,20 @@ let
                   '';
                 };
 
+                serviceName = lib.mkOption {
+                  type = types.str;
+                  default = "${flavour}-${name}";
+                  defaultText = "${flavour}-<name>";
+                  description = "Systemd service name";
+                };
+
                 settings = lib.mkOption {
                   type = types.submodule {
                     freeformType = format.type;
 
                     options = {
                       pid_file = lib.mkOption {
-                        default = "/run/${flavour}-${name}/pid";
+                        default = "/run/${config.serviceName}/pid";
                         type = types.str;
                         description = ''
                           Path to use for the pid file.
@@ -106,7 +113,7 @@ let
       serviceConfig = {
         User = instance.user;
         Group = instance.group;
-        RuntimeDirectory = "${flavour}-${name}";
+        RuntimeDirectory = instance.serviceName;
         ExecStart = "${lib.getExe instance.package} ${
           lib.optionalString (flavour == "vault-agent") "agent"
         } -config ${configFile}";
@@ -136,7 +143,7 @@ in
         lib.mkIf (cfg.instances != { }) {
           systemd.services = lib.mapAttrs' (
             name: instance:
-            lib.nameValuePair "${flavour}-${name}" (createAgentInstance {
+            lib.nameValuePair instance.serviceName (createAgentInstance {
               inherit name instance flavour;
             })
           ) cfg.instances;
