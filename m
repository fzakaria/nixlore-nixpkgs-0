From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove redundant `lib.mkOption` calls
Date: Sat, 04 Jul 2026 16:23:53 +0000
Message-ID: <538431.patch.a6a0a9c36782@nixpkgs.nixlore.dev>
In-Reply-To: <538431@nixpkgs.nixlore.dev>
References: <538431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538431/commits/a6a0a9c367820664d694c75ba428cc34c3ecf323
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/autostart.nix           |  4 ++--
 nixos/modules/programs/wayland/waybar.nix        |  8 +++-----
 nixos/modules/services/finance/taler/module.nix  |  4 +++-
 nixos/modules/services/misc/paperless.nix        |  4 +++-
 nixos/modules/services/web-apps/bookstack.nix    | 16 +++++++---------
 nixos/modules/services/web-apps/firefly-iii.nix  | 16 +++++++---------
 .../services/web-apps/speedtest-tracker.nix      | 16 +++++++---------
 7 files changed, 32 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
index 46c90ae1793a..393ff1a52661 100644
--- a/nixos/modules/config/xdg/autostart.nix
+++ b/nixos/modules/config/xdg/autostart.nix
@@ -7,7 +7,7 @@
   options.xdg.autostart = {
     enable =
       lib.mkEnableOption "auto-starting of desktop applications according to the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest)."
-      // lib.mkOption {
+      // {
         default = true;
       };
     install =
@@ -16,7 +16,7 @@
 
         These are handled by your desktop environment or [`systemd-xdg-autostart-generator`](https://www.freedesktop.org/software/systemd/man/latest/systemd-xdg-autostart-generator.html).
       ''
-      // lib.mkOption {
+      // {
         default = true;
       };
   };
diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
index 6e7199dbf425..4a9d2ea9fe7f 100644
--- a/nixos/modules/programs/wayland/waybar.nix
+++ b/nixos/modules/programs/wayland/waybar.nix
@@ -11,11 +11,9 @@ in
 {
   options.programs.waybar = {
     enable = lib.mkEnableOption "waybar, a highly customizable Wayland bar for Sway and Wlroots based compositors";
-    package =
-      lib.mkPackageOption pkgs "waybar" { }
-      // lib.mkOption {
-        apply = pkg: pkg.override { systemdSupport = true; };
-      };
+    package = lib.mkPackageOption pkgs "waybar" { } // {
+      apply = waybar: waybar.override { systemdSupport = true; };
+    };
     systemd.target = lib.mkOption {
       type = lib.types.str;
       description = ''
diff --git a/nixos/modules/services/finance/taler/module.nix b/nixos/modules/services/finance/taler/module.nix
index 844601b19a38..96a11b98b70c 100644
--- a/nixos/modules/services/finance/taler/module.nix
+++ b/nixos/modules/services/finance/taler/module.nix
@@ -13,7 +13,9 @@ in
 {
   # TODO turn this into a generic taler-like service thingy?
   options.services.taler = {
-    enable = lib.mkEnableOption "the GNU Taler system" // lib.mkOption { internal = true; };
+    enable = lib.mkEnableOption "the GNU Taler system" // {
+      internal = true;
+    };
     includes = lib.mkOption {
       type = lib.types.listOf lib.types.path;
       default = [ ];
diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index f7ca6c2717bc..2ddeabbf7117 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -294,7 +294,9 @@ in
         This sets `OMP_NUM_THREADS` to `1` in order to mitigate the issue. See
         https://github.com/NixOS/nixpkgs/issues/240591 for more information
       ''
-      // lib.mkOption { default = true; };
+      // {
+        default = true;
+      };
 
     environmentFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index ff913c306640..d09a3f8f6098 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -197,15 +197,13 @@ in
   options.services.bookstack = {
     enable = lib.mkEnableOption "BookStack: A platform to create documentation/wiki content built with PHP & Laravel";
 
-    package =
-      lib.mkPackageOption pkgs "bookstack" { }
-      // lib.mkOption {
-        apply =
-          bookstack:
-          bookstack.override (prev: {
-            dataDir = cfg.dataDir;
-          });
-      };
+    package = lib.mkPackageOption pkgs "bookstack" { } // {
+      apply =
+        bookstack:
+        bookstack.override (prev: {
+          dataDir = cfg.dataDir;
+        });
+    };
 
     user = lib.mkOption {
       default = defaultUser;
diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 8c88dcf1a561..cfbce3a169e3 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -109,15 +109,13 @@ in
       '';
     };
 
-    package =
-      lib.mkPackageOption pkgs "firefly-iii" { }
-      // lib.mkOption {
-        apply =
-          firefly-iii:
-          firefly-iii.override (prev: {
-            dataDir = cfg.dataDir;
-          });
-      };
+    package = lib.mkPackageOption pkgs "firefly-iii" { } // {
+      apply =
+        firefly-iii:
+        firefly-iii.override (prev: {
+          dataDir = cfg.dataDir;
+        });
+    };
 
     enableNginx = lib.mkOption {
       type = lib.types.bool;
diff --git a/nixos/modules/services/web-apps/speedtest-tracker.nix b/nixos/modules/services/web-apps/speedtest-tracker.nix
index 310fbb52012b..7c77271f6a68 100644
--- a/nixos/modules/services/web-apps/speedtest-tracker.nix
+++ b/nixos/modules/services/web-apps/speedtest-tracker.nix
@@ -92,15 +92,13 @@ in
 
     enable = lib.mkEnableOption "Speedtest Tracker: A self-hosted internet performance tracking application";
 
-    package =
-      lib.mkPackageOption pkgs "speedtest-tracker" { }
-      // lib.mkOption {
-        apply =
-          speedtest-tracker:
-          speedtest-tracker.override (prev: {
-            dataDir = cfg.dataDir;
-          });
-      };
+    package = lib.mkPackageOption pkgs "speedtest-tracker" { } // {
+      apply =
+        speedtest-tracker:
+        speedtest-tracker.override (prev: {
+          dataDir = cfg.dataDir;
+        });
+    };
 
     user = lib.mkOption {
       type = lib.types.str;
