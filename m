From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mosquitto: restart when acl files change
Date: Mon, 09 Mar 2026 00:36:40 +0000
Message-ID: <498075.patch.2c4c41f7eaf6@nixpkgs.nixlore.dev>
In-Reply-To: <498075@nixpkgs.nixlore.dev>
References: <498075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498075/commits/2c4c41f7eaf6255a877a4107d2547a8f8a2580e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/mosquitto.nix | 37 +++++++++----------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 9ac643706d40..cc723de00100 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -643,6 +643,22 @@ let
 
   configFile = pkgs.writeText "mosquitto.conf" (lib.concatStringsSep "\n" (formatGlobal cfg));
 
+  aclFiles = lib.listToAttrs (
+    lib.imap0 (idx: listener: {
+      name = "mosquitto/acl-${toString idx}.conf";
+      value = {
+        user = config.users.users.mosquitto.name;
+        group = config.users.users.mosquitto.group;
+        mode = "0400";
+        text = lib.concatStringsSep "\n" (
+          lib.flatten [
+            listener.acl
+            (lib.mapAttrsToList (n: u: [ "user ${n}" ] ++ map (t: "topic ${t}") u.acl) listener.users)
+          ]
+        );
+      };
+    }) cfg.listeners
+  );
 in
 
 {
@@ -662,6 +678,7 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
+      restartTriggers = lib.mapAttrsToList (n: v: lib.hashString "sha1" v.text) aclFiles;
       serviceConfig = {
         Type = "notify";
         NotifyAccess = "main";
@@ -769,24 +786,7 @@ in
       );
     };
 
-    environment.etc = lib.listToAttrs (
-      lib.imap0 (idx: listener: {
-        name = "mosquitto/acl-${toString idx}.conf";
-        value = {
-          user = config.users.users.mosquitto.name;
-          group = config.users.users.mosquitto.group;
-          mode = "0400";
-          text = (
-            lib.concatStringsSep "\n" (
-              lib.flatten [
-                listener.acl
-                (lib.mapAttrsToList (n: u: [ "user ${n}" ] ++ map (t: "topic ${t}") u.acl) listener.users)
-              ]
-            )
-          );
-        };
-      }) cfg.listeners
-    );
+    environment.etc = aclFiles;
 
     users.users.mosquitto = {
       description = "Mosquitto MQTT Broker Daemon owner";
@@ -797,7 +797,6 @@ in
     };
 
     users.groups.mosquitto.gid = config.ids.gids.mosquitto;
-
   };
 
   meta = {
