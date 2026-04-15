From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Wed, 15 Apr 2026 16:17:57 +0000
Message-ID: <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
In-Reply-To: <510342@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342/commits/3d3e3dbfc4978884baee725ec3fb02d5d8661d71
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ids that were allocated and later freed only live in
/var/lib/nixos/{uid,gid}-map. userborn allocates from /etc/passwd
alone, so without this a new user could get a previously-used uid and
inherit file ownership.

Service has a ConditionPathExists on the uid-map and a sentinel under
/var/lib/userborn, so it runs at most once and is a no-op on fresh
installs.
---
 nixos/modules/services/system/userborn.nix | 41 ++++++++++++++++++++++
 nixos/tests/userborn-migration.nix         | 11 ++++++
 pkgs/by-name/us/userborn/package.nix       |  1 +
 3 files changed, 53 insertions(+)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index a6042c752c0d..515a664ccd4d 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -96,6 +96,20 @@ in
       '';
     };
 
+    importLegacyState = lib.mkOption {
+      type = lib.types.bool;
+      default = !cfg.static;
+      defaultText = lib.literalExpression "!config.services.userborn.static";
+      description = ''
+        Whether to include one-shot migration services that import the state
+        left behind by the perl activation script (`update-users-groups.pl`),
+        so id and subid allocations survive the switch to userborn.
+
+        Disable this if you want to keep the migration tooling out of your
+        system closure.
+      '';
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
@@ -141,6 +155,33 @@ in
             ) userCfg.users
           );
 
+      # One-shot import of update-users-groups.pl state. Runs before
+      # userborn so removed users' ids are reserved before allocation.
+      # Remove once the perl path has been gone for two releases.
+      services.userborn-import-legacy = lib.mkIf cfg.importLegacyState {
+        wantedBy = [ "sysinit.target" ];
+        requiredBy = [ "userborn.service" ];
+        before = [
+          "userborn.service"
+          "shutdown.target"
+        ];
+        after = [ "systemd-remount-fs.service" ];
+        conflicts = [ "shutdown.target" ];
+        unitConfig = {
+          Description = "Import legacy update-users-groups.pl state for userborn";
+          DefaultDependencies = false;
+          ConditionPathExists = [
+            "/var/lib/nixos/uid-map"
+            "!/var/lib/userborn"
+          ];
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = "${lib.getExe pkgs.userborn-import-legacy} --nogroup-gid ${toString config.ids.gids.nogroup} ${cfg.passwordFilesLocation}";
+        };
+      };
+
       services.userborn = lib.mkIf (!cfg.static) {
         wantedBy = [ "sysinit.target" ];
         requiredBy = [ "sysinit-reactivation.target" ];
diff --git a/nixos/tests/userborn-migration.nix b/nixos/tests/userborn-migration.nix
index f146de7aa61b..e4071b8608da 100644
--- a/nixos/tests/userborn-migration.nix
+++ b/nixos/tests/userborn-migration.nix
@@ -46,6 +46,13 @@
         services.userborn.enable = lib.mkForce true;
         users.users.intruder.enable = true;
       };
+
+      # The migration service must be removable from the closure.
+      userborn-without-import.configuration = {
+        services.userborn.enable = lib.mkForce true;
+        services.userborn.importLegacyState = false;
+        users.users.intruder.enable = true;
+      };
     };
   };
 
@@ -129,5 +136,9 @@
               "systemctl show -p ConditionResult userborn-import-legacy.service"
           ).strip()
           t.assertEqual(result, "ConditionResult=no")
+
+      with subtest("legacy import service can be excluded"):
+          switch("userborn-without-import")
+          machine.fail("systemctl cat userborn-import-legacy.service")
     '';
 }
diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index 2346a7a47f3d..f17bdc88ef9b 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests = {
       inherit (nixosTests)
         userborn
+        userborn-migration
         userborn-mutable-users
         userborn-mutable-etc
         userborn-immutable-users
