From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-ca: add user, group options
Date: Sat, 08 Aug 2026 15:11:12 +0000
Message-ID: <550511.patch.920f08caa879@nixpkgs.nixlore.dev>
In-Reply-To: <550511@nixpkgs.nixlore.dev>
References: <550511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550511/commits/920f08caa879709fad87923094d16e3d7b161c32
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 28 +++++++++++++++------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index d92900b7220b..39e3e5e926e9 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -16,6 +16,16 @@ in
       enable = lib.mkEnableOption "the smallstep certificate authority server";
       openFirewall = lib.mkEnableOption "opening the certificate authority server port";
       package = lib.mkPackageOption pkgs "step-ca" { };
+      user = lib.mkOption {
+        type = lib.types.nonEmptyStr;
+        default = "step-ca";
+        description = "User to run step-ca as.";
+      };
+      group = lib.mkOption {
+        type = lib.types.nonEmptyStr;
+        default = "step-ca";
+        description = "Primary group for the step-ca user.";
+      };
       address = lib.mkOption {
         type = lib.types.str;
         example = "127.0.0.1";
@@ -95,8 +105,8 @@ in
         };
         serviceConfig = {
           Type = "notify";
-          User = "step-ca";
-          Group = "step-ca";
+          User = cfg.user;
+          Group = cfg.group;
           UMask = "0077";
           Environment = "HOME=%S/step-ca";
           WorkingDirectory = ""; # override upstream
@@ -126,13 +136,17 @@ in
         };
       };
 
-      users.users.step-ca = {
-        home = "/var/lib/step-ca";
-        group = "step-ca";
-        isSystemUser = true;
+      users.users = lib.mkIf (cfg.user == "step-ca") {
+        step-ca = {
+          home = "/var/lib/step-ca";
+          group = "step-ca";
+          isSystemUser = true;
+        };
       };
 
-      users.groups.step-ca = { };
+      users.groups = lib.mkIf (cfg.group == "step-ca") {
+        step-ca = { };
+      };
 
       networking.firewall = lib.mkIf cfg.openFirewall {
         allowedTCPPorts = [ cfg.port ];
