From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/modemmanager: add Polkit rule for systemd-networkd
Date: Sun, 03 May 2026 10:18:43 +0000
Message-ID: <516073.patch.e89bf8a25fba@nixpkgs.nixlore.dev>
In-Reply-To: <516073@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073/commits/e89bf8a25fba9638277886dcdec948a20df12730
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/modemmanager.nix      | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 604340fd0748..6a7d385ca3d2 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -6,6 +6,9 @@
 }:
 let
   cfg = config.networking.modemmanager;
+
+  useNetworkManager = config.networking.networkmanager.enable;
+  useNetworkd = config.systemd.network.enable;
 in
 {
   meta = {
@@ -79,15 +82,26 @@ in
       ResultActive=yes
     */
     security.polkit.enable = true;
-    security.polkit.extraConfig = ''
-      polkit.addRule(function(action, subject) {
-        if (
-          subject.isInGroup("networkmanager")
-          && action.id.indexOf("org.freedesktop.ModemManager") == 0
-          )
-            { return polkit.Result.YES; }
-      });
-    '';
+    security.polkit.extraConfig = lib.concatStrings [
+      (lib.optionalString useNetworkManager ''
+        polkit.addRule(function(action, subject) {
+          if (
+            subject.isInGroup("networkmanager")
+            && action.id.indexOf("org.freedesktop.ModemManager") == 0
+            )
+              { return polkit.Result.YES; }
+        });
+      '')
+      (lib.optionalString useNetworkd ''
+        polkit.addRule(function(action, subject) {
+          if (
+            subject.isInGroup("systemd-network")
+            && action.id.indexOf("org.freedesktop.ModemManager") == 0
+            )
+              { return polkit.Result.YES; }
+        });
+      '')
+    ];
 
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
