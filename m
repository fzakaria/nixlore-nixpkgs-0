From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/uwsm: don't set sessionPackages if no waylandCompositors were defined
Date: Thu, 25 Dec 2025 18:21:44 +0000
Message-ID: <474174.patch.bcec3c1b54e5@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174/commits/bcec3c1b54e5518def4ad335a8ab5134f0f015eb
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/uwsm.nix | 49 ++++++++++++++-----------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index ee61c2ebad3e..966264a3a0fd 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -110,30 +110,35 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
-    environment.pathsToLink = [ "/share/uwsm" ];
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+        systemd.packages = [ cfg.package ];
+        environment.pathsToLink = [ "/share/uwsm" ];
 
-    # UWSM recommends dbus broker for better compatibility
-    services.dbus.implementation = "broker";
+        # UWSM recommends dbus broker for better compatibility
+        services.dbus.implementation = "broker";
 
-    services.displayManager = {
-      enable = true;
-      sessionPackages = lib.mapAttrsToList (
-        name: value:
-        mk_uwsm_desktop_entry {
-          inherit name;
-          inherit (value)
-            prettyName
-            comment
-            binPath
-            extraArgs
-            ;
-        }
-      ) cfg.waylandCompositors;
-    };
-  };
+        services.displayManager.enable = true;
+      }
+
+      (lib.mkIf cfg.waylandCompositors != {} {
+        services.displayManager.sessionPackages = lib.mapAttrsToList (
+          name: value:
+          mk_uwsm_desktop_entry {
+            inherit name;
+            inherit (value)
+              prettyName
+              comment
+              binPath
+              extraArgs
+              ;
+          }
+        ) cfg.waylandCompositors;
+      })
+    ]
+  );
 
   meta.maintainers = with lib.maintainers; [
     johnrtitor
