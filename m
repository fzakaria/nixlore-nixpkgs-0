From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dms-shell: manage default dependency packages
Date: Mon, 14 Sep 2026 20:28:10 +0000
Message-ID: <563323.patch.e04507ca09a8@nixpkgs.nixlore.dev>
In-Reply-To: <563323@nixpkgs.nixlore.dev>
References: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323/commits/e04507ca09a8161081d811b14f98f2f6e0e91235
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  3 ++-
 nixos/modules/programs/wayland/dms-shell.nix  | 27 ++++++++++++-------
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 7c73dc519eb4..d6199f3bee1d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -285,7 +285,8 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
-- The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. These options only installed optional dependencies; install the required dependencies separately and configure their use in DankMaterialShell.
+- The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dms-shell.excludePackages`. Networking and calendar backends are configured separately.
+- `programs.dms-shell` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
 
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index fbb770e56890..ab65d81c1020 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -25,7 +26,6 @@ let
   ];
 
   builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
-
 in
 {
   imports = [
@@ -40,12 +40,12 @@ in
     (lib.mkRemovedOptionModule (path ++ [ "enableVPN" ])
       "Networking backends are detected by DMS at runtime. Configure the desired networking service separately."
     )
-    (lib.mkRemovedOptionModule (
-      path ++ [ "enableDynamicTheming" ]
-    ) "Install matugen separately to use DMS dynamic theming.")
-    (lib.mkRemovedOptionModule (
-      path ++ [ "enableAudioWavelength" ]
-    ) "Install cava separately to use the DMS audio visualizer.")
+    (lib.mkRemovedOptionModule (path ++ [ "enableDynamicTheming" ])
+      "matugen is included in the default DMS environment. Use programs.dms-shell.excludePackages to exclude it."
+    )
+    (lib.mkRemovedOptionModule (path ++ [ "enableAudioWavelength" ])
+      "cava is included in the default DMS environment. Use programs.dms-shell.excludePackages to exclude it."
+    )
     (lib.mkRemovedOptionModule (
       path ++ [ "enableCalendarEvents" ]
     ) "Install a supported calendar backend separately and select it in DMS settings.")
@@ -56,6 +56,12 @@ in
 
     package = mkPackageOption pkgs "dms-shell" { };
 
+    excludePackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      description = "Which packages DMS should exclude from its default environment.";
+    };
+
     systemd = {
       enable = mkOption {
         type = types.bool;
@@ -138,10 +144,12 @@ in
       path = lib.mkForce [ ];
     };
 
-    environment.systemPackages = [
+    environment.systemPackages = utils.removePackagesByName [
       cfg.package
       cfg.quickshell.package
-    ];
+      pkgs.matugen
+      pkgs.cava
+    ] cfg.excludePackages;
 
     environment.etc =
       mapAttrs'
@@ -155,7 +163,6 @@ in
           }) (filterAttrs (n: v: v.enable) cfg.plugins)
         );
 
-    services.power-profiles-daemon.enable = lib.mkDefault true;
     services.accounts-daemon.enable = lib.mkDefault true;
     hardware.i2c.enable = lib.mkDefault true;
     hardware.graphics.enable = lib.mkDefault true;
