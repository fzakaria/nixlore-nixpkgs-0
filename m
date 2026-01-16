From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/kea: add option to include database CLI tools in PATH
Date: Fri, 16 Jan 2026 18:06:48 +0000
Message-ID: <480768.patch.34692c03517f@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768/commits/34692c03517f6cee99bcdd60a2c929ee94fabc7f
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kea.nix | 30 ++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 6612de82ffec..59260e7f53fa 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -29,6 +29,23 @@ let
       DhcpDdns = cfg.dhcp-ddns.settings;
     }
   );
+
+  dbLibraries = [
+    "libdhcp_pgsql.so"
+    "libdhcp_mysql.so"
+  ];
+  mkEnableDatabaseOption =
+    srv:
+    lib.mkOption {
+      type = lib.types.bool;
+      default = lib.any (hook: lib.elem (hook.library or "") dbLibraries) (
+        cfg.${srv}.settings.hooks-libraries or [ ]
+      );
+      defaultText = lib.literalExpression ''
+        lib.any (hook: lib.elem (hook.library or "") ${toString dbLibraries}) (cfg.${srv}.settings.hooks-libraries or [ ]);
+      '';
+      description = "Enable utilities required for database support.";
+    };
 in
 {
   imports = [
@@ -101,6 +118,8 @@ in
               Kea DHCP4 configuration as an attribute set, see <https://kea.readthedocs.io/en/kea-${cfg.package.version}/arm/dhcp4-srv.html>.
             '';
           };
+
+          enableDatabase = mkEnableDatabaseOption "dhcp4";
         };
       };
     };
@@ -167,6 +186,8 @@ in
               Kea DHCP6 configuration as an attribute set, see <https://kea.readthedocs.io/en/kea-${cfg.package.version}/arm/dhcp6-srv.html>.
             '';
           };
+
+          enableDatabase = mkEnableDatabaseOption "dhcp6";
         };
       };
     };
@@ -254,7 +275,10 @@ in
     lib.mkIf (cfg.dhcp4.enable || cfg.dhcp6.enable || cfg.dhcp-ddns.enable) (
       lib.mkMerge [
         {
-          environment.systemPackages = [ cfg.package ];
+          environment.systemPackages = [
+            cfg.package
+          ]
+          ++ lib.optionals (cfg.dhcp4.enableDatabase || cfg.dhcp6.enableDatabase) [ cfg.package.db ];
 
           users.users.kea = {
             isSystemUser = true;
@@ -293,6 +317,8 @@ in
 
             environment = commonEnvironment;
 
+            path = lib.optionals cfg.dhcp4.enableDatabase [ cfg.package.db ];
+
             restartTriggers = [
               dhcp4Config
             ];
@@ -350,6 +376,8 @@ in
 
             environment = commonEnvironment;
 
+            path = lib.optionals cfg.dhcp6.enableDatabase [ cfg.package.db ];
+
             restartTriggers = [
               dhcp6Config
             ];
