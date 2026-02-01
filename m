From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dysnomia: replace activation script
Date: Sun, 01 Feb 2026 12:22:57 +0000
Message-ID: <485919.patch.2cc3de7a161a@nixpkgs.nixlore.dev>
In-Reply-To: <485919@nixpkgs.nixlore.dev>
References: <485919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485919/commits/2cc3de7a161aa0f9d47be194344faf1ba0ab85b0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/475305
---
 nixos/modules/services/misc/dysnomia.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index acdc9c55555f..2d25c974296b 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -288,15 +288,9 @@ in
 
     boot.extraSystemdUnitPaths = [ "/etc/systemd-mutable/system" ];
 
-    system.activationScripts.dysnomia = ''
-      mkdir -p /etc/systemd-mutable/system
-      if [ ! -f /etc/systemd-mutable/system/dysnomia.target ]
-      then
-          ( echo "[Unit]"
-            echo "Description=Services that are activated and deactivated by Dysnomia"
-            echo "After=final.target"
-          ) > /etc/systemd-mutable/system/dysnomia.target
-      fi
-    '';
+    systemd.targets.dysnomia = {
+      description = "Services that are activated and deactivated by Dysnomia";
+      after = "final.target";
+    };
   };
 }
