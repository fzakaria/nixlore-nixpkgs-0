From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/continuwuity: remove user & group options
Date: Sat, 21 Nov 2026 19:00:01 +0000
Message-ID: <591420.patch.b770fc93e713@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420/commits/b770fc93e7137ce682fc270a531095fbcc213ac7
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/matrix/continuwuity.nix  | 54 +++++--------------
 1 file changed, 14 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
index dfa782fa01eb..125992da562d 100644
--- a/nixos/modules/services/matrix/continuwuity.nix
+++ b/nixos/modules/services/matrix/continuwuity.nix
@@ -6,8 +6,6 @@
 }:
 let
   cfg = config.services.matrix-continuwuity;
-  defaultUser = "continuwuity";
-  defaultGroup = "continuwuity";
 
   format = pkgs.formats.toml { };
   configFile = format.generate "continuwuity.toml" cfg.settings;
@@ -21,24 +19,22 @@ in
     nyabinary
     snaki
   ];
-  options.services.matrix-continuwuity = {
-    enable = lib.mkEnableOption "continuwuity";
 
-    user = lib.mkOption {
-      type = lib.types.nonEmptyStr;
-      description = ''
-        The user {command}`continuwuity` is run as.
-      '';
-      default = defaultUser;
-    };
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "matrix-continuwuity"
+      "user"
+    ] "Continuwuity uses a dynamic user")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "matrix-continuwuity"
+      "group"
+    ] "Continuwuity uses a dynamic group")
+  ];
 
-    group = lib.mkOption {
-      type = lib.types.nonEmptyStr;
-      description = ''
-        The group {command}`continuwuity` is run as.
-      '';
-      default = defaultGroup;
-    };
+  options.services.matrix-continuwuity = {
+    enable = lib.mkEnableOption "continuwuity";
 
     extraEnvironment = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
@@ -198,28 +194,8 @@ in
           Leave one of the two options unset or explicitly set them to `null`.
         '';
       }
-      {
-        assertion = cfg.user != defaultUser -> config ? users.users.${cfg.user};
-        message = "If `services.continuwuity.user` is changed, the configured user must already exist.";
-      }
-      {
-        assertion = cfg.group != defaultGroup -> config ? users.groups.${cfg.group};
-        message = "If `services.continuwuity.group` is changed, the configured group must already exist.";
-      }
     ];
 
-    users.users = lib.mkIf (cfg.user == defaultUser) {
-      ${defaultUser} = {
-        group = cfg.group;
-        home = cfg.settings.global.database_path;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == defaultGroup) {
-      ${defaultGroup} = { };
-    };
-
     systemd.services.continuwuity = {
       description = "Continuwuity Matrix Server";
       documentation = [ "https://continuwuity.org/" ];
@@ -236,8 +212,6 @@ in
         Type = "notify";
 
         DynamicUser = true;
-        User = cfg.user;
-        Group = cfg.group;
 
         # To avoid timing out during database migrations
         TimeoutStartSec = "10m";
