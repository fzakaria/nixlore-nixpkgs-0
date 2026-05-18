From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/avahi: rename old settings
Date: Mon, 18 May 2026 12:01:56 +0000
Message-ID: <521552.patch.42916deab5b7@nixpkgs.nixlore.dev>
In-Reply-To: <521552@nixpkgs.nixlore.dev>
References: <521552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521552/commits/42916deab5b7d327dbeb036cd56ef1d4e6e05818
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to provide a migration path

keep "wideArea" setting to build manual

Assisted-by: codex
---
 nixos/modules/services/audio/pulseaudio.nix   |   7 +-
 nixos/modules/services/misc/guix/default.nix  |   7 +-
 .../services/networking/avahi-daemon.nix      | 372 ++++++++++--------
 .../services/networking/shairport-sync.nix    |   7 +-
 nixos/tests/avahi.nix                         |  12 +-
 5 files changed, 219 insertions(+), 186 deletions(-)

diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
index 214fb0e56139..604c486b91b4 100644
--- a/nixos/modules/services/audio/pulseaudio.nix
+++ b/nixos/modules/services/audio/pulseaudio.nix
@@ -295,8 +295,11 @@ in
         services.avahi.enable = true;
       })
       (lib.mkIf cfg.zeroconf.publish.enable {
-        services.avahi.publish.enable = true;
-        services.avahi.publish.userServices = true;
+        services.avahi.settings.publish = {
+          disable-publishing = false;
+          disable-user-service-publishing = false;
+          publish-addresses = true;
+        };
       })
       (lib.mkIf cfg.tcp.openFirewall {
         networking.firewall.allowedTCPPorts = [ cfg.tcp.port ];
diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 28b4f7fd54bd..7d3129875760 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -277,8 +277,11 @@ in
         # Guix uses Avahi (through guile-avahi) both for the auto-discovering and
         # advertising substitute servers in the local network.
         services.avahi.enable = lib.mkDefault true;
-        services.avahi.publish.enable = lib.mkDefault true;
-        services.avahi.publish.userServices = lib.mkDefault true;
+        services.avahi.settings.publish = {
+          disable-publishing = lib.mkDefault false;
+          disable-user-service-publishing = lib.mkDefault false;
+          publish-addresses = lib.mkDefault true;
+        };
 
         # It's similar to Nix daemon so there's no question whether or not this
         # should be sandboxed.
diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index b10c369eef96..e2cf429c860b 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -15,10 +15,19 @@ let
     listToValue = lib.concatMapStringsSep ", " (lib.generators.mkValueStringDefault { });
   };
 
+  settings =
+    let
+      filteredSettings = lib.filterAttrsRecursive (_: v: v != null) cfg.settings;
+    in
+    filteredSettings
+    // {
+      server = lib.removeAttrs (filteredSettings.server or { }) (
+        lib.optional ((filteredSettings.server."host-name" or null) == "") "host-name"
+      );
+    };
+
   avahiDaemonConf = pkgs.concatText "avahi-daemon.conf" [
-    (settingsFormat.generate "avahi-daemon.conf" (
-      lib.filterAttrsRecursive (_: v: v != null) cfg.settings
-    ))
+    (settingsFormat.generate "avahi-daemon.conf" settings)
     (pkgs.writeText "avahi-daemon-extra.conf" cfg.extraConfig)
   ];
 in
@@ -26,9 +35,155 @@ in
   imports = [
     (lib.mkRenamedOptionModule
       [ "services" "avahi" "interfaces" ]
-      [ "services" "avahi" "allowInterfaces" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "allow-interfaces"
+      ]
     )
     (lib.mkRenamedOptionModule [ "services" "avahi" "nssmdns" ] [ "services" "avahi" "nssmdns4" ])
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "hostName" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "host-name"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "domainName" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "domain-name"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "browseDomains" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "browse-domains"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "ipv4" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "use-ipv4"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "ipv6" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "use-ipv6"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "allowInterfaces" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "allow-interfaces"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "denyInterfaces" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "deny-interfaces"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "allowPointToPoint" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "allow-point-to-point"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "reflector" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "reflector"
+        "enable-reflector"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "cacheEntriesMax" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "server"
+        "cache-entries-max"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "publish" "addresses" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "publish"
+        "publish-addresses"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "publish" "hinfo" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "publish"
+        "publish-hinfo"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "publish" "workstation" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "publish"
+        "publish-workstation"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "avahi" "publish" "domain" ]
+      [
+        "services"
+        "avahi"
+        "settings"
+        "publish"
+        "publish-domain"
+      ]
+    )
   ];
 
   options.services.avahi = {
@@ -62,7 +217,7 @@ in
 
             domain-name = lib.mkOption {
               type = lib.types.nullOr lib.types.str;
-              default = null;
+              default = "local";
               description = "Domain name for all advertisements.";
             };
 
@@ -127,12 +282,6 @@ in
             };
           };
 
-          wide-area.enable-wide-area = lib.mkOption {
-            type = lib.types.bool;
-            default = true;
-            description = "Whether to enable wide-area service discovery.";
-          };
-
           publish = {
             disable-publishing = lib.mkOption {
               type = lib.types.bool;
@@ -191,70 +340,6 @@ in
       '';
     };
 
-    hostName = lib.mkOption {
-      type = lib.types.str;
-      default = config.networking.hostName;
-      defaultText = lib.literalExpression "config.networking.hostName";
-      description = ''
-        Host name advertised on the LAN. If not set, avahi will use the value
-        of {option}`config.networking.hostName`.
-      '';
-    };
-
-    domainName = lib.mkOption {
-      type = lib.types.str;
-      default = "local";
-      description = ''
-        Domain name for all advertisements.
-      '';
-    };
-
-    browseDomains = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      example = [
-        "0pointer.de"
-        "zeroconf.org"
-      ];
-      description = ''
-        List of non-local DNS domains to be browsed.
-      '';
-    };
-
-    ipv4 = lib.mkOption {
-      type = lib.types.bool;
-      default = true;
-      description = "Whether to use IPv4.";
-    };
-
-    ipv6 = lib.mkOption {
-      type = lib.types.bool;
-      default = config.networking.enableIPv6;
-      defaultText = lib.literalExpression "config.networking.enableIPv6";
-      description = "Whether to use IPv6.";
-    };
-
-    allowInterfaces = lib.mkOption {
-      type = lib.types.nullOr (lib.types.listOf lib.types.str);
-      default = null;
-      description = ''
-        List of network interfaces that should be used by the {command}`avahi-daemon`.
-        Other interfaces will be ignored. If `null`, all local interfaces
-        except loopback and point-to-point will be used.
-      '';
-    };
-
-    denyInterfaces = lib.mkOption {
-      type = lib.types.nullOr (lib.types.listOf lib.types.str);
-      default = null;
-      description = ''
-        List of network interfaces that should be ignored by the
-        {command}`avahi-daemon`. Other unspecified interfaces will be used,
-        unless {option}`allowInterfaces` is set. This option takes precedence
-        over {option}`allowInterfaces`.
-      '';
-    };
-
     openFirewall = lib.mkOption {
       type = lib.types.bool;
       default = true;
@@ -264,16 +349,6 @@ in
       '';
     };
 
-    allowPointToPoint = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Whether to use POINTTOPOINT interfaces. Might make mDNS unreliable due to usually large
-        latencies with such links and opens a potential security hole by allowing mDNS access from Internet
-        connections.
-      '';
-    };
-
     wideArea = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -284,12 +359,6 @@ in
       '';
     };
 
-    reflector = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Reflect incoming mDNS requests to all allowed network interfaces.";
-    };
-
     extraServiceFiles = lib.mkOption {
       type = with lib.types; attrsOf (either str path);
       default = { };
@@ -317,45 +386,18 @@ in
 
     publish = {
       enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
+        visible = false;
         description = "Whether to allow publishing in general.";
       };
 
       userServices = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
+        visible = false;
         description = "Whether to publish user services. Will set `addresses=true`.";
       };
-
-      addresses = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to register mDNS address records for all local IP addresses.";
-      };
-
-      hinfo = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to register a mDNS HINFO record which contains information about the
-          local operating system and CPU.
-        '';
-      };
-
-      workstation = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to register a service of type "_workstation._tcp" on the local LAN.
-        '';
-      };
-
-      domain = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to announce the locally used domain name for browsing by other hosts.";
-      };
     };
 
     nssmdns4 = lib.mkOption {
@@ -405,15 +447,6 @@ in
       '';
     };
 
-    cacheEntriesMax = lib.mkOption {
-      type = lib.types.nullOr lib.types.int;
-      default = null;
-      description = ''
-        Number of resource records to be cached per interface. Use 0 to
-        disable caching. Avahi daemon defaults to 4096 if not set.
-      '';
-    };
-
     extraConfig = lib.mkOption {
       type = lib.types.lines;
       default = "";
@@ -427,54 +460,43 @@ in
 
   config = lib.mkMerge [
     {
-    assertions = [
-      {
-        assertion = cfg.nssmdnsFull -> (cfg.nssmdns4 || cfg.nssmdns6);
-        message = ''
-          `services.avahi.nssmdnsFull` requires one or both of `services.avahi.nssmdns4` and/or `services.avahi.nssmdns6` to be enabled.
-        '';
-      }
-    ];
-
-    warnings = [
-      (lib.mkIf cfg.wideArea "Enabling `services.avahi.wideArea` exposes this system to `CVE-2024-52615`.")
-    ];
-  }
-    {
-      services.avahi.settings = lib.mkMerge [
+      assertions = [
         {
-          server = {
-            "browse-domains" = lib.mkDefault cfg.browseDomains;
-            "use-ipv4" = lib.mkDefault cfg.ipv4;
-            "use-ipv6" = lib.mkDefault cfg.ipv6;
-            "domain-name" = lib.mkDefault cfg.domainName;
-            "allow-point-to-point" = lib.mkDefault cfg.allowPointToPoint;
-          };
-
-          "wide-area"."enable-wide-area" = lib.mkDefault cfg.wideArea;
+          assertion = cfg.nssmdnsFull -> (cfg.nssmdns4 || cfg.nssmdns6);
+          message = ''
+            `services.avahi.nssmdnsFull` requires one or both of `services.avahi.nssmdns4` and/or `services.avahi.nssmdns6` to be enabled.
+          '';
+        }
+      ];
 
-          publish = {
-            "disable-publishing" = lib.mkDefault (!cfg.publish.enable);
-            "disable-user-service-publishing" = lib.mkDefault (!cfg.publish.userServices);
-            "publish-addresses" = lib.mkDefault (cfg.publish.userServices || cfg.publish.addresses);
-            "publish-hinfo" = lib.mkDefault cfg.publish.hinfo;
-            "publish-workstation" = lib.mkDefault cfg.publish.workstation;
-            "publish-domain" = lib.mkDefault cfg.publish.domain;
-          };
+      warnings = [
+        (lib.mkIf cfg.wideArea "Enabling `services.avahi.wideArea` exposes this system to `CVE-2024-52615`.")
+      ]
+      ++ lib.optional (cfg.publish.enable != null) ''
+        The option `services.avahi.publish.enable` is obsolete. Use
+        `services.avahi.settings.publish."disable-publishing" = false;` instead.
+      ''
+      ++ lib.optional (cfg.publish.userServices != null) ''
+        The option `services.avahi.publish.userServices` is obsolete. Use
+        `services.avahi.settings.publish.disable-user-service-publishing = false;`
+        and `services.avahi.settings.publish.publish-addresses = true;` instead.
+      '';
 
-          reflector."enable-reflector" = lib.mkDefault cfg.reflector;
-        }
-        (lib.mkIf (cfg.hostName != "") {
-          server."host-name" = lib.mkDefault cfg.hostName;
+      services.avahi.settings = lib.mkMerge [
+        (lib.mkIf (config.networking.hostName != "") {
+          server.host-name = lib.mkDefault config.networking.hostName;
+        })
+        (lib.mkIf (cfg.publish.enable != null) {
+          publish.disable-publishing = lib.mkDefault (!cfg.publish.enable);
         })
-        (lib.mkIf (cfg.allowInterfaces != null) {
-          server."allow-interfaces" = lib.mkDefault cfg.allowInterfaces;
+        (lib.mkIf (cfg.publish.userServices != null) {
+          publish.disable-user-service-publishing = lib.mkDefault (!cfg.publish.userServices);
         })
-        (lib.mkIf (cfg.denyInterfaces != null) {
-          server."deny-interfaces" = lib.mkDefault cfg.denyInterfaces;
+        (lib.mkIf (cfg.publish.userServices == true) {
+          publish.publish-addresses = lib.mkDefault true;
         })
-        (lib.mkIf (cfg.cacheEntriesMax != null) {
-          server."cache-entries-max" = lib.mkDefault cfg.cacheEntriesMax;
+        (lib.mkIf cfg.wideArea {
+          wide-area.enable-wide-area = lib.mkDefault true;
         })
       ];
     }
diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index f4296396967c..8511bb1e0a1a 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -124,8 +124,11 @@ in
     ];
 
     services.avahi.enable = true;
-    services.avahi.publish.enable = true;
-    services.avahi.publish.userServices = true;
+    services.avahi.settings.publish = {
+      disable-publishing = false;
+      disable-user-service-publishing = false;
+      publish-addresses = true;
+    };
 
     services.shairport-sync.settings = {
       general.output_backend = lib.mkDefault "pulseaudio";
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 5fe004698c0b..ea081eb6f074 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -19,11 +19,13 @@
           services.avahi = {
             enable = true;
             nssmdns4 = true;
-            publish.addresses = true;
-            publish.domain = true;
-            publish.enable = true;
-            publish.userServices = true;
-            publish.workstation = true;
+            settings.publish = {
+              disable-publishing = false;
+              disable-user-service-publishing = false;
+              publish-addresses = true;
+              publish-domain = true;
+              publish-workstation = true;
+            };
             extraServiceFiles.ssh = "${pkgs.avahi}/etc/avahi/services/ssh.service";
             debug = true;
           };
