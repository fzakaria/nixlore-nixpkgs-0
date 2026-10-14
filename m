From: "Peter Makholm" <peter@makholm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/labwc: add withUWSM setting
Date: Wed, 14 Oct 2026 14:06:56 +0000
Message-ID: <574018.patch.98b228f19334@nixpkgs.nixlore.dev>
In-Reply-To: <574018@nixpkgs.nixlore.dev>
References: <574018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574018/commits/98b228f19334840cec2762ddbf111b96d1decec5
X-GitHub-Login: pmakholm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/labwc.nix | 31 ++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
index d7477b8f2fcd..95a593323b3f 100644
--- a/nixos/modules/programs/wayland/labwc.nix
+++ b/nixos/modules/programs/wayland/labwc.nix
@@ -14,6 +14,17 @@ in
   options.programs.labwc = {
     enable = lib.mkEnableOption "labwc";
     package = lib.mkPackageOption pkgs "labwc" { };
+
+    withUWSM = lib.mkEnableOption null // {
+      default = false;
+      example = true;
+      description = ''
+        Launch labwc with the UWSM (Universal Wayland Session Manager) session manager.
+        This has improved systemd support and is recommended for most users.
+        This automatically starts appropriate targets like `graphical-session.target`,
+        and `wayland-wm@labwc.service`.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -25,10 +36,26 @@ in
           "wlr"
           "gtk"
         ];
+      }
+
+      (lib.mkIf (cfg.withUWSM) {
+        programs.uwsm.enable = true;
 
-        # To make a labwc session available for certain DMs like SDDM
+        # Configure UWSM to launch labwc from a display manager
+        programs.uwsm.waylandCompositors = {
+          labwc = {
+            prettyName = "labwc";
+            comment = "Lab Wayland Compositor managed by UWSM";
+            binPath = "/run/current-system/sw/bin/labwc";
+          };
+        };
+      })
+
+      (lib.mkIf (!cfg.withUWSM) {
+        # Make a plain labwc session available for display managers
         services.displayManager.sessionPackages = [ cfg.package ];
-      }
+      })
+
       (import ./wayland-session.nix { inherit lib pkgs; })
     ]
   );
