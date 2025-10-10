From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: add support for DNS-SD configuration files
Date: Fri, 10 Oct 2025 23:36:22 +0000
Message-ID: <450842.patch.b85b2a8ff206@nixpkgs.nixlore.dev>
In-Reply-To: <450842@nixpkgs.nixlore.dev>
References: <450842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450842/commits/b85b2a8ff20693768f56fe34d289367f9ae53546
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature is described by man page systemd.dnssd(5),
it allows adding custom DNS-SD records to systemd-resolved

Added MulticastDNS field to the resolved settings
Added openFirewallMdns to open the firewall for mDNS broadcasts
Added assertions to ensure MulticastDNS and Avahi aren't enabled together
as well as to ensure MulticastDNS is enabled when DNS-SD records are
configured
Added a simple test
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/system/boot/resolved.nix        | 154 +++++++++++++++++-
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/avahi.nix                         |   1 +
 nixos/tests/guix/publish.nix                  |   3 +
 nixos/tests/systemd-resolved-dnssd.nix        |  44 +++++
 6 files changed, 203 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/systemd-resolved-dnssd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5d9cc78190ec..e4186b2c5e64 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -37,3 +37,5 @@
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
+
+- `resolved` gained an option to publish custom DNS-SD records over Multicast DNS via `services.resolved.dnssd`.
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index da2b57285a76..f8d57432d319 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -49,6 +49,20 @@ let
     ) settings;
 
   resolvedConf = settingsToSections (transformSettings cfg.settings);
+
+  escapeDnsTxt =
+    let
+      dictionary = {
+        "\t" = "\\t";
+        "\n" = "\\n";
+        "\r" = "\\r";
+        " " = "\\x20";
+        "\"" = ''\\"'';
+        "\\" = "\\\\";
+      };
+      names = builtins.attrNames dictionary;
+    in
+    builtins.replaceStrings names (map (n: builtins.getAttr n dictionary) names);
 in
 {
   imports = [
@@ -83,6 +97,8 @@ in
     services.resolved = {
       enable = lib.mkEnableOption "the Systemd DNS resolver daemon (systemd-resolved)";
 
+      openFirewallMdns = lib.mkEnableOption "opening the Multicast DNS port (UDP 5353) in the firewall";
+
       settings.Resolve = mkOption {
         description = ''
           Settings option for systemd-resolved.
@@ -130,6 +146,20 @@ in
                 List of search domains used to complete unqualified name lookups.
               '';
             };
+
+            MulticastDNS = mkOption {
+              type = unitOption;
+              default = true;
+              example = false;
+              description = ''
+                Controls Multicast DNS support (RFC 6762) on the local host.
+
+                If set to
+                - `true`: Enables full Multicast DNS responder and resolver support.
+                - `false`: Disables both.
+                - `"resolve"`: Only resolution support is enabled, but responding is disabled.
+              '';
+            };
           };
         };
       };
@@ -154,7 +184,110 @@ in
           }
         );
       };
+    };
+
+    services.resolved.dnssd = mkOption {
+      default = { };
+      example = {
+        http = {
+          Service = {
+            Name = "%H";
+            Type = "_http._tcp";
+            Port = 80;
+            TxtText = [
+              "path=/stats/index.html"
+              "t=temperature_sensor"
+            ];
+          };
+        };
+      };
+      description = ''
+        DNS-SD configurations which specify discoverable network services
+        announced in a local network with Multicast DNS broadcasts
+      '';
+      type = types.attrsOf (
+        types.submodule (
+          { name, ... }:
+          {
+            freeformType = types.attrsOf unitOption;
+            options = {
+              Service.Name = mkOption {
+                type = unitOption;
+                default = name;
+                example = "webserver";
+                description = ''
+                  An instance name of the network service as defined in the section 4.1.1 of RFC 6763
+
+                  If undefined, the name of the attribute will be used.
+
+                  The option supports simple specifier expansion, like %H for the hostname of the running system,
+                  the list of available specifiers is documented in {manpage}`systemd.dnssd(5)`.
+                '';
+              };
+
+              Service.Type = mkOption {
+                type = unitOption;
+                example = "_http._tcp";
+                description = "A type of the network service as defined in the section 4.1.2 of RFC 6763";
+              };
 
+              Service.SubType = mkOption {
+                type = unitOption;
+                default = null;
+                example = "_printer";
+                description = "A subtype of the network service as defined in the section 7.1 of RFC 6763";
+              };
+
+              Service.Port = mkOption {
+                type = unitOption;
+                example = 80;
+                description = "An IP port number of the network service";
+              };
+
+              Service.Priority = mkOption {
+                type = unitOption;
+                default = null;
+                description = "A priority number set in SRV resource records corresponding to the network service";
+              };
+
+              Service.Weight = mkOption {
+                type = unitOption;
+                default = null;
+                description = "A weight number set in SRV resource records corresponding to the network service";
+              };
+
+              Service.TxtText = mkOption {
+                type = unitOption;
+                example = [ "path=/portal/index.html" ];
+                default = [ ];
+                apply = x: concatStringsSep " " (map escapeDnsTxt x);
+                description = ''
+                  A list of arbitrary key/value pairs conveying additional information about the named service
+                  in the corresponding TXT resource record
+                '';
+              };
+
+              Service.TxtData = mkOption {
+                type = unitOption;
+                example = [ "path=L3BvcnRhbC9pbmRleC5odG1s" ];
+                default = [ ];
+                apply = x: concatStringsSep " " (map escapeDnsTxt x);
+                description = ''
+                  A list of arbitrary key/value pairs conveying additional information about the named service
+                  in the corresponding TXT resource record where the values are base64-encoded string
+                  representation of binary data
+
+                  Note that you can avoid "Import From Derivation" by directly writing a .conf file
+                  with just the Service section and a TxtData field in the "drop-in" directory for a service, i.e.
+                  ```
+                  environment.etc."systemd/dnssd/<name>.dnssd.d/extra.conf".source = pkgs.runCommand ...
+                  ```
+                '';
+              };
+            };
+          }
+        )
+      );
     };
 
     boot.initrd.services.resolved.enable = mkOption {
@@ -176,6 +309,14 @@ in
           assertion = !config.networking.useHostResolvConf;
           message = "Using host resolv.conf is not supported with systemd-resolved";
         }
+        {
+          assertion = cfg.settings.Resolve.MulticastDNS != false -> !config.services.avahi.enable;
+          message = "services.resolved.multicastDns and services.avahi are incompatible";
+        }
+        {
+          assertion = cfg.dnssd != { } -> cfg.settings.Resolve.MulticastDNS == true;
+          message = "Resolve.MulticastDNS must be enabled to support DNS-SD configurations";
+        }
       ];
 
       users.users.systemd-resolve.group = "systemd-resolve";
@@ -195,7 +336,8 @@ in
         ]
         ++ mapAttrsToList (
           name: _: config.environment.etc."systemd/dns-delegate.d/${name}.dns-delegate".source
-        ) cfg.dnsDelegates;
+        ) cfg.dnsDelegates
+        ++ mapAttrsToList (name: _: config.environment.etc."systemd/dnssd/${name}.dnssd".source) cfg.dnssd;
         stopIfChanged = false;
       };
 
@@ -214,7 +356,15 @@ in
         nameValuePair "systemd/dns-delegate.d/${name}.dns-delegate" {
           text = settingsToSections (transformSettings value);
         }
-      ) cfg.dnsDelegates;
+      ) cfg.dnsDelegates
+      // mapAttrs' (name: contents: {
+        name = "systemd/dnssd/${name}.dnssd";
+        value.text = settingsToSections contents;
+      }) cfg.dnssd;
+
+      networking.firewall = mkIf cfg.openFirewallMdns {
+        allowedUDPPorts = [ 5353 ];
+      };
 
       # If networkmanager is enabled, ask it to interface with resolved.
       networking.networkmanager.dns = "systemd-resolved";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6c4df7e2e3f4..298a91ad7496 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1659,6 +1659,7 @@ in
   systemd-pstore = runTest ./systemd-pstore.nix;
   systemd-repart = handleTest ./systemd-repart.nix { };
   systemd-resolved = runTest ./systemd-resolved.nix;
+  systemd-resolved-dnssd = runTest ./systemd-resolved-dnssd.nix;
   systemd-shutdown = runTest {
     imports = [ ./systemd-shutdown.nix ];
     _module.args.systemdStage1 = false;
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 9568c4fffb55..062f536de357 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -32,6 +32,7 @@
             useNetworkd = true;
             useDHCP = false;
           };
+          services.resolved.settings.Resolve.MulticastDNS = false;
         };
     in
     {
diff --git a/nixos/tests/guix/publish.nix b/nixos/tests/guix/publish.nix
index 1b631ea94c14..6f7bb49bfe6c 100644
--- a/nixos/tests/guix/publish.nix
+++ b/nixos/tests/guix/publish.nix
@@ -28,6 +28,9 @@ import ../make-test-python.nix (
                 userServices = true;
               };
             };
+
+            # Disable systemd-resolved's MDNS service
+            services.resolved.settings.Resolve.MulticastDNS = false;
           };
       in
       {
diff --git a/nixos/tests/systemd-resolved-dnssd.nix b/nixos/tests/systemd-resolved-dnssd.nix
new file mode 100644
index 000000000000..dd44c78c997f
--- /dev/null
+++ b/nixos/tests/systemd-resolved-dnssd.nix
@@ -0,0 +1,44 @@
+{
+  name = "systemd-resolved-dnssd";
+  meta.maintainers = [ ];
+
+  nodes.responder = {
+    services.resolved = {
+      enable = true;
+      openFirewallMdns = true;
+
+      settings.Resolve.MulticastDNS = true;
+
+      dnssd = {
+        name.Service = {
+          Type = "_http._tcp";
+          Port = 80;
+          TxtText = [
+            "ok=yes"
+            "bad\t\n\r \"\\=strings\t\n\r \"\\"
+            "unicode=é_é"
+          ];
+        };
+      };
+    };
+  };
+
+  nodes.querier = {
+    services.resolved = {
+      enable = true;
+      openFirewallMdns = true;
+
+      settings.Resolve.MulticastDNS = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    responder.wait_for_unit("multi-user.target")
+    querier.wait_for_unit("multi-user.target")
+
+    query = querier.succeed("resolvectl service name._http._tcp.local")
+    assert "responder.local" in query
+    assert "ok=yes" in query
+  '';
+}
