From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Mon, 03 Aug 2026 18:09:44 +0000
Message-ID: <548689.c5170055092@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#issuecomment-5170055092
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't figure out how to make the options for the `appConfig` be removed. Would appreciate help with this, otherwise I'm probably just not going to include them. This is what I tried:
```diff
diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 5f418dd37589..ed95d22b7d3f 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -228,12 +228,27 @@ in
                 description = ''
                   List of UIDs of all users for which this application is allowed
                   location info access.  Keep empty to allow for all users.
                 '';
               };
             };
+            imports =
+              let
+                inherit (lib) mkRemovedOptionModule;
+              in
+              [
+                (mkRemovedOptionModule [ "desktopID" ] ''
+                  Use `services.geoclue2.appConfig.<desktopID>' instead.
+                '')
+                (mkRemovedOptionModule [ "isAllowed" ] ''
+                  Use `services.geoclue2.appConfig.<name>.allowed' instead.
+                '')
+                (mkRemovedOptionModule [ "isSystem" ] ''
+                  Use `services.geoclue2.appConfig.<name>.system' instead.
+                '')
+              ];
           }
         );
         default = {
           "gnome-datetime-panel" = {
             allowed = true;
             system = true;
@@ -330,12 +345,13 @@ in
     };
 
   };
 
   ###### implementation
   config = lib.mkIf cfg.enable {
+    assertions = lib.concatMap (x: x.assertions) (lib.attrValues cfg.appConfig);
 
     environment.systemPackages = [ cfg.package ];
 
     services.dbus.packages = [ cfg.package ];
 
     systemd.packages = [ cfg.package ];
@@ -382,16 +398,28 @@ in
           PrivateTmp = true;
         };
       };
     };
 
     environment.etc = {
-      "geoclue/geoclue.conf".text = ''
-        ${(ini.generate "" cfg.settings).text}
-        ${(ini.generate "" cfg.appConfig).text}
-      '';
+      "geoclue/geoclue.conf".text =
+        let
+          appConfig = lib.mapAttrs (
+            _: x:
+            removeAttrs x [
+              "assertions"
+              "desktopID"
+              "isAllowed"
+              "isSystem"
+            ]
+          ) cfg.appConfig;
+        in
+        ''
+          ${(ini.generate "" cfg.settings).text}
+          ${(ini.generate "" appConfig).text}
+        '';
 
       "geolocation" = lib.mkIf (cfg.staticLocation != null) {
         mode = "0440";
         group = "geoclue";
         text = ''
           ${toString cfg.staticLocation.latitude}
```
EDIT: I ended up just writing the assertions by hand.
