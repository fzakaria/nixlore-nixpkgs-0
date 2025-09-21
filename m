From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/resolved: RFC42 style settings
Date: Sun, 21 Sep 2025 23:38:56 +0000
Message-ID: <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
In-Reply-To: <445089@nixpkgs.nixlore.dev>
References: <445089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445089/commits/3caa0496291772ef8b41fe871ae4724b9d237179
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 413 ++++++++++++++-----------
 1 file changed, 226 insertions(+), 187 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index bf72d2f2747f..7d6369af0bc2 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -11,24 +11,38 @@ let
 
   dnsmasqResolve = config.services.dnsmasq.enable && config.services.dnsmasq.resolveLocalQueries;
 
-  resolvedConf = ''
-    [Resolve]
-    ${optionalString (
-      config.networking.nameservers != [ ]
-    ) "DNS=${concatStringsSep " " config.networking.nameservers}"}
-    ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
-    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
-    LLMNR=${cfg.llmnr}
-    DNSSEC=${cfg.dnssec}
-    DNSOverTLS=${cfg.dnsovertls}
-    ${config.services.resolved.extraConfig}
-  '';
-
+  format = pkgs.formats.systemd { };
 in
 {
+  imports = [
+    (mkRemovedOptionModule [
+      "services"
+      "resolved"
+      "extraConfig"
+    ] "Use `services.resolved.settings` instead.")
+    (mkRenamedOptionModule
+      [ "services" "resolved" "fallbackDns" ]
+      [ "services" "resolved" "settings" "Resolve" "FallbackDNS" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "resolved" "domains" ]
+      [ "services" "resolved" "settings" "Resolve" "Domains" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "resolved" "llmnr" ]
+      [ "services" "resolved" "settings" "Resolve" "LLMNR" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "resolved" "dnssec" ]
+      [ "services" "resolved" "settings" "Resolve" "DNSSEC" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "resolved" "dnsovertls" ]
+      [ "services" "resolved" "settings" "Resolve" "DNSOverTLS" ]
+    )
+  ];
 
   options = {
-
     services.resolved.enable = mkOption {
       default = false;
       type = types.bool;
@@ -39,128 +53,149 @@ in
       '';
     };
 
-    services.resolved.fallbackDns = mkOption {
-      default = null;
-      example = [
-        "8.8.8.8"
-        "2001:4860:4860::8844"
-      ];
-      type = types.nullOr (types.listOf types.str);
-      description = ''
-        A list of IPv4 and IPv6 addresses to use as the fallback DNS servers.
-        If this option is null, a compiled-in list of DNS servers is used instead.
-        Setting this option to an empty list will override the built-in list to an empty list, disabling fallback.
-      '';
-    };
-
-    services.resolved.domains = mkOption {
-      default = config.networking.search;
-      defaultText = literalExpression "config.networking.search";
-      example = [ "example.com" ];
-      type = types.listOf types.str;
-      description = ''
-        A list of domains. These domains are used as search suffixes
-        when resolving single-label host names (domain names which
-        contain no dot), in order to qualify them into fully-qualified
-        domain names (FQDNs).
-
-        For compatibility reasons, if this setting is not specified,
-        the search domains listed in
-        {file}`/etc/resolv.conf` are used instead, if
-        that file exists and any domains are configured in it.
-      '';
-    };
-
-    services.resolved.llmnr = mkOption {
-      default = "true";
-      example = "false";
-      type = types.enum [
-        "true"
-        "resolve"
-        "false"
-      ];
-      description = ''
-        Controls Link-Local Multicast Name Resolution support
-        (RFC 4795) on the local host.
-
-        If set to
-        - `"true"`: Enables full LLMNR responder and resolver support.
-        - `"false"`: Disables both.
-        - `"resolve"`: Only resolution support is enabled, but responding is disabled.
-      '';
-    };
-
-    services.resolved.dnssec = mkOption {
-      default = "false";
-      example = "true";
-      type = types.enum [
-        "true"
-        "allow-downgrade"
-        "false"
-      ];
+    services.resolved.settings = mkOption {
+      default = { };
       description = ''
-        If set to
-        - `"true"`:
-            all DNS lookups are DNSSEC-validated locally (excluding
-            LLMNR and Multicast DNS). Note that this mode requires a
-            DNS server that supports DNSSEC. If the DNS server does
-            not properly support DNSSEC all validations will fail.
-        - `"allow-downgrade"`:
-            DNSSEC validation is attempted, but if the server does not
-            support DNSSEC properly, DNSSEC mode is automatically
-            disabled. Note that this mode makes DNSSEC validation
-            vulnerable to "downgrade" attacks, where an attacker might
-            be able to trigger a downgrade to non-DNSSEC mode by
-            synthesizing a DNS response that suggests DNSSEC was not
-            supported.
-        - `"false"`: DNS lookups are not DNSSEC validated.
-
-        At the time of September 2023, systemd upstream advise
-        to disable DNSSEC by default as the current code
-        is not robust enough to deal with "in the wild" non-compliant
-        servers, which will usually give you a broken bad experience
-        in addition of insecure.
-      '';
-    };
+        Settings for {file}`/etc/resolved.conf`.
 
-    services.resolved.dnsovertls = mkOption {
-      default = "false";
-      example = "true";
-      type = types.enum [
-        "true"
-        "opportunistic"
-        "false"
-      ];
-      description = ''
-        If set to
-        - `"true"`:
-            all DNS lookups will be encrypted. This requires
-            that the DNS server supports DNS-over-TLS and
-            has a valid certificate. If the hostname was specified
-            via the `address#hostname` format in {option}`services.resolved.domains`
-            then the specified hostname is used to validate its certificate.
-        - `"opportunistic"`:
-            all DNS lookups will attempt to be encrypted, but will fallback
-            to unecrypted requests if the server does not support DNS-over-TLS.
-            Note that this mode does allow for a malicious party to conduct a
-            downgrade attack by immitating the DNS server and pretending to not
-            support encryption.
-        - `"false"`:
-            all DNS lookups are done unencrypted.
-      '';
-    };
-
-    services.resolved.extraConfig = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Extra config to append to resolved.conf.
+        See {manpage}`resolved.conf(5)` for available options.
       '';
+      type = types.submodule {
+        freeformType = format.type;
+        options = {
+          Resolve.DNS = mkOption {
+            default = config.networking.nameservers;
+            defaultText = literalExpression "config.networking.nameservers";
+            example = [
+              "8.8.8.8"
+              "2001:4860:4860::8844"
+            ];
+            type = types.listOf types.str;
+            apply = xs: if xs == [ ] then null else concatStringsSep " " xs;
+            description = ''
+              A list of IPv4 and IPv6 addresses to use as system DNS servers.
+            '';
+          };
+
+          Resolve.FallbackDns = mkOption {
+            default = null;
+            example = [
+              "8.8.8.8"
+              "2001:4860:4860::8844"
+            ];
+            type = types.nullOr (types.listOf types.str);
+            apply = xs: if xs == null then null else concatStringsSep " " xs;
+            description = ''
+              A list of IPv4 and IPv6 addresses to use as the fallback DNS servers.
+              If this option is null, a compiled-in list of DNS servers is used instead.
+              Setting this option to an empty list will override the built-in list to an empty list, disabling fallback.
+            '';
+          };
+
+          Resolve.Domains = mkOption {
+            default = config.networking.search;
+            defaultText = literalExpression "config.networking.search";
+            example = [ "example.com" ];
+            type = types.listOf types.str;
+            apply = xs: if xs == [ ] then null else concatStringsSep " " xs;
+            description = ''
+              A list of domains. These domains are used as search suffixes
+              when resolving single-label host names (domain names which
+              contain no dot), in order to qualify them into fully-qualified
+              domain names (FQDNs).
+
+              For compatibility reasons, if this setting is not specified,
+              the search domains listed in
+              {file}`/etc/resolv.conf` are used instead, if
+              that file exists and any domains are configured in it.
+            '';
+          };
+
+          Resolve.LLMNR = mkOption {
+            default = "true";
+            example = "false";
+            type = types.enum [
+              "true"
+              "resolve"
+              "false"
+            ];
+            description = ''
+              Controls Link-Local Multicast Name Resolution support
+              (RFC 4795) on the local host.
+
+              If set to
+              - `"true"`: Enables full LLMNR responder and resolver support.
+              - `"false"`: Disables both.
+              - `"resolve"`: Only resolution support is enabled, but responding is disabled.
+            '';
+          };
+
+          Resolve.DNSSEC = mkOption {
+            default = "false";
+            example = "true";
+            type = types.enum [
+              "true"
+              "allow-downgrade"
+              "false"
+            ];
+            description = ''
+              If set to
+              - `"true"`:
+                  all DNS lookups are DNSSEC-validated locally (excluding
+                  LLMNR and Multicast DNS). Note that this mode requires a
+                  DNS server that supports DNSSEC. If the DNS server does
+                  not properly support DNSSEC all validations will fail.
+              - `"allow-downgrade"`:
+                  DNSSEC validation is attempted, but if the server does not
+                  support DNSSEC properly, DNSSEC mode is automatically
+                  disabled. Note that this mode makes DNSSEC validation
+                  vulnerable to "downgrade" attacks, where an attacker might
+                  be able to trigger a downgrade to non-DNSSEC mode by
+                  synthesizing a DNS response that suggests DNSSEC was not
+                  supported.
+              - `"false"`: DNS lookups are not DNSSEC validated.
+
+              At the time of September 2023, systemd upstream advise
+              to disable DNSSEC by default as the current code
+              is not robust enough to deal with "in the wild" non-compliant
+              servers, which will usually give you a broken bad experience
+              in addition of insecure.
+            '';
+          };
+
+          Resolve.DNSOverTLS = mkOption {
+            default = "false";
+            example = "true";
+            type = types.enum [
+              "true"
+              "opportunistic"
+              "false"
+            ];
+            description = ''
+              If set to
+              - `"true"`:
+                  all DNS lookups will be encrypted. This requires
+                  that the DNS server supports DNS-over-TLS and
+                  has a valid certificate. If the hostname was specified
+                  via the `address#hostname` format in {option}`services.resolved.domains`
+                  then the specified hostname is used to validate its certificate.
+              - `"opportunistic"`:
+                  all DNS lookups will attempt to be encrypted, but will fallback
+                  to unecrypted requests if the server does not support DNS-over-TLS.
+                  Note that this mode does allow for a malicious party to conduct a
+                  downgrade attack by immitating the DNS server and pretending to not
+                  support encryption.
+              - `"false"`:
+                  all DNS lookups are done unencrypted.
+            '';
+          };
+        };
+      };
     };
 
     boot.initrd.services.resolved.enable = mkOption {
       default = config.boot.initrd.systemd.network.enable;
-      defaultText = "config.boot.initrd.systemd.network.enable";
+      defaultText = literalExpression "config.boot.initrd.systemd.network.enable";
       description = ''
         Whether to enable resolved for stage 1 networking.
         Uses the toplevel 'services.resolved' options for 'resolved.conf'
@@ -169,80 +204,84 @@ in
 
   };
 
-  config = mkMerge [
-    (mkIf cfg.enable {
+  config =
+    let
+      resolvedConf = format.generate "resolved.conf" cfg.settings;
+    in
+    mkMerge [
+      (mkIf cfg.enable {
 
-      assertions = [
-        {
-          assertion = !config.networking.useHostResolvConf;
-          message = "Using host resolv.conf is not supported with systemd-resolved";
-        }
-      ];
+        assertions = [
+          {
+            assertion = !config.networking.useHostResolvConf;
+            message = "Using host resolv.conf is not supported with systemd-resolved";
+          }
+        ];
 
-      users.users.systemd-resolve.group = "systemd-resolve";
+        users.users.systemd-resolve.group = "systemd-resolve";
 
-      # add resolve to nss hosts database if enabled and nscd enabled
-      # system.nssModules is configured in nixos/modules/system/boot/systemd.nix
-      # added with order 501 to allow modules to go before with mkBefore
-      system.nssDatabases.hosts = (mkOrder 501 [ "resolve [!UNAVAIL=return]" ]);
+        # add resolve to nss hosts database if enabled and nscd enabled
+        # system.nssModules is configured in nixos/modules/system/boot/systemd.nix
+        # added with order 501 to allow modules to go before with mkBefore
+        system.nssDatabases.hosts = (mkOrder 501 [ "resolve [!UNAVAIL=return]" ]);
 
-      systemd.additionalUpstreamSystemUnits = [
-        "systemd-resolved.service"
-      ];
+        systemd.additionalUpstreamSystemUnits = [
+          "systemd-resolved.service"
+        ];
 
-      systemd.services.systemd-resolved = {
-        wantedBy = [ "sysinit.target" ];
-        aliases = [ "dbus-org.freedesktop.resolve1.service" ];
-        reloadTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
-        stopIfChanged = false;
-      };
+        systemd.services.systemd-resolved = {
+          wantedBy = [ "sysinit.target" ];
+          aliases = [ "dbus-org.freedesktop.resolve1.service" ];
+          reloadTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
+          stopIfChanged = false;
+        };
 
-      environment.etc = {
-        "systemd/resolved.conf".text = resolvedConf;
+        environment.etc = {
+          "systemd/resolved.conf".source = resolvedConf;
 
-        # symlink the dynamic stub resolver of resolv.conf as recommended by upstream:
-        # https://www.freedesktop.org/software/systemd/man/systemd-resolved.html#/etc/resolv.conf
-        "resolv.conf".source = "/run/systemd/resolve/stub-resolv.conf";
-      }
-      // optionalAttrs dnsmasqResolve {
-        "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
-      };
+          # symlink the dynamic stub resolver of resolv.conf as recommended by upstream:
+          # https://www.freedesktop.org/software/systemd/man/systemd-resolved.html#/etc/resolv.conf
+          "resolv.conf".source = "/run/systemd/resolve/stub-resolv.conf";
+        }
+        // optionalAttrs dnsmasqResolve {
+          "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
+        };
 
-      # If networkmanager is enabled, ask it to interface with resolved.
-      networking.networkmanager.dns = "systemd-resolved";
+        # If networkmanager is enabled, ask it to interface with resolved.
+        networking.networkmanager.dns = "systemd-resolved";
 
-      networking.resolvconf.package = pkgs.systemd;
+        networking.resolvconf.package = pkgs.systemd;
 
-    })
+      })
 
-    (mkIf config.boot.initrd.services.resolved.enable {
+      (mkIf config.boot.initrd.services.resolved.enable {
 
-      assertions = [
-        {
-          assertion = config.boot.initrd.systemd.enable;
-          message = "'boot.initrd.services.resolved.enable' can only be enabled with systemd stage 1.";
-        }
-      ];
+        assertions = [
+          {
+            assertion = config.boot.initrd.systemd.enable;
+            message = "'boot.initrd.services.resolved.enable' can only be enabled with systemd stage 1.";
+          }
+        ];
 
-      boot.initrd.systemd = {
-        contents = {
-          "/etc/systemd/resolved.conf".text = resolvedConf;
-        };
+        boot.initrd.systemd = {
+          contents = {
+            "/etc/systemd/resolved.conf".source = resolvedConf;
+          };
 
-        tmpfiles.settings.systemd-resolved-stub."/etc/resolv.conf".L.argument =
-          "/run/systemd/resolve/stub-resolv.conf";
+          tmpfiles.settings.systemd-resolved-stub."/etc/resolv.conf".L.argument =
+            "/run/systemd/resolve/stub-resolv.conf";
 
-        additionalUpstreamUnits = [ "systemd-resolved.service" ];
-        users.systemd-resolve = { };
-        groups.systemd-resolve = { };
-        storePaths = [ "${config.boot.initrd.systemd.package}/lib/systemd/systemd-resolved" ];
-        services.systemd-resolved = {
-          wantedBy = [ "sysinit.target" ];
-          aliases = [ "dbus-org.freedesktop.resolve1.service" ];
+          additionalUpstreamUnits = [ "systemd-resolved.service" ];
+          users.systemd-resolve = { };
+          groups.systemd-resolve = { };
+          storePaths = [ "${config.boot.initrd.systemd.package}/lib/systemd/systemd-resolved" ];
+          services.systemd-resolved = {
+            wantedBy = [ "sysinit.target" ];
+            aliases = [ "dbus-org.freedesktop.resolve1.service" ];
+          };
         };
-      };
 
-    })
-  ];
+      })
+    ];
 
 }
