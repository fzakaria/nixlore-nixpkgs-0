From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/crossmacro: support directory users
Date: Mon, 21 Sep 2026 00:11:15 +0000
Message-ID: <565380.patch.f03e1440f558@nixpkgs.nixlore.dev>
In-Reply-To: <565380@nixpkgs.nixlore.dev>
References: <565380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565380/commits/f03e1440f558ebe15e83cbe40ffbb59df1a753d3
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/desktops/crossmacro.nix  | 39 ++++++++-----------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/desktops/crossmacro.nix b/nixos/modules/services/desktops/crossmacro.nix
index 1012f9cc880f..66070a32331e 100644
--- a/nixos/modules/services/desktops/crossmacro.nix
+++ b/nixos/modules/services/desktops/crossmacro.nix
@@ -23,7 +23,7 @@ in
         "alice"
         "bob"
       ];
-      description = "List of users granted permission to use CrossMacro.";
+      description = "Local or directory-service identities granted access to CrossMacro.";
     };
   };
 
@@ -33,6 +33,10 @@ in
         assertion = cfg.users != [ ];
         message = "CrossMacro: You must specify at least one user. Set `services.crossmacro.users`.";
       }
+      {
+        assertion = !config.systemd.sysusers.enable;
+        message = "CrossMacro: `services.crossmacro.users` cannot be used with systemd-sysusers because it must support NSS directory identities.";
+      }
     ];
 
     environment.systemPackages = [ cfg.package ];
@@ -50,28 +54,17 @@ in
     environment.etc."polkit-1/rules.d/50-crossmacro.rules".source =
       "${cfg.daemonPackage}/share/polkit-1/rules.d/50-crossmacro.rules";
 
-    users.groups.crossmacro = { };
-
-    users.users =
-      lib.listToAttrs (
-        map (user: {
-          name = user;
-          value = {
-            extraGroups = [ "crossmacro" ];
-          };
-        }) cfg.users
-      )
-      // {
-        crossmacro = {
-          isSystemUser = true;
-          group = "crossmacro";
-          extraGroups = [
-            "input"
-            "uinput"
-          ];
-          description = "CrossMacro Input Daemon User";
-        };
-      };
+    users.groups.crossmacro.members = cfg.users;
+
+    users.users.crossmacro = {
+      isSystemUser = true;
+      group = "crossmacro";
+      extraGroups = [
+        "input"
+        "uinput"
+      ];
+      description = "CrossMacro Input Daemon User";
+    };
 
     systemd.services.crossmacro = {
       description = "CrossMacro Input Daemon Service";
