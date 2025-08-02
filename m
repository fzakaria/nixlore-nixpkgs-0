From: "Dan Theriault" <dan@theriault.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/borgmatic: add ZFS hook support
Date: Sat, 02 Aug 2025 19:43:15 +0000
Message-ID: <430453.patch.ed24f80619f1@nixpkgs.nixlore.dev>
In-Reply-To: <430453@nixpkgs.nixlore.dev>
References: <430453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430453/commits/ed24f80619f10956500aa1abd7559ab9fc7418d6
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 44 ++++++++++++++++++---
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 632b7e6e72d9..9d99611cb1ec 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -56,6 +56,8 @@ let
       ) s.mysql_databases;
     });
 
+  requireZfs = s: s ? zfs;
+
   repository =
     with lib.types;
     submodule {
@@ -124,6 +126,9 @@ let
 
   anycfgRequiresSudo =
     requireSudo cfg.settings || lib.any requireSudo (lib.attrValues cfg.configurations);
+  anycfgRequiresZfs =
+    requireZfs cfg.settings || lib.any requireZfs (lib.attrValues cfg.configurations);
+  anycfgSnapshots = anycfgRequiresZfs;
 in
 {
   options.services.borgmatic = {
@@ -185,11 +190,40 @@ in
       environment.etc = configFiles;
 
       systemd.packages = [ pkgs.borgmatic ];
-      systemd.services.borgmatic.path = [ pkgs.coreutils ];
-      systemd.services.borgmatic.serviceConfig = lib.optionalAttrs anycfgRequiresSudo {
-        NoNewPrivileges = false;
-        CapabilityBoundingSet = "CAP_DAC_READ_SEARCH CAP_NET_RAW CAP_SETUID CAP_SETGID";
-      };
+      systemd.services.borgmatic.path = [
+        pkgs.coreutils
+      ]
+      ++ lib.optional anycfgSnapshots pkgs.util-linux
+      ++ lib.optional anycfgRequiresZfs config.boot.zfs.package;
+
+      systemd.services.borgmatic.serviceConfig = lib.mkMerge [
+        (lib.mkIf anycfgRequiresSudo {
+          NoNewPrivileges = false;
+          CapabilityBoundingSet = [
+            "CAP_DAC_READ_SEARCH"
+            "CAP_NET_RAW"
+            "CAP_SETUID"
+            "CAP_SETGID"
+          ];
+        })
+        (lib.mkIf anycfgSnapshots {
+          NoNewPrivileges = false;
+          CapabilityBoundingSet = [ "CAP_SYS_ADMIN" ];
+          # this next line is included in the latest upstream unit and should become unnecessary
+          SystemCallFilter = [
+            "@system-service"
+            "@mount"
+          ];
+        })
+        (lib.mkIf anycfgRequiresZfs {
+          PrivateDevices = false;
+          CapabilityBoundingSet = [
+            "CAP_SYS_RAWIO"
+            "CAP_DAC_OVERRIDE"
+          ];
+          ReadWritePaths = [ "/etc/zfs" ];
+        })
+      ];
 
       # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
       systemd.timers.borgmatic.wantedBy = [ "timers.target" ];
