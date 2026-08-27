From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kea.services.{dns, dhcp}: init
Date: Thu, 27 Aug 2026 14:25:16 +0000
Message-ID: <557068.patch.e4ea630fe83b@nixpkgs.nixlore.dev>
In-Reply-To: <557068@nixpkgs.nixlore.dev>
References: <557068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557068/commits/e4ea630fe83bdf1d7f602bfb8167feb088623efc
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kea/package.nix      |  42 +++++++----
 pkgs/by-name/ke/kea/service-dhcp.nix | 103 +++++++++++++++++++++++++++
 pkgs/by-name/ke/kea/service-dns.nix  |  71 ++++++++++++++++++
 3 files changed, 203 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/ke/kea/service-dhcp.nix
 create mode 100644 pkgs/by-name/ke/kea/service-dns.nix

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 687faa31010b..6f6b896e11a1 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -106,20 +106,36 @@ stdenv.mkDerivation (finalAttrs: {
     ninja doc
   '';
 
-  passthru.tests = {
-    kea = nixosTests.kea;
-    prefix-delegation = nixosTests.systemd-networkd-ipv6-prefix-delegation;
-    networking-scripted = lib.recurseIntoAttrs {
-      inherit (nixosTests.networking.scripted) dhcpDefault dhcpSimple dhcpOneIf;
+  passthru = {
+    services = {
+      dhcp = {
+        imports = [
+          (lib.modules.importApply ./service-dhcp4.nix { })
+        ];
+        kea-dhcp.package = finalAttrs.finalPackage;
+      };
+      dns = {
+        kea-dhcp-dns.package = finalAttrs.finalPackage;
+        imports = [
+          (lib.modules.importApply ./service-dns.nix { })
+        ];
+      };
     };
-    networking-networkd = lib.recurseIntoAttrs {
-      inherit (nixosTests.networking.networkd) dhcpDefault dhcpSimple dhcpOneIf;
-    };
-
-    version = testers.testVersion {
-      package = kea;
-      command = "kea-shell -v";
-      version = finalAttrs.version;
+    tests = {
+      kea = nixosTests.kea;
+      prefix-delegation = nixosTests.systemd-networkd-ipv6-prefix-delegation;
+      networking-scripted = lib.recurseIntoAttrs {
+        inherit (nixosTests.networking.scripted) dhcpDefault dhcpSimple dhcpOneIf;
+      };
+      networking-networkd = lib.recurseIntoAttrs {
+        inherit (nixosTests.networking.networkd) dhcpDefault dhcpSimple dhcpOneIf;
+      };
+
+      version = testers.testVersion {
+        package = kea;
+        command = "kea-shell -v";
+        version = finalAttrs.version;
+      };
     };
   };
 
diff --git a/pkgs/by-name/ke/kea/service-dhcp.nix b/pkgs/by-name/ke/kea/service-dhcp.nix
new file mode 100644
index 000000000000..8fcb3b5168e4
--- /dev/null
+++ b/pkgs/by-name/ke/kea/service-dhcp.nix
@@ -0,0 +1,103 @@
+{ formats }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+let
+  cfg = config.services.kea-dhcp;
+  format = formats.json { };
+in
+{
+  options.kea-dhcp = {
+    package = lib.mkOption {
+      type = lib.types.package;
+      description = "The package you want to use.";
+    };
+
+    type = lib.mkOption {
+      type = lib.types.enum [
+        "dhcp4"
+        "dhcp6"
+      ];
+    };
+
+    settings = {
+      type = format.type;
+      default = null;
+      description = "Settings for KeaDHCP";
+      example = {
+        valid-lifetime = 4000;
+        renew-timer = 1000;
+        rebind-timer = 2000;
+        preferred-lifetime = 3000;
+        interfaces-config = {
+          interfaces = [
+            "eth0"
+          ];
+        };
+        lease-database = {
+          type = "memfile";
+          persist = true;
+          name = "/var/lib/kea/dhcp6.leases";
+        };
+        subnet6 = [
+          {
+            id = 1;
+            subnet = "2001:db8:1::/64";
+            pools = [
+              {
+                pool = "2001:db8:1::1-2001:db8:1::ffff";
+              }
+            ];
+          }
+        ];
+      };
+    };
+  };
+
+  config = {
+    configData."${cfg.type}-server.conf" = lib.generators.toINI { } cfg.settings;
+    process = {
+      argv =
+        lib.optional (cfg.type == "dhcp4") "kea-dhcp4" ++ lib.optional (cfg.type == "dhcp6") "kea-ghcp6";
+      flags = {
+        "c" = config.configData."${cfg.type}-server.conf".path;
+      };
+
+      flagFormat = name: {
+        option = "-${name}";
+      };
+    };
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description =
+        lib.optionalString (cfg.type == "dhcp4") "Kea DHCP4 Server"
+        ++ lib.optionalString (cfg.type == "dhcp6") "Kea DHCP6 Server";
+      documentation =
+        if (cfg.type == "dhcp4") then
+          [
+            "man:kea-dhcp4(8)"
+            "https://kea.readthedocs.io/en/kea-${cfg.package.version}/arm/dhcp4-srv.html"
+          ]
+        else if lib.optional (cfg.type == "dhcp6") then
+          [
+            "man:kea-dhcp6(8)"
+            "https://kea.readthedocs.io/en/kea-${cfg.package.version}/arm/dhcp6-srv.html"
+          ]
+        else
+          [ ];
+
+      serviceConfig = {
+        Restart = "on-failure";
+        DymanicUser = true;
+        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
+        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
+      };
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.eveeifyeve ];
+}
diff --git a/pkgs/by-name/ke/kea/service-dns.nix b/pkgs/by-name/ke/kea/service-dns.nix
new file mode 100644
index 000000000000..4e527d1ce250
--- /dev/null
+++ b/pkgs/by-name/ke/kea/service-dns.nix
@@ -0,0 +1,71 @@
+{ formats }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+let
+  cfg = config.kea-dhcp-dns;
+  format = formats.json { };
+in
+{
+  options.kea-dhcp-dns = {
+    package = lib.mkOption {
+      type = lib.types.package;
+      description = "The package you want to use.";
+    };
+
+    settings = {
+      type = format.type;
+      default = null;
+      description = "Settings for KeaDHCP DNS";
+      example = {
+        ip-address = "127.0.0.1";
+        port = 53001;
+        dns-server-timeout = 100;
+        ncr-protocol = "UDP";
+        ncr-format = "JSON";
+        tsig-keys = [ ];
+        forward-ddns = {
+          ddns-domains = [ ];
+        };
+        reverse-ddns = {
+          ddns-domains = [ ];
+        };
+      };
+    };
+  };
+
+  config = {
+    configData."dhcp-ddns.conf" = lib.generators.toINI { } cfg.settings;
+    process = {
+      argv = [ (lib.getExe' cfg.package "kea-dhcp-ddns") ];
+      flags = {
+        "c" = config.configData."dhcp-ddns.conf".path;
+      };
+
+      flagFormat = name: {
+        option = "-${name}";
+      };
+    };
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description = "Kea DHCP-DDNS Server";
+      documentation = [
+        "man:kea-dhcp-ddns(8)"
+        "https://kea.readthedocs.io/en/kea-${cfg.package.version}/arm/ddns.html"
+      ];
+
+      serviceConfig = {
+        Restart = "on-failure";
+        DymanicUser = true;
+        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
+        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
+      };
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.eveeifyeve ];
+}
