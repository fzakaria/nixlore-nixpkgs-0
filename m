From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: add support for static records
Date: Fri, 13 Nov 2026 14:25:55 +0000
Message-ID: <587701.patch.efefe3cf2702@nixpkgs.nixlore.dev>
In-Reply-To: <587701@nixpkgs.nixlore.dev>
References: <587701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587701/commits/efefe3cf27025a70f72895b2a95cf64da9eec2b1
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 24 ++++++++++++++++++++++--
 nixos/tests/systemd-resolved.nix       | 23 ++++++++++++++++++++++-
 2 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 3e6ef4b0d43d..098a211c728c 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  pkgs,
   utils,
   ...
 }:
@@ -49,6 +50,8 @@ let
     ) (lib.filterAttrs (key: value: value != null) settings);
 
   resolvedConf = settingsToSections { Resolve = transformSettings cfg.settings.Resolve; };
+
+  rrFormat = pkgs.formats.json { };
 in
 {
   imports = [
@@ -155,6 +158,14 @@ in
         );
       };
 
+      rr = mkOption {
+        description = ''
+          Local static DNS resource record definitions.
+          See {manpage}`systemd.rr(5)` for all available options.
+        '';
+        default = { };
+        type = types.attrsOf rrFormat.type;
+      };
     };
 
     boot.initrd.services.resolved.enable = mkOption {
@@ -199,7 +210,10 @@ in
         ]
         ++ mapAttrsToList (
           name: _: config.environment.etc."systemd/dns-delegate.d/${name}.dns-delegate".source
-        ) cfg.dnsDelegates;
+        ) cfg.dnsDelegates
+        ++ mapAttrsToList (
+          name: _: config.environment.etc."systemd/resolve/static.d/${name}.rr".source
+        ) cfg.rr;
         stopIfChanged = false;
       };
 
@@ -218,7 +232,13 @@ in
         nameValuePair "systemd/dns-delegate.d/${name}.dns-delegate" {
           text = settingsToSections (transformSettings value);
         }
-      ) cfg.dnsDelegates;
+      ) cfg.dnsDelegates
+      // mapAttrs' (
+        name: value:
+        nameValuePair "systemd/resolve/static.d/${name}.rr" {
+          source = rrFormat.generate "${name}.rr" value;
+        }
+      ) cfg.rr;
 
       # If networkmanager is enabled, ask it to interface with resolved.
       networking.networkmanager.dns = "systemd-resolved";
diff --git a/nixos/tests/systemd-resolved.nix b/nixos/tests/systemd-resolved.nix
index a4d2e2512eb8..930c50172c1e 100644
--- a/nixos/tests/systemd-resolved.nix
+++ b/nixos/tests/systemd-resolved.nix
@@ -70,7 +70,7 @@
     };
 
   nodes.client =
-    { nodes, ... }:
+    { nodes, config, ... }:
     let
       serverAddress = (lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address;
       delegateAddress =
@@ -92,6 +92,22 @@
           Domains = [ "delegated.example.org" ];
         };
       };
+      services.resolved.rr.example-net = [
+        {
+          key = {
+            name = "static.example.net";
+            type = 1;
+          };
+          address = (lib.head config.networking.interfaces.eth1.ipv4.addresses).address;
+        }
+        {
+          key = {
+            name = "static.example.net";
+            type = 28;
+          };
+          address = (lib.head config.networking.interfaces.eth1.ipv6.addresses).address;
+        }
+      ];
       networking.useNetworkd = true;
       networking.useDHCP = false;
       systemd.network.networks."40-eth0".enable = false;
@@ -113,6 +129,8 @@
         (lib.head nodes.delegate_server.networking.interfaces.eth1.ipv4.addresses).address;
       delegateAddress6 =
         (lib.head nodes.delegate_server.networking.interfaces.eth1.ipv6.addresses).address;
+      staticAddress4 = (lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address;
+      staticAddress6 = (lib.head nodes.client.networking.interfaces.eth1.ipv6.addresses).address;
     in
     #python
     ''
@@ -139,5 +157,8 @@
 
       with subtest("dns-delegate resolves delegated subdomain"):
           test_resolve("test.delegated.example.org", ["${delegateAddress4}", "${delegateAddress6}"])
+
+      with subtest("static record resolves"):
+          test_resolve("static.example.net", ["${staticAddress4}", "${staticAddress6}"])
     '';
 }
