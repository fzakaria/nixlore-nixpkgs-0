From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nixos/dbus: guard system.switch.inhibitors with optionalAttrs
Date: Tue, 07 Apr 2026 19:24:21 +0000
Message-ID: <507695.patch.4faba393ca80@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/4faba393ca80de59a8cbbe44b139f3cba26a1fba
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbus.nix sets system.switch.inhibitors.dbus-implementation, defined in
system/activation/switchable-system.nix. Guard with optionalAttrs so
dbus.nix works without switchable-system.nix loaded, while preserving
the dbus implementation switch inhibitor when it is.
---
 nixos/modules/services/system/dbus.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index 3e4b4ecd1530..263463e5820b 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -3,6 +3,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -116,8 +117,6 @@ in
 
   config = mkIf cfg.enable (mkMerge [
     {
-      system.switch.inhibitors.dbus-implementation = cfg.implementation;
-
       environment.etc."dbus-1".source = configDir;
 
       environment.pathsToLink = [
@@ -155,6 +154,10 @@ in
       ];
     }
 
+    (lib.optionalAttrs (options ? system.switch.inhibitors) {
+      system.switch.inhibitors.dbus-implementation = cfg.implementation;
+    })
+
     (mkIf config.boot.initrd.systemd.dbus.enable {
       boot.initrd.systemd = {
         users.messagebus = { };
