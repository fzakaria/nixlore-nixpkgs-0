From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] system76-scheduler: remove bcc from closure if execsnoop is disabled
Date: Mon, 21 Sep 2026 15:15:59 +0000
Message-ID: <565581.patch.29e4f80cf1b4@nixpkgs.nixlore.dev>
In-Reply-To: <565581@nixpkgs.nixlore.dev>
References: <565581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565581/commits/29e4f80cf1b4bf63c923fb3d8fd070d41c8f2ae1
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/system76-scheduler.nix        | 13 +++++++------
 pkgs/by-name/sy/system76-scheduler/package.nix      |  4 +++-
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 379e4a78c9e3..1614c2de4c4b 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -141,6 +141,7 @@ let
       )
     );
 
+  package = cfg.package.override { useExecsnoop = cfg.useExecsnoop; };
 in
 {
   options = {
@@ -283,8 +284,8 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-    services.dbus.packages = [ cfg.package ];
+    environment.systemPackages = [ package ];
+    services.dbus.packages = [ package ];
 
     systemd.services.system76-scheduler = {
       description = "Manage process priorities and CFS scheduler latencies for improved responsiveness on the desktop";
@@ -298,16 +299,16 @@ in
       serviceConfig = {
         Type = "dbus";
         BusName = "com.system76.Scheduler";
-        ExecStart = "${cfg.package}/bin/system76-scheduler daemon";
-        ExecReload = "${cfg.package}/bin/system76-scheduler daemon reload";
+        ExecStart = "${package}/bin/system76-scheduler daemon";
+        ExecReload = "${package}/bin/system76-scheduler daemon reload";
       };
     };
 
     environment.etc = mkMerge [
       (mkIf cfg.useStockConfig {
         # No custom settings: just use stock configuration with a fix for Pipewire
-        "system76-scheduler/config.kdl".source = "${cfg.package}/data/config.kdl";
-        "system76-scheduler/process-scheduler/00-dist.kdl".source = "${cfg.package}/data/pop_os.kdl";
+        "system76-scheduler/config.kdl".source = "${package}/data/config.kdl";
+        "system76-scheduler/process-scheduler/00-dist.kdl".source = "${package}/data/pop_os.kdl";
         "system76-scheduler/process-scheduler/01-fix-pipewire-paths.kdl".source =
           ../../../../pkgs/by-name/sy/system76-scheduler/01-fix-pipewire-paths.kdl;
       })
diff --git a/pkgs/by-name/sy/system76-scheduler/package.nix b/pkgs/by-name/sy/system76-scheduler/package.nix
index 791deab16cfd..e718b7acc88b 100644
--- a/pkgs/by-name/sy/system76-scheduler/package.nix
+++ b/pkgs/by-name/sy/system76-scheduler/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   bcc,
   dbus,
+
+  useExecsnoop ? true,
 }:
 
 let
@@ -32,7 +34,7 @@ rustPlatform.buildRustPackage {
     pipewire
   ];
 
-  env.EXECSNOOP_PATH = "${bcc}/bin/execsnoop";
+  env.EXECSNOOP_PATH = if useExecsnoop then "${bcc}/bin/execsnoop" else null;
 
   # tests don't build
   doCheck = false;
