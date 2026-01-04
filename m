From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/switchable-system: don't add switch inhibitors by default
Date: Sun, 04 Jan 2026 10:42:50 +0000
Message-ID: <476820.patch.aff9387dd4fb@nixpkgs.nixlore.dev>
In-Reply-To: <476820@nixpkgs.nixlore.dev>
References: <476820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476820/commits/aff9387dd4fbb450bb12c6d4c2c7b97790992531
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/dbus.nix | 8 --------
 nixos/modules/system/boot/systemd.nix  | 4 ----
 2 files changed, 12 deletions(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index a0edb9336208..3751fa5e57fd 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -174,10 +174,6 @@ in
         permissions = "u+rx,g+rx,o-rx";
       };
 
-      system.switch.inhibitors = [
-        cfg.dbusPackage
-      ];
-
       systemd.services.dbus = {
         aliases = [
           # hack aiding to prevent dbus from restarting when switching from dbus-broker back to dbus
@@ -216,10 +212,6 @@ in
         cfg.brokerPackage
       ];
 
-      system.switch.inhibitors = [
-        cfg.brokerPackage
-      ];
-
       # Just to be sure we don't restart through the unit alias
       systemd.services.dbus.reloadIfChanged = true;
       systemd.user.services.dbus.reloadIfChanged = true;
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 25bd4c624bfe..7fb5c2259062 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -567,10 +567,6 @@ in
       );
     };
 
-    system.switch.inhibitors = [
-      cfg.package
-    ];
-
     environment.systemPackages = [ cfg.package ];
 
     environment.etc =
