From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 05 Aug 2026 20:41:23 +0000
Message-ID: <548689.rc3723870596@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3716138670@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3716138670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3723870596
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -312,63 +413,22 @@ in
> [...]
> -        ${toString cfg.staticLongitude}
> -        ${toString cfg.staticAltitude}
> -        ${toString cfg.staticAccuracy}
> +    environment.etc = {
> +      "geoclue/geoclue.conf".text = ''
> +        ${(ini.generate "" cfg.settings).text}
> +        ${(ini.generate "" appConfig').text}
>        '';

We could do something like the following. The output will be less readable, but that's not a big problem.
```diff
diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 615174904d7e..6a47e1a355bd 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -346,12 +346,19 @@ in
     };
 
   };
 
   ###### implementation
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.intersectAttrs cfg.settings appConfig' == { };
+        message = "Overlap between `services.geoclue2.settings' and `services.geoclue2.appConfig'. Cannot have an application with the same desktop ID as a settings section.";
+      }
+    ];
+
     warnings = lib.concatMap ({ cond, msg }: lib.optional cond msg) [
       {
         cond = lib.any (x: x ? desktopID) (lib.attrValues cfg.appConfig);
         msg = "Obsolete option `services.geoclue2.appConfig.<name>.desktopID' is used. It is now obtained from the <name> itself.";
       }
       {
@@ -439,16 +446,13 @@ in
           PrivateTmp = true;
         };
       };
     };
 
     environment.etc = {
-      "geoclue/geoclue.conf".text = ''
-        ${(ini.generate "" cfg.settings).text}
-        ${(ini.generate "" appConfig').text}
-      '';
+      "geoclue/geoclue.conf".source = ini.generate "geoclue.conf" (cfg.settings // cfg.appConfig);
 
       "geolocation" = lib.mkIf (cfg.staticLocation != null) {
         mode = "0440";
         group = "geoclue";
         text = ''
           ${toString cfg.staticLocation.latitude}
```
