From: "Adam Pyle" <adam@pyle.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual: Add user/group config to `actual` service
Date: Sat, 03 Jan 2026 09:35:33 +0000
Message-ID: <476539.patch.1e65f0305b86@nixpkgs.nixlore.dev>
In-Reply-To: <476539@nixpkgs.nixlore.dev>
References: <476539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476539/commits/1e65f0305b865eb833ac0aaf991a9d4664582fbe
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds configurable user and group config
- Add ExtraGroups for said configured user (allows access to resources like local ssl certs)
---
 nixos/modules/services/web-apps/actual.nix | 23 ++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index 0e0bd29c4236..859a2e584d22 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -26,6 +26,24 @@ in
     enable = mkEnableOption "actual, a privacy focused app for managing your finances";
     package = mkPackageOption pkgs "actual-server" { };
 
+    user = mkOption {
+      type = types.str;
+      default = "actual";
+      description = "User account under which actual runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "actual";
+      description = "Group under which actual runs.";
+    };
+
+    extraGroups = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "An array of additional groups for the actual user.";
+    };
+
     openFirewall = mkOption {
       default = false;
       type = types.bool;
@@ -81,8 +99,9 @@ in
       serviceConfig = {
         ExecStart = getExe cfg.package;
         DynamicUser = true;
-        User = "actual";
-        Group = "actual";
+        User = cfg.user;
+        Group = cfg.group;
+        SupplementaryGroups = cfg.extraGroups;
         StateDirectory = "actual";
         RuntimeDirectory = "actual";
         WorkingDirectory = dataDir;
