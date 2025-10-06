From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/users-groups: unify home directory creation
Date: Mon, 06 Oct 2025 20:53:46 +0000
Message-ID: <449251.patch.d0263bd9f8d7@nixpkgs.nixlore.dev>
In-Reply-To: <449251@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251/commits/d0263bd9f8d7b038d30ab79da03f563bccf09444
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic for creating user home directories was duplicated across the
users-groups, userborn, and sysusers modules.

This commit centralizes the logic into the users-groups module,
removing redundancy and improving maintainability. The implementation
now uses the structured `systemd.tmpfiles.settings` format.
---
 nixos/modules/config/users-groups.nix         | 14 ++++++++++---
 nixos/modules/services/system/userborn.nix    | 20 -------------------
 .../modules/system/boot/systemd/sysusers.nix  | 14 -------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 9ad59f2afad8..af021f573cd1 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -891,9 +891,17 @@ in
         else
           ""; # keep around for backwards compatibility
 
-      systemd.tmpfiles.rules = lib.mapAttrsToList (
-        _: user: "d '${user.home}' ${user.homeMode} ${user.name} ${user.group} - -"
-      ) (lib.filterAttrs (_: user: user.createHome && user.enable) cfg.users);
+      systemd.tmpfiles.settings."10-nixos-homedirs" =
+        lib.mapAttrs'
+          (_: user: {
+            name = user.home;
+            value.d = {
+              inherit (user) group;
+              mode = user.homeMode;
+              user = user.name;
+            };
+          })
+          (lib.filterAttrs (_: user: user.createHome && user.enable && user.home != "/var/empty") cfg.users);
 
       systemd.services.linger-users = lib.mkIf ((length lingeringUsers) > 0) {
         wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 96c0e6f65ae7..d6d38ed0fa58 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -93,26 +93,6 @@ in
 
     systemd = {
 
-      # Create home directories, do not create /var/empty even if that's a user's
-      # home.
-      tmpfiles.settings.home-directories =
-        lib.mapAttrs'
-          (
-            username: opts:
-            lib.nameValuePair (toString opts.home) {
-              d = {
-                mode = opts.homeMode;
-                user = opts.name;
-                inherit (opts) group;
-              };
-            }
-          )
-          (
-            lib.filterAttrs (
-              _username: opts: opts.enable && opts.createHome && opts.home != "/var/empty"
-            ) userCfg.users
-          );
-
       services.userborn = {
         wantedBy = [ "sysinit.target" ];
         requiredBy = [ "sysinit-reactivation.target" ];
diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index c2d8b7cc373e..289486763235 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -99,20 +99,6 @@ in
     }) systemUsers;
 
     systemd = {
-
-      # Create home directories, do not create /var/empty even if that's a user's
-      # home.
-      tmpfiles.settings.home-directories = lib.mapAttrs' (
-        username: opts:
-        lib.nameValuePair opts.home {
-          d = {
-            mode = opts.homeMode;
-            user = username;
-            group = opts.group;
-          };
-        }
-      ) (lib.filterAttrs (_username: opts: opts.home != "/var/empty") systemUsers);
-
       # Create uid/gid marker files for those without an explicit id
       tmpfiles.settings.nixos-uid = lib.mapAttrs' (
         username: opts:
