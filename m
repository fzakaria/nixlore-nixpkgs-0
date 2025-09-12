From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: create user and group
Date: Fri, 12 Sep 2025 10:05:35 +0000
Message-ID: <442324.patch.e4fd3218d1cd@nixpkgs.nixlore.dev>
In-Reply-To: <442324@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324/commits/e4fd3218d1cdc82dd669ec08b7605a9e08e8181a
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 23 +++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index e21deef91f33..48f7912df323 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -15,6 +15,18 @@ in
 
     package = mkPackageOption pkgs "lldap" { };
 
+    user = mkOption {
+      default = "lldap";
+      type = types.str;
+      description = "The name of the user of the systemd service.";
+    };
+
+    group = mkOption {
+      default = "lldap";
+      type = types.str;
+      description = "The name of the group of the systemd service.";
+    };
+
     environment = mkOption {
       type = with types; attrsOf str;
       default = { };
@@ -231,12 +243,17 @@ in
         StateDirectoryMode = "0750";
         WorkingDirectory = "%S/lldap";
         UMask = "0027";
-        User = "lldap";
-        Group = "lldap";
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
       };
       inherit (cfg) environment;
     };
+
+    users.groups."${cfg.group}" = { };
+    users.users."${cfg.user}" = {
+      isSystemUser = true;
+      group = cfg.group;
+    };
   };
 }
