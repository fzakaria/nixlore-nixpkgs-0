From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/geoclue2: RFC 42 compliance
Date: Mon, 03 Aug 2026 05:53:09 +0000
Message-ID: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689/commits/5d430012ea91e91a63f440586d319df1170eb159
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major refactor of the geoclue2 nixos module for improved maintainability
and forwards-compatibility.  Specifically caused by the introduction of
the new [ip] section in the config.
---
 doc/release-notes/rl-2611.section.md          |   5 +
 nixos/modules/programs/mepo.nix               |   4 +-
 .../services/desktop-managers/gnome.nix       |  14 +-
 .../services/desktop-managers/pantheon.nix    |   6 +-
 nixos/modules/services/desktops/geoclue2.nix  | 635 ++++++++++--------
 .../services/system/automatic-timezoned.nix   |   4 +-
 nixos/modules/services/system/localtimed.nix  |   4 +-
 nixos/modules/services/x11/clight.nix         |   4 +-
 nixos/modules/services/x11/redshift.nix       |   4 +-
 nixos/tests/geoclue2.nix                      |  10 +-
 .../installed-tests/xdg-desktop-portal.nix    |   2 +-
 11 files changed, 396 insertions(+), 296 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0de5d13ed18a..342f4368a1d4 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -164,6 +164,11 @@
 
 - `buildFHSEnvChroot` has been removed after deprecation in 23.05.
 
+- `services.geoclue2` has been refactored into structured INI settings rather
+  than ad-hoc options.  Most of the options have been renamed and must now be
+  set manually in `services.geoclue2.settings`.  The options in
+  `services.geoclue2.appConfig` have also been renamed.
+
 - `leafnode` has been removed, as it was an unmaintained alpha-release of leafnode 2 and has a dependency on the EOL PRCE-library. Consider using `leafnode1` instead, which is still maintained.
 
 - `gh-actions-cache` has been removed since its functionality has been integrated directly into `gh` (`gh cache`). See [upstream readme](https://github.com/actions/gh-actions-cache).
diff --git a/nixos/modules/programs/mepo.nix b/nixos/modules/programs/mepo.nix
index d28e1941fd56..4f9416c8277c 100644
--- a/nixos/modules/programs/mepo.nix
+++ b/nixos/modules/programs/mepo.nix
@@ -41,8 +41,8 @@ in
     services.geoclue2 = lib.mkIf cfg.locationBackends.geoclue {
       enable = true;
       appConfig.where-am-i = {
-        isAllowed = true;
-        isSystem = false;
+        allowed = true;
+        system = false;
       };
     };
 
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index d6537622102f..e05b3f766377 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -418,19 +418,19 @@ in
       services.avahi.enable = mkDefault true;
 
       services.geoclue2.enable = mkDefault true;
-      services.geoclue2.enableDemoAgent = false; # GNOME has its own geoclue agent
+      services.geoclue2.demoAgent.enable = false; # GNOME has its own geoclue agent
 
       services.geoclue2.appConfig.gnome-datetime-panel = {
-        isAllowed = true;
-        isSystem = true;
+        allowed = true;
+        system = true;
       };
       services.geoclue2.appConfig.gnome-color-panel = {
-        isAllowed = true;
-        isSystem = true;
+        allowed = true;
+        system = true;
       };
       services.geoclue2.appConfig."org.gnome.Shell" = {
-        isAllowed = true;
-        isSystem = true;
+        allowed = true;
+        system = true;
       };
 
       services.orca.enable = notExcluded pkgs.orca;
diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 9ff9d1a02539..773b08ec2f4e 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -179,10 +179,10 @@ in
       services.zeitgeist.enable = mkDefault true;
       services.geoclue2.enable = mkDefault true;
       # pantheon has pantheon-agent-geoclue2
-      services.geoclue2.enableDemoAgent = false;
+      services.geoclue2.demoAgent.enable = false;
       services.geoclue2.appConfig."io.elementary.desktop.agent-geoclue2" = {
-        isAllowed = true;
-        isSystem = true;
+        allowed = true;
+        system = true;
       };
       services.udev.packages = [
         pkgs.pantheon.gnome-settings-daemon
diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e44816cf2542..2a7709d43a88 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -7,242 +7,341 @@
 }:
 let
   cfg = config.services.geoclue2;
-
-  appConfigModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        desktopID = lib.mkOption {
-          type = lib.types.str;
-          description = "Desktop ID of the application.";
-        };
-
-        isAllowed = lib.mkOption {
-          type = lib.types.bool;
-          description = ''
-            Whether the application will be allowed access to location information.
-          '';
-        };
-
-        isSystem = lib.mkOption {
-          type = lib.types.bool;
-          description = ''
-            Whether the application is a system component or not.
-          '';
-        };
-
-        users = lib.mkOption {
-          type = lib.types.listOf lib.types.str;
-          default = [ ];
-          description = ''
-            List of UIDs of all users for which this application is allowed location
-            info access, Defaults to an empty string to allow it for all users.
-          '';
-        };
+  ini = pkgs.formats.ini { listToValue = lib.concatStringsSep ";"; };
+  appConfig' = lib.mapAttrs' (name: x: {
+    name = x.desktopID or name;
+    value =
+      removeAttrs x [
+        "desktopID"
+        "isAllowed"
+        "isSystem"
+      ]
+      // {
+        allowed = if x.allowed != null then x.allowed else x.isAllowed or null;
+        system = if x.system != null then x.system else x.isSystem or null;
       };
-
-      config.desktopID = lib.mkDefault name;
-    }
-  );
-
-  appConfigToINICompatible =
-    _:
-    {
-      desktopID,
-      isAllowed,
-      isSystem,
-      users,
-      ...
-    }:
-    {
-      name = desktopID;
-      value = {
-        allowed = isAllowed;
-        system = isSystem;
-        users = lib.concatStringsSep ";" users;
-      };
-    };
-
+  }) cfg.appConfig;
 in
 {
 
+  imports =
+    let
+      inherit (lib) mkRenamedOptionModule;
+    in
+    [
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "whitelistedAgents" ]
+        [ "services" "geoclue2" "settings" "agent" "whitelist" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enable3G" ]
+        [ "services" "geoclue2" "settings" "3g" "enable" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enableCDMA" ]
+        [ "services" "geoclue2" "settings" "cdma" "enable" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enableModemGPS" ]
+        [ "services" "geoclue2" "settings" "modem-gps" "enable" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enableNmea" ]
+        [ "services" "geoclue2" "settings" "network-nmea" "enable" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enableWifi" ]
+        [ "services" "geoclue2" "settings" "wifi" "enable" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "geoProviderUrl" ]
+        [ "services" "geoclue2" "settings" "wifi" "url" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "submitData" ]
+        [ "services" "geoclue2" "settings" "wifi" "submit-data" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "submissionUrl" ]
+        [ "services" "geoclue2" "settings" "wifi" "submission-url" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "submissionNick" ]
+        [ "services" "geoclue2" "settings" "wifi" "submission-nick" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enableStatic" ]
+        [ "services" "geoclue2" "settings" "static-source" "enable" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "staticLatitude" ]
+        [ "services" "geoclue2" "staticLocation" "latitude" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "staticLongitude" ]
+        [ "services" "geoclue2" "staticLocation" "longitude" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "staticAltitude" ]
+        [ "services" "geoclue2" "staticLocation" "altitude" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "staticAccuracy" ]
+        [ "services" "geoclue2" "staticLocation" "accuracy" ]
+      )
+      (mkRenamedOptionModule
+        [ "services" "geoclue2" "enableDemoAgent" ]
+        [ "services" "geoclue2" "demoAgent" "enable" ]
+      )
+    ];
+
   ###### interface
 
   options = {
 
     services.geoclue2 = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable GeoClue 2 daemon, a DBus service
-          that provides location information for accessing.
-        '';
-      };
-      whitelistedAgents = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        default = [
-          "gnome-shell"
-          "io.elementary.desktop.agent-geoclue2"
-        ];
-        description = ''
-          Desktop IDs (without the .desktop extension) of whitelisted agents.
-        '';
-      };
+      enable = lib.mkEnableOption "GeoClue 2 daemon";
 
-      enableDemoAgent = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
+      settings = lib.mkOption {
         description = ''
-          Whether to use the GeoClue demo agent. This should be
-          overridden by desktop environments that provide their own
-          agent.
+          Configuration settings for GeoClue 2.  See {manpage}`geoclue(5)` for
+          details.
         '';
-      };
+        type = lib.types.submodule {
+          freeformType = ini.type;
+          options = {
+
+            agent.whitelist = lib.mkOption {
+              type = lib.types.nullOr (lib.types.listOf lib.types.str);
+              default = [
+                "gnome-shell"
+                "io.elementary.desktop.agent-geoclue2"
+              ]
+              ++ lib.optionals cfg.demoAgent.enable [
+                "geoclue-demo-agent"
+              ];
+              defaultText = lib.literalExpression ''
+                [
+                  "gnome-shell"
+                  "io.elementary.desktop.agent-geoclue2"
+                ]
+                ++ lib.optionals config.geoclue2.demoAgent.enable [
+                  "geoclue-demo-agent"
+                ]
+              '';
+              description = ''
+                Desktop IDs (without the .desktop extension) of whitelisted
+                agents.
+              '';
+              apply = lib.unique;
+            };
+            ip = {
+              enable = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = !cfg.settings.static-source.enable;
+                defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+                description = ''
+                  Enable the GeoIP source.
+                '';
+              };
+              method = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
+                default = "ichnaea";
+                description = ''
+                  Method (backend) to use for IP location.  See
+                  {manpage}`geoclue(5)` for available methods.
+                '';
+              };
+            };
+            network-nmea.enable = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = !cfg.settings.static-source.enable;
+              defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+              description = ''
+                Fetch location from NMEA sources on local network.  Sources are
+                automatically discovered using avahi (domain `_nmea-0183._tcp`).
+              '';
+            };
+            "3g".enable = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = !cfg.settings.static-source.enable;
+              defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+              description = ''
+                Enable 3G source.  The 3G source uses the wireless geolocation
+                service URL defined for WiFi.
+              '';
+            };
+            cdma.enable = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = !cfg.settings.static-source.enable;
+              defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+              description = ''
+                Enable CDMA source.
+              '';
+            };
+            modem-gps.enable = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = !cfg.settings.static-source.enable;
+              defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+              description = ''
+                Enable Modem-GPS source.
+              '';
+            };
+            wifi = {
+              enable = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = !cfg.settings.static-source.enable;
+                defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+                description = ''
+                  Enable WiFi source.
+                '';
+              };
+              submit-data = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = false;
+                description = ''
+                  Submit data to a wireless geolocation service.
+                '';
+              };
+              submission-nick = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
+                default = "geoclue";
+                description = ''
+                  A nickname to submit network data with.  If set to an empty
+                  string, omitted from the submission.  Otherwise, must be 2 to
+                  32 characters long.
+                '';
+              };
+            };
+            compass.enable = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = !cfg.settings.static-source.enable;
+              defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";
+              description = ''
+                Enable Compass.
+              '';
+            };
+            static-source.enable = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = cfg.staticLocation != null;
+              defaultText = lib.literalExpression "config.geoclue2.staticLocation != null";
+              description = ''
+                Enable the static source.  If you make use of this source, you
+                probably should disable other location sources so they won't
+                override the configured static location.
+              '';
+            };
 
-      enableNmea = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = ''
-          Whether to fetch location from NMEA sources on local network.
-        '';
+          };
+        };
       };
 
-      enable3G = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
+      appConfig = lib.mkOption {
         description = ''
-          Whether to enable 3G source.
+          Specify extra settings per application.  Appended to configuration
+          file after settings.
         '';
-      };
-
-      enableCDMA = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = ''
-          Whether to enable CDMA source.
+        type = lib.types.attrsOf (
+          lib.types.submodule {
+            freeformType = ini.lib.types.section;
+            options = {
+              allowed = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = null;
+                description = ''
+                  Allowed access to location information.
+                '';
+              };
+              system = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = null;
+                description = ''
+                  Is application a system component.
+                '';
+              };
+              users = lib.mkOption {
+                type = lib.types.nullOr (lib.types.listOf lib.types.str);
+                default = [ ];
+                description = ''
+                  List of UIDs of all users for which this application is allowed
+                  location info access.  Keep empty to allow for all users.
+                '';
+              };
+            };
+          }
+        );
+        defaultText = lib.literalExpression ''
+          {
+            "epiphany" = {
+              allowed = true;
+              system = false;
+            };
+            "firefox" = {
+              allowed = true;
+              system = false;
+            };
+          }
         '';
       };
 
-      enableModemGPS = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
+      staticLocation = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.submodule {
+            options = {
+              latitude = lib.mkOption {
+                type = lib.types.number;
+                default = config.location.latitude;
+                defaultText = lib.literalExpression "config.location.latitude";
+                description = ''
+                  Latitude to be used by `static-source`.
+                '';
+              };
+              longitude = lib.mkOption {
+                type = lib.types.number;
+                default = config.location.longitude;
+                defaultText = lib.literalExpression "config.location.longitude";
+                description = ''
+                  Longitude to be used by `static-source`.
+                '';
+              };
+              altitude = lib.mkOption {
+                type = lib.types.number;
+                description = ''
+                  Altitude in meters to be used by `static-source`.
+                '';
+              };
+              accuracy = lib.mkOption {
+                type = lib.types.number;
+                description = ''
+                  Accuracy radius in meters to be used by `static-source`.
+                '';
+              };
+            };
+          }
+        );
+        default = null;
         description = ''
-          Whether to enable Modem-GPS source.
+          Static location to be used to be used by `static-source`.
         '';
       };
 
-      enableWifi = lib.mkOption {
+      demoAgent.enable = lib.mkOption {
         type = lib.types.bool;
         default = true;
         description = ''
-          Whether to enable WiFi source.
-        '';
-      };
-
-      enableStatic = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable the static source. This source defines a fixed
-          location using the `staticLatitude`, `staticLongitude`,
-          `staticAltitude`, and `staticAccuracy` options.
-
-          Setting `enableStatic` to true will disable all other sources, to
-          prevent conflicts. Use `lib.mkForce true` when enabling other sources
-          if for some reason you want to override this.
-        '';
-      };
-
-      staticLatitude = lib.mkOption {
-        type = lib.types.numbers.between (-90) 90;
-        description = ''
-          Latitude to use for the static source. Defaults to `location.latitude`.
-        '';
-      };
-
-      staticLongitude = lib.mkOption {
-        type = lib.types.numbers.between (-180) 180;
-        description = ''
-          Longitude to use for the static source. Defaults to `location.longitude`.
-        '';
-      };
-
-      staticAltitude = lib.mkOption {
-        type = lib.types.number;
-        description = ''
-          Altitude in meters to use for the static source.
-        '';
-      };
-
-      staticAccuracy = lib.mkOption {
-        type = lib.types.numbers.positive;
-        description = ''
-          Accuracy radius in meters to use for the static source.
-        '';
-      };
-
-      geoProviderUrl = lib.mkOption {
-        type = lib.types.str;
-        default = "https://api.beacondb.net/v1/geolocate";
-        example = "https://www.googleapis.com/geolocation/v1/geolocate?key=YOUR_KEY";
-        description = ''
-          The url to the wifi GeoLocation Service.
+          Whether to use the GeoClue demo agent.  This should be overridden by
+          desktop environments that provide their own agent.
         '';
       };
 
-      package = lib.mkOption {
-        type = lib.types.package;
-        default = pkgs.geoclue2;
-        defaultText = lib.literalExpression "pkgs.geoclue2";
+      package = lib.mkPackageOption pkgs "geoclue2" { } // {
         apply =
           pkg:
           pkg.override {
             # the demo agent isn't built by default, but we need it here
-            withDemoAgent = cfg.enableDemoAgent;
+            withDemoAgent = cfg.demoAgent.enable;
           };
-        description = "The geoclue2 package to use";
-      };
-
-      submitData = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to submit data to a GeoLocation Service.
-        '';
-      };
-
-      submissionUrl = lib.mkOption {
-        type = lib.types.str;
-        default = "https://api.beacondb.net/v2/geosubmit";
-        description = ''
-          The url to submit data to a GeoLocation Service.
-        '';
-      };
-
-      submissionNick = lib.mkOption {
-        type = lib.types.str;
-        default = "geoclue";
-        description = ''
-          A nickname to submit network data with.
-          Must be 2-32 characters long.
-        '';
-      };
-
-      appConfig = lib.mkOption {
-        type = lib.types.attrsOf appConfigModule;
-        default = { };
-        example = lib.literalExpression ''
-          "com.github.app" = {
-            isAllowed = true;
-            isSystem = true;
-            users = [ "300" ];
-          };
-        '';
-        description = ''
-          Specify extra settings per application.
-        '';
       };
 
     };
@@ -251,6 +350,54 @@ in
 
   ###### implementation
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.intersectAttrs cfg.settings appConfig' == { };
+        message = "Overlap between `services.geoclue2.settings' and `services.geoclue2.appConfig'. Cannot have an application with the same desktop ID as a settings section.";
+      }
+    ];
+
+    warnings = lib.concatMap ({ cond, msg }: lib.optional cond msg) [
+      {
+        cond = lib.any (x: x ? desktopID) (lib.attrValues cfg.appConfig);
+        msg = "Obsolete option `services.geoclue2.appConfig.<name>.desktopID' is used. It is now obtained from the <name> itself.";
+      }
+      {
+        cond = lib.any (x: x ? isAllowed) (lib.attrValues cfg.appConfig);
+        msg = "Obsolete option `services.geoclue2.appConfig.<name>.isAllowed' is used. It was renamed to `services.geoclue2.appConfig.<name>.allowed'.";
+      }
+      {
+        cond = lib.any (x: x ? isSystem) (lib.attrValues cfg.appConfig);
+        msg = "Obsolete option `services.geoclue2.appConfig.<name>.isSystem' is used. It was renamed to `services.geoclue2.appConfig.<name>.system'.";
+      }
+    ];
+
+    services.geoclue2.appConfig = lib.mkDefault {
+      "gnome-datetime-panel" = {
+        allowed = true;
+        system = true;
+      };
+      "gnome-color-panel" = {
+        allowed = true;
+        system = true;
+      };
+      "org.gnome.Shell" = {
+        allowed = true;
+        system = true;
+      };
+      "io.elementary.desktop.agent-geoclue2" = {
+        allowed = true;
+        system = true;
+      };
+      "epiphany" = {
+        allowed = true;
+        system = false;
+      };
+      "firefox" = {
+        allowed = true;
+        system = false;
+      };
+    };
 
     environment.systemPackages = [ cfg.package ];
 
@@ -271,19 +418,9 @@ in
       groups.geoclue = { };
     };
 
-    services.geoclue2 = {
-      enable3G = lib.mkIf cfg.enableStatic false;
-      enableCDMA = lib.mkIf cfg.enableStatic false;
-      enableModemGPS = lib.mkIf cfg.enableStatic false;
-      enableNmea = lib.mkIf cfg.enableStatic false;
-      enableWifi = lib.mkIf cfg.enableStatic false;
-      staticLatitude = lib.mkDefault config.location.latitude;
-      staticLongitude = lib.mkDefault config.location.longitude;
-    };
-
     systemd.services.geoclue = {
-      wants = lib.optionals cfg.enableWifi [ "network-online.target" ];
-      after = lib.optionals cfg.enableWifi [ "network-online.target" ];
+      wants = lib.optionals cfg.settings.wifi.enable [ "network-online.target" ];
+      after = lib.optionals cfg.settings.wifi.enable [ "network-online.target" ];
       # restart geoclue service when the configuration changes
       restartTriggers = [
         config.environment.etc."geoclue/geoclue.conf".source
@@ -293,15 +430,15 @@ in
 
     # this needs to run as a user service, since it's associated with the
     # user who is making the requests
-    systemd.user.services = lib.mkIf cfg.enableDemoAgent {
+    systemd.user.services = lib.mkIf cfg.demoAgent.enable {
       geoclue-agent = {
         description = "Geoclue agent";
         # this should really be `partOf = [ "geoclue.service" ]`, but
         # we can't be part of a system service, and the agent should
         # be okay with the main service coming and going
         wantedBy = [ "default.target" ];
-        wants = lib.optionals cfg.enableWifi [ "network-online.target" ];
-        after = lib.optionals cfg.enableWifi [ "network-online.target" ];
+        wants = lib.optionals cfg.settings.wifi.enable [ "network-online.target" ];
+        after = lib.optionals cfg.settings.wifi.enable [ "network-online.target" ];
         unitConfig.ConditionUser = "!@system";
         serviceConfig = {
           Type = "exec";
@@ -312,63 +449,19 @@ in
       };
     };
 
-    services.geoclue2.appConfig.epiphany = {
-      isAllowed = true;
-      isSystem = false;
-    };
-
-    services.geoclue2.appConfig.firefox = {
-      isAllowed = true;
-      isSystem = false;
-    };
+    environment.etc = {
+      "geoclue/geoclue.conf".source = ini.generate "geoclue.conf" (cfg.settings // appConfig');
 
-    environment.etc."geoclue/geoclue.conf".text = lib.generators.toINI { } (
-      {
-        agent = {
-          whitelist = lib.concatStringsSep ";" (
-            lib.lists.unique (
-              cfg.whitelistedAgents
-              ++ lib.optionals config.services.geoclue2.enableDemoAgent [ "geoclue-demo-agent" ]
-            )
-          );
-        };
-        network-nmea = {
-          enable = cfg.enableNmea;
-        };
-        "3g" = {
-          enable = cfg.enable3G;
-        };
-        cdma = {
-          enable = cfg.enableCDMA;
-        };
-        modem-gps = {
-          enable = cfg.enableModemGPS;
-        };
-        wifi = {
-          enable = cfg.enableWifi;
-        }
-        // lib.optionalAttrs cfg.enableWifi {
-          url = cfg.geoProviderUrl;
-          submit-data = lib.boolToString cfg.submitData;
-          submission-url = cfg.submissionUrl;
-          submission-nick = cfg.submissionNick;
-        };
-        static-source = {
-          enable = cfg.enableStatic;
-        };
-      }
-      // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
-    );
-
-    environment.etc.geolocation = lib.mkIf cfg.enableStatic {
-      mode = "0440";
-      group = "geoclue";
-      text = ''
-        ${toString cfg.staticLatitude}
-        ${toString cfg.staticLongitude}
-        ${toString cfg.staticAltitude}
-        ${toString cfg.staticAccuracy}
-      '';
+      "geolocation" = lib.mkIf (cfg.staticLocation != null) {
+        mode = "0440";
+        group = "geoclue";
+        text = ''
+          ${toString cfg.staticLocation.latitude}
+          ${toString cfg.staticLocation.longitude}
+          ${toString cfg.staticLocation.altitude}
+          ${toString cfg.staticLocation.accuracy}
+        '';
+      };
     };
   };
 
diff --git a/nixos/modules/services/system/automatic-timezoned.nix b/nixos/modules/services/system/automatic-timezoned.nix
index f6e347e2729f..0f40b4b1d8b6 100644
--- a/nixos/modules/services/system/automatic-timezoned.nix
+++ b/nixos/modules/services/system/automatic-timezoned.nix
@@ -46,8 +46,8 @@ in
     services.geoclue2 = {
       enable = true;
       appConfig.automatic-timezoned = {
-        isAllowed = true;
-        isSystem = true;
+        allowed = true;
+        system = true;
         users = [ (toString config.ids.uids.automatic-timezoned) ];
       };
     };
diff --git a/nixos/modules/services/system/localtimed.nix b/nixos/modules/services/system/localtimed.nix
index 404cdaba7b42..31625e895e65 100644
--- a/nixos/modules/services/system/localtimed.nix
+++ b/nixos/modules/services/system/localtimed.nix
@@ -37,8 +37,8 @@ in
     time.timeZone = null;
 
     services.geoclue2.appConfig.localtimed = {
-      isAllowed = true;
-      isSystem = true;
+      allowed = true;
+      system = true;
       users = [ (toString config.ids.uids.localtimed) ];
     };
 
diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
index ebdada1442a6..c33b7aa56e70 100644
--- a/nixos/modules/services/x11/clight.nix
+++ b/nixos/modules/services/x11/clight.nix
@@ -140,8 +140,8 @@ in
     });
 
     services.geoclue2.appConfig.clightc = {
-      isAllowed = true;
-      isSystem = true;
+      allowed = true;
+      system = true;
     };
 
     systemd.services.clightd = {
diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index 7baedf1ad50e..6ef975027517 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -117,8 +117,8 @@ in
     environment.systemPackages = [ cfg.package ];
 
     services.geoclue2.appConfig.redshift = {
-      isAllowed = true;
-      isSystem = true;
+      allowed = true;
+      system = true;
     };
 
     systemd.user.services.redshift =
diff --git a/nixos/tests/geoclue2.nix b/nixos/tests/geoclue2.nix
index 0b836c5699c2..f4893037ec1e 100644
--- a/nixos/tests/geoclue2.nix
+++ b/nixos/tests/geoclue2.nix
@@ -15,10 +15,12 @@
 
     services.geoclue2 = {
       enable = true;
-      enableDemoAgent = true;
-      enableStatic = true;
-      staticAltitude = 123.45;
-      staticAccuracy = 1000;
+      demoAgent.enable = true;
+      settings.static-source.enable = true;
+      staticLocation = {
+        altitude = 123.45;
+        accuracy = 1000;
+      };
     };
   };
 
diff --git a/nixos/tests/installed-tests/xdg-desktop-portal.nix b/nixos/tests/installed-tests/xdg-desktop-portal.nix
index dabc2fb306e0..2c1e842af218 100644
--- a/nixos/tests/installed-tests/xdg-desktop-portal.nix
+++ b/nixos/tests/installed-tests/xdg-desktop-portal.nix
@@ -26,7 +26,7 @@ makeInstalledTest {
     ];
     services.geoclue2 = {
       enable = true;
-      enableDemoAgent = true;
+      demoAgent.enable = true;
     };
     location.provider = "geoclue2";
   };
