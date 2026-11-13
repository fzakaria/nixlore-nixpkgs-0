From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/thermald: follow upstream as much as possible
Date: Fri, 13 Nov 2026 08:57:24 +0000
Message-ID: <587565.patch.8fb42fbc74ff@nixpkgs.nixlore.dev>
In-Reply-To: <587565@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565/commits/8fb42fbc74ffa3d630ad498f1e9a0ebaf4c7436b
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Savyasachee Jha <genghizkhan91@hawkradius.com>
Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 nixos/modules/services/hardware/thermald.nix | 29 ++++++++++++++------
 pkgs/by-name/th/thermald/package.nix         |  2 +-
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
index 018340c322f2..06427c49abc2 100644
--- a/nixos/modules/services/hardware/thermald.nix
+++ b/nixos/modules/services/hardware/thermald.nix
@@ -8,6 +8,8 @@ let
   cfg = config.services.thermald;
 in
 {
+  meta.maintainers = with lib.maintainers; [ MuntasirSZN ];
+
   ###### interface
   options = {
     services.thermald = {
@@ -46,21 +48,30 @@ in
   ###### implementation
   config = lib.mkIf cfg.enable {
     services.dbus.packages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
 
     systemd.services.thermald = {
-      description = "Thermal Daemon Service";
       documentation = [ "man:thermald(8)" ];
       wantedBy = [ "multi-user.target" ];
+      aliases = [ "dbus-org.freedesktop.thermald.service" ];
+      startLimitBurst = 25;
+      startLimitIntervalSec = 150;
       serviceConfig = {
         PrivateNetwork = true;
-        ExecStart = ''
-          ${cfg.package}/sbin/thermald \
-            --no-daemon \
-            ${lib.optionalString cfg.debug "--loglevel=debug"} \
-            ${lib.optionalString cfg.ignoreCpuidCheck "--ignore-cpuid-check"} \
-            ${if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive"} \
-            --dbus-enable
-        '';
+        RestartSec = "5s";
+        ExecStart = [
+          ""
+          (lib.concatStringsSep " " (
+            [
+              "${cfg.package}/sbin/thermald"
+              "--systemd"
+              "--dbus-enable"
+              (if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive")
+            ]
+            ++ lib.optional cfg.debug "--loglevel=debug"
+            ++ lib.optional cfg.ignoreCpuidCheck "--ignore-cpuid-check"
+          ))
+        ];
       };
     };
   };
diff --git a/pkgs/by-name/th/thermald/package.nix b/pkgs/by-name/th/thermald/package.nix
index 71f66cb10692..606ad622d29b 100644
--- a/pkgs/by-name/th/thermald/package.nix
+++ b/pkgs/by-name/th/thermald/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "i686-linux"
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ MuntasirSZN ];
     mainProgram = "thermald";
   };
 })
