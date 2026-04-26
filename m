From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modemmanager: add polkit rule for systemd-networkd
Date: Sun, 26 Apr 2026 23:09:22 +0000
Message-ID: <513813.patch.067471c63c95@nixpkgs.nixlore.dev>
In-Reply-To: <513813@nixpkgs.nixlore.dev>
References: <513813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513813/commits/067471c63c95a83e1dcbf55a9a83e08ebc09383d
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-networkd v260 has a new ModemManager integration. To allow
networkd to connect to ModemManager requires adding a polkit rule.
---
 .../services/networking/modemmanager.nix      | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 604340fd0748..99c4083462a1 100644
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
+    security.polkit.extraConfig = lib.strings.concatStrings [
+      (lib.strings.optionalString useNetworkManager ''
+        polkit.addRule(function(action, subject) {
+          if (
+            subject.isInGroup("networkmanager")
+            && action.id.indexOf("org.freedesktop.ModemManager") == 0
+            )
+              { return polkit.Result.YES; }
+        });
+      '')
+      (lib.strings.optionalString useNetworkd ''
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
