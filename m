From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/avahi: migrate settings to rfc42
Date: Mon, 18 May 2026 12:01:55 +0000
Message-ID: <521552.patch.35e93e4535a7@nixpkgs.nixlore.dev>
In-Reply-To: <521552@nixpkgs.nixlore.dev>
References: <521552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521552/commits/35e93e4535a7ee95e3be63f4817522e389580a71
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to enable uncovered features and it seemed harder than necessary

renamed keys
---
 .../services/networking/avahi-daemon.nix      | 505 ++++++++++++------
 1 file changed, 334 insertions(+), 171 deletions(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 6d22b752b2e5..b10c369eef96 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -7,45 +7,20 @@
 let
   cfg = config.services.avahi;
 
-  avahiDaemonConf =
-    with cfg;
-    pkgs.writeText "avahi-daemon.conf" ''
-      [server]
-      ${
-        # Users can set `networking.hostName' to the empty string, when getting
-        # a host name from DHCP.  In that case, let Avahi take whatever the
-        # current host name is; setting `host-name' to the empty string in
-        # `avahi-daemon.conf' would be invalid.
-        lib.optionalString (hostName != "") "host-name=${hostName}"
-      }
-      browse-domains=${lib.concatStringsSep ", " browseDomains}
-      use-ipv4=${lib.boolToYesNo ipv4}
-      use-ipv6=${lib.boolToYesNo ipv6}
-      ${lib.optionalString (
-        allowInterfaces != null
-      ) "allow-interfaces=${lib.concatStringsSep "," allowInterfaces}"}
-      ${lib.optionalString (
-        denyInterfaces != null
-      ) "deny-interfaces=${lib.concatStringsSep "," denyInterfaces}"}
-      ${lib.optionalString (domainName != null) "domain-name=${domainName}"}
-      allow-point-to-point=${lib.boolToYesNo allowPointToPoint}
-      ${lib.optionalString (cacheEntriesMax != null) "cache-entries-max=${toString cacheEntriesMax}"}
-
-      [wide-area]
-      enable-wide-area=${lib.boolToYesNo wideArea}
-
-      [publish]
-      disable-publishing=${lib.boolToYesNo (!publish.enable)}
-      disable-user-service-publishing=${lib.boolToYesNo (!publish.userServices)}
-      publish-addresses=${lib.boolToYesNo (publish.userServices || publish.addresses)}
-      publish-hinfo=${lib.boolToYesNo publish.hinfo}
-      publish-workstation=${lib.boolToYesNo publish.workstation}
-      publish-domain=${lib.boolToYesNo publish.domain}
-
-      [reflector]
-      enable-reflector=${lib.boolToYesNo reflector}
-      ${extraConfig}
-    '';
+  settingsFormat = pkgs.formats.ini {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString =
+        v: if lib.isBool v then lib.boolToYesNo v else lib.generators.mkValueStringDefault { } v;
+    } "=";
+    listToValue = lib.concatMapStringsSep ", " (lib.generators.mkValueStringDefault { });
+  };
+
+  avahiDaemonConf = pkgs.concatText "avahi-daemon.conf" [
+    (settingsFormat.generate "avahi-daemon.conf" (
+      lib.filterAttrsRecursive (_: v: v != null) cfg.settings
+    ))
+    (pkgs.writeText "avahi-daemon-extra.conf" cfg.extraConfig)
+  ];
 in
 {
   imports = [
@@ -70,6 +45,152 @@ in
 
     package = lib.mkPackageOption pkgs "avahi" { };
 
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          server = {
+            "host-name" = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
+              default = null;
+              description = ''
+                Host name advertised on the LAN. If unset, Avahi will use the
+                system host name.
+              '';
+            };
+
+            domain-name = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
+              default = null;
+              description = "Domain name for all advertisements.";
+            };
+
+            browse-domains = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ ];
+              description = "List of non-local DNS domains to be browsed.";
+            };
+
+            use-ipv4 = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Whether to use IPv4.";
+            };
+
+            use-ipv6 = lib.mkOption {
+              type = lib.types.bool;
+              default = config.networking.enableIPv6;
+              defaultText = lib.literalExpression "config.networking.enableIPv6";
+              description = "Whether to use IPv6.";
+            };
+
+            allow-interfaces = lib.mkOption {
+              type = lib.types.nullOr (lib.types.listOf lib.types.str);
+              default = null;
+              description = ''
+                List of network interfaces that should be used by the {command}`avahi-daemon`.
+                Other interfaces will be ignored. If `null`, all local interfaces
+                except loopback and point-to-point will be used.
+              '';
+            };
+
+            deny-interfaces = lib.mkOption {
+              type = lib.types.nullOr (lib.types.listOf lib.types.str);
+              default = null;
+              description = ''
+                List of network interfaces that should be ignored by the
+                {command}`avahi-daemon`. Other unspecified interfaces will be
+                used, unless `allow-interfaces` is set. This option takes
+                precedence over `allow-interfaces`.
+              '';
+            };
+
+            allow-point-to-point = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to use POINTTOPOINT interfaces. Might make mDNS
+                unreliable due to usually large latencies with such links and
+                opens a potential security hole by allowing mDNS access from
+                Internet connections.
+              '';
+            };
+
+            cache-entries-max = lib.mkOption {
+              type = lib.types.nullOr lib.types.int;
+              default = null;
+              description = ''
+                Number of resource records to be cached per interface. Use 0 to
+                disable caching. Avahi daemon defaults to 4096 if not set.
+              '';
+            };
+          };
+
+          wide-area.enable-wide-area = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Whether to enable wide-area service discovery.";
+          };
+
+          publish = {
+            disable-publishing = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Whether to disable publishing in general.";
+            };
+
+            disable-user-service-publishing = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Whether to disable publishing user services.";
+            };
+
+            publish-addresses = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Whether to register mDNS address records for all local IP addresses.";
+            };
+
+            publish-hinfo = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to register a mDNS HINFO record which contains
+                information about the local operating system and CPU.
+              '';
+            };
+
+            publish-workstation = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to register a service of type "_workstation._tcp" on the
+                local LAN.
+              '';
+            };
+
+            publish-domain = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Whether to announce the locally used domain name for browsing by other hosts.";
+            };
+          };
+
+          reflector.enable-reflector = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Reflect incoming mDNS requests to all allowed network interfaces.";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for {file}`avahi-daemon.conf` as a Nix attribute set.
+        See {manpage}`avahi-daemon.conf(5)` for available options.
+      '';
+    };
+
     hostName = lib.mkOption {
       type = lib.types.str;
       default = config.networking.hostName;
@@ -304,11 +425,8 @@ in
     debug = lib.mkEnableOption "debug logging";
   };
 
-  config = lib.mkIf cfg.enable {
-    warnings = [
-      (lib.mkIf cfg.wideArea "Enabling `services.avahi.wideArea` exposes this system to `CVE-2024-52615`.")
-    ];
-
+  config = lib.mkMerge [
+    {
     assertions = [
       {
         assertion = cfg.nssmdnsFull -> (cfg.nssmdns4 || cfg.nssmdns6);
@@ -318,141 +436,186 @@ in
       }
     ];
 
-    users.users.avahi = {
-      description = "avahi-daemon privilege separation user";
-      home = "/var/empty";
-      group = "avahi";
-      isSystemUser = true;
-    };
-
-    users.groups.avahi = { };
-
-    system.nssModules = lib.optional (cfg.nssmdns4 || cfg.nssmdns6) pkgs.nssmdns;
-    system.nssDatabases.hosts =
-      let
-        mdns =
-          if (cfg.nssmdns4 && cfg.nssmdns6) then
-            "mdns"
-          else if (!cfg.nssmdns4 && cfg.nssmdns6) then
-            "mdns6"
-          else if (cfg.nssmdns4 && !cfg.nssmdns6) then
-            "mdns4"
-          else
-            "";
-      in
-      lib.optionals (cfg.nssmdns4 || cfg.nssmdns6) (
-        lib.mkMerge [
-          (lib.mkBefore [ "${mdns}_minimal [NOTFOUND=return]" ]) # before resolve
-          (lib.mkAfter (lib.optional cfg.nssmdnsFull "${mdns}")) # after dns
-        ]
-      );
-
-    environment.systemPackages = [ cfg.package ];
-
-    environment.etc = (
-      lib.mapAttrs' (
-        n: v:
-        lib.nameValuePair "avahi/services/${n}.service" {
-          ${if lib.types.path.check v then "source" else "text"} = v;
+    warnings = [
+      (lib.mkIf cfg.wideArea "Enabling `services.avahi.wideArea` exposes this system to `CVE-2024-52615`.")
+    ];
+  }
+    {
+      services.avahi.settings = lib.mkMerge [
+        {
+          server = {
+            "browse-domains" = lib.mkDefault cfg.browseDomains;
+            "use-ipv4" = lib.mkDefault cfg.ipv4;
+            "use-ipv6" = lib.mkDefault cfg.ipv6;
+            "domain-name" = lib.mkDefault cfg.domainName;
+            "allow-point-to-point" = lib.mkDefault cfg.allowPointToPoint;
+          };
+
+          "wide-area"."enable-wide-area" = lib.mkDefault cfg.wideArea;
+
+          publish = {
+            "disable-publishing" = lib.mkDefault (!cfg.publish.enable);
+            "disable-user-service-publishing" = lib.mkDefault (!cfg.publish.userServices);
+            "publish-addresses" = lib.mkDefault (cfg.publish.userServices || cfg.publish.addresses);
+            "publish-hinfo" = lib.mkDefault cfg.publish.hinfo;
+            "publish-workstation" = lib.mkDefault cfg.publish.workstation;
+            "publish-domain" = lib.mkDefault cfg.publish.domain;
+          };
+
+          reflector."enable-reflector" = lib.mkDefault cfg.reflector;
         }
-      ) cfg.extraServiceFiles
-    );
-
-    systemd.sockets.avahi-daemon = {
-      description = "Avahi mDNS/DNS-SD Stack Activation Socket";
-      listenStreams = [ "/run/avahi-daemon/socket" ];
-      wantedBy = [ "sockets.target" ];
-      after = [
-        # Ensure that `/run/avahi-daemon` owned by `avahi` is created by `systemd.tmpfiles.rules` before the `avahi-daemon.socket`,
-        # otherwise `avahi-daemon.socket` will automatically create it owned by `root`, which will cause `avahi-daemon.service` to fail.
-        "systemd-tmpfiles-setup.service"
-      ];
-    };
-
-    systemd.tmpfiles.rules = [ "d /run/avahi-daemon - avahi avahi -" ];
-
-    systemd.services.avahi-daemon = {
-      description = "Avahi mDNS/DNS-SD Stack";
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "avahi-daemon.socket" ];
-      documentation = [
-        "man:avahi-daemon(8)"
-        "man:avahi-daemon.conf(5)"
-        "man:avahi.hosts(5)"
-        "man:avahi.service(5)"
+        (lib.mkIf (cfg.hostName != "") {
+          server."host-name" = lib.mkDefault cfg.hostName;
+        })
+        (lib.mkIf (cfg.allowInterfaces != null) {
+          server."allow-interfaces" = lib.mkDefault cfg.allowInterfaces;
+        })
+        (lib.mkIf (cfg.denyInterfaces != null) {
+          server."deny-interfaces" = lib.mkDefault cfg.denyInterfaces;
+        })
+        (lib.mkIf (cfg.cacheEntriesMax != null) {
+          server."cache-entries-max" = lib.mkDefault cfg.cacheEntriesMax;
+        })
       ];
+    }
+
+    (lib.mkIf cfg.enable {
+      users.users.avahi = {
+        description = "avahi-daemon privilege separation user";
+        home = "/var/empty";
+        group = "avahi";
+        isSystemUser = true;
+      };
 
-      # Make NSS modules visible so that `avahi_nss_support ()' can
-      # return a sensible value.
-      environment.LD_LIBRARY_PATH = config.system.nssModules.path;
-
-      path = [
-        pkgs.coreutils
-        cfg.package
-      ];
+      users.groups.avahi = { };
+
+      system.nssModules = lib.optional (cfg.nssmdns4 || cfg.nssmdns6) pkgs.nssmdns;
+      system.nssDatabases.hosts =
+        let
+          mdns =
+            if (cfg.nssmdns4 && cfg.nssmdns6) then
+              "mdns"
+            else if (!cfg.nssmdns4 && cfg.nssmdns6) then
+              "mdns6"
+            else if (cfg.nssmdns4 && !cfg.nssmdns6) then
+              "mdns4"
+            else
+              "";
+        in
+        lib.optionals (cfg.nssmdns4 || cfg.nssmdns6) (
+          lib.mkMerge [
+            (lib.mkBefore [ "${mdns}_minimal [NOTFOUND=return]" ]) # before resolve
+            (lib.mkAfter (lib.optional cfg.nssmdnsFull "${mdns}")) # after dns
+          ]
+        );
+
+      environment.systemPackages = [ cfg.package ];
+
+      environment.etc = (
+        lib.mapAttrs' (
+          n: v:
+          lib.nameValuePair "avahi/services/${n}.service" {
+            ${if lib.types.path.check v then "source" else "text"} = v;
+          }
+        ) cfg.extraServiceFiles
+      );
 
-      serviceConfig = {
-        NotifyAccess = "main";
-        BusName = "org.freedesktop.Avahi";
-        Type = "dbus";
-        ExecStart = "${cfg.package}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf} ${lib.optionalString cfg.debug "--debug"}";
-        ConfigurationDirectory = "avahi/services";
-
-        # Hardening
-        CapabilityBoundingSet = [
-          # https://github.com/avahi/avahi/blob/v0.9-rc1/avahi-daemon/caps.c#L38
-          "CAP_SYS_CHROOT"
-          "CAP_SETUID"
-          "CAP_SETGID"
+      systemd.sockets.avahi-daemon = {
+        description = "Avahi mDNS/DNS-SD Stack Activation Socket";
+        listenStreams = [ "/run/avahi-daemon/socket" ];
+        wantedBy = [ "sockets.target" ];
+        after = [
+          # Ensure that `/run/avahi-daemon` owned by `avahi` is created by `systemd.tmpfiles.rules` before the `avahi-daemon.socket`,
+          # otherwise `avahi-daemon.socket` will automatically create it owned by `root`, which will cause `avahi-daemon.service` to fail.
+          "systemd-tmpfiles-setup.service"
         ];
-        DevicePolicy = "closed";
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = false;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProtectSystem = "strict";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_NETLINK"
-          "AF_UNIX"
+      };
+
+      systemd.tmpfiles.rules = [ "d /run/avahi-daemon - avahi avahi -" ];
+
+      systemd.services.avahi-daemon = {
+        description = "Avahi mDNS/DNS-SD Stack";
+        wantedBy = [ "multi-user.target" ];
+        requires = [ "avahi-daemon.socket" ];
+        documentation = [
+          "man:avahi-daemon(8)"
+          "man:avahi-daemon.conf(5)"
+          "man:avahi.hosts(5)"
+          "man:avahi.service(5)"
         ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-          "@chown setgroups setresuid"
-        ]
-        ++ lib.optionals pkgs.stdenv.hostPlatform.is32bit [
-          # glibc's setresuid()/setgroups() invoke the kernel's 32-bit compat
-          # syscalls (setresuid32/setgroups32) on 32-bit architectures --
-          # distinct syscalls from the ones already allowlisted above, so
-          # without these 2, avahi-daemon is killed with SIGSYS as soon as it
-          # tries to drop privileges.
-          "setgroups32"
-          "setresuid32"
+
+        # Make NSS modules visible so that `avahi_nss_support ()' can
+        # return a sensible value.
+        environment.LD_LIBRARY_PATH = config.system.nssModules.path;
+
+        path = [
+          pkgs.coreutils
+          cfg.package
         ];
-        UMask = "0077";
+
+        serviceConfig = {
+          NotifyAccess = "main";
+          BusName = "org.freedesktop.Avahi";
+          Type = "dbus";
+          ExecStart = "${cfg.package}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf} ${lib.optionalString cfg.debug "--debug"}";
+          ConfigurationDirectory = "avahi/services";
+
+          # Hardening
+          CapabilityBoundingSet = [
+            # https://github.com/avahi/avahi/blob/v0.9-rc1/avahi-daemon/caps.c#L38
+            "CAP_SYS_CHROOT"
+            "CAP_SETUID"
+            "CAP_SETGID"
+          ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          PrivateUsers = false;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "@chown setgroups setresuid"
+          ]
+          ++ lib.optionals pkgs.stdenv.hostPlatform.is32bit [
+            # glibc's setresuid()/setgroups() invoke the kernel's 32-bit compat
+            # syscalls (setresuid32/setgroups32) on 32-bit architectures --
+            # distinct syscalls from the ones already allowlisted above, so
+            # without these 2, avahi-daemon is killed with SIGSYS as soon as it
+            # tries to drop privileges.
+            "setgroups32"
+            "setresuid32"
+          ];
+          UMask = "0077";
+        };
       };
-    };
 
-    services.dbus.enable = true;
-    services.dbus.packages = [ cfg.package ];
+      services.dbus.enable = true;
+      services.dbus.packages = [ cfg.package ];
 
-    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ 5353 ];
-  };
+      networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ 5353 ];
+    })
+  ];
 }
