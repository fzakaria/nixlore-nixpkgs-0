From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dhcpcd: add readGroup option
Date: Sat, 21 Nov 2026 13:46:42 +0000
Message-ID: <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
In-Reply-To: <591315@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315/commits/ad2d527dd58fafb00b169fd41e711611cae8ad5c
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 nixos/modules/programs/captive-browser.nix    | 39 ++++++++++------
 nixos/modules/services/networking/dhcpcd.nix  | 27 ++++++++++-
 .../networking/networkd-and-scripted.nix      | 46 ++++++++++++++++++-
 pkgs/by-name/dh/dhcpcd/package.nix            |  1 +
 5 files changed, 96 insertions(+), 19 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2a9b567c0f37..1b3f19bf5178 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -556,7 +556,7 @@
 
 - The `image/repart.nix` module now requires users to explicitly enable its use via `image.repart.enable`.
 
-- `dhcpcd` has been updated to 10.5, which hardens its control socket ([CVE-2026-56117](https://nvd.nist.gov/vuln/detail/CVE-2026-56117)). The world-accessible `/run/dhcpcd/unpriv.sock` is gone and `/run/dhcpcd/sock` is only accessible to the `dhcpcd` user, so unprivileged users can no longer query dhcpcd (e.g. `dhcpcd -U`, `dhcpcd --dumplease`). To grant a group access, set `readgroup <group>` (read-only) or `controlgroup <group>` in [](#opt-networking.dhcpcd.extraConfig) **and** add the group to `systemd.services.dhcpcd.serviceConfig.SupplementaryGroups`. Without the latter dhcpcd fails to start.
+- `dhcpcd` has been updated to 10.5, which hardens its control socket ([CVE-2026-56117](https://nvd.nist.gov/vuln/detail/CVE-2026-56117)). The world-accessible `/run/dhcpcd/unpriv.sock` is gone and `/run/dhcpcd/sock` is only accessible to the `dhcpcd` user, so unprivileged users can no longer query dhcpcd (e.g. `dhcpcd -U`, `dhcpcd --dumplease`). To grant a group read access, set [](#opt-networking.dhcpcd.readGroup). [](#opt-programs.captive-browser.enable) sets it to `dhcpcd-read` when [](#opt-programs.captive-browser.dhcp-dns) is the default dhcpcd command, so add the users who run `captive-browser` to that group. `readGroup` only grants read access. Control commands, such as renewing or releasing a lease, still need root or a `controlgroup` (see `dhcpcd.conf(5)`).
 
 - `services.selfoss.extraConfig` and `services.selfoss.database` have been removed in favor of the structured [](#opt-services.selfoss.settings) option. When moving the `database` options to `settings`, you should also switch to the upstream naming:
 
diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 95c5c37e92be..71f97d752778 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -15,6 +15,7 @@ let
     literalExpression
     mkEnableOption
     mkPackageOption
+    mkDefault
     mkIf
     mkOption
     mkOptionDefault
@@ -65,6 +66,13 @@ let
     ''}
     exec ${cfg.package}/bin/captive-browser
   '';
+
+  iface =
+    prefixes: optionalString cfg.bindInterface (escapeShellArgs (prefixes ++ [ cfg.interface ]));
+
+  useDhcpcd = !config.networking.networkmanager.enable && config.networking.dhcpcd.enable;
+
+  dhcpcdDnsCommand = "${pkgs.dhcpcd}/bin/dhcpcd ${iface [ "-U" ]} | ${pkgs.gnugrep}/bin/fgrep domain_name_servers";
 in
 {
   ###### interface
@@ -136,20 +144,21 @@ in
       captive-browser-configured
     ];
 
-    programs.captive-browser.dhcp-dns =
-      let
-        iface =
-          prefixes: optionalString cfg.bindInterface (escapeShellArgs (prefixes ++ [ cfg.interface ]));
-      in
-      mkOptionDefault (
-        if config.networking.networkmanager.enable then
-          "${pkgs.networkmanager}/bin/nmcli dev show ${iface [ ]} | ${pkgs.gnugrep}/bin/fgrep IP4.DNS"
-        else if config.networking.dhcpcd.enable then
-          "${pkgs.dhcpcd}/bin/dhcpcd ${iface [ "-U" ]} | ${pkgs.gnugrep}/bin/fgrep domain_name_servers"
-        else if config.networking.useNetworkd then
-          "${cfg.package}/bin/systemd-networkd-dns ${iface [ ]}"
-        else
-          throw "programs.captive-browser.dhcp-dns must be set"
-      );
+    programs.captive-browser.dhcp-dns = mkOptionDefault (
+      if config.networking.networkmanager.enable then
+        "${pkgs.networkmanager}/bin/nmcli dev show ${iface [ ]} | ${pkgs.gnugrep}/bin/fgrep IP4.DNS"
+      else if config.networking.dhcpcd.enable then
+        dhcpcdDnsCommand
+      else if config.networking.useNetworkd then
+        "${cfg.package}/bin/systemd-networkd-dns ${iface [ ]}"
+      else
+        throw "programs.captive-browser.dhcp-dns must be set"
+    );
+
+    # The default dhcpcd command runs `dhcpcd -U`, which needs read access to
+    # the dhcpcd control socket.
+    networking.dhcpcd.readGroup = mkIf (useDhcpcd && cfg.dhcp-dns == dhcpcdDnsCommand) (
+      mkDefault "dhcpcd-read"
+    );
   };
 }
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 734b5ae9e491..aa3e5e41bff8 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -72,6 +72,10 @@ let
 
   # Config file adapted from the one that ships with dhcpcd.
   dhcpcdConf = pkgs.writeText "dhcpcd.conf" ''
+    ${lib.optionalString (cfg.readGroup != null) ''
+      # A global option, so it has to come before any interface block.
+      readgroup ${cfg.readGroup}
+    ''}
     # Inform the DHCP server of our hostname for DDNS.
     hostname
 
@@ -201,6 +205,21 @@ in
       '';
     };
 
+    networking.dhcpcd.readGroup = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "dhcpcd-read";
+      description = ''
+        Group whose members can read interface and lease data from the dhcpcd
+        control socket, for example with `dhcpcd -U <interface>` or
+        `dhcpcd --dumplease`. By default only root can.
+
+        The group is created if it does not exist and added to the
+        supplementary groups of the dhcpcd service. Users need to log in again
+        after being added to it.
+      '';
+    };
+
     networking.dhcpcd.IPv6rs = lib.mkOption {
       type = lib.types.nullOr lib.types.bool;
       default = null;
@@ -313,7 +332,8 @@ in
         serviceConfig = {
           Type = "forking";
           PIDFile = "/run/dhcpcd/pid";
-          SupplementaryGroups = lib.optional useResolvConf "resolvconf";
+          SupplementaryGroups =
+            lib.optional useResolvConf "resolvconf" ++ lib.optional (cfg.readGroup != null) cfg.readGroup;
           User = "dhcpcd";
           Group = "dhcpcd";
           StateDirectory = "dhcpcd";
@@ -403,7 +423,10 @@ in
       isSystemUser = true;
       group = "dhcpcd";
     };
-    users.groups.dhcpcd = { };
+    users.groups = {
+      dhcpcd = { };
+    }
+    // lib.optionalAttrs (cfg.readGroup != null) { ${cfg.readGroup} = { }; };
 
     environment.systemPackages = [ dhcpcd ];
 
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index b76faa0ba248..ac0970728701 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1555,6 +1555,50 @@ let
     };
   };
 
+  # dhcpcd is only used by the scripted backend.
+  scriptedTestCases = {
+    dhcpReadGroup = {
+      name = "ReadGroupDHCP";
+      nodes.router = router;
+      nodes.client = clientConfig {
+        virtualisation.interfaces.enp1s0.vlan = 1;
+        virtualisation.interfaces.enp2s0.vlan = 2;
+        networking = {
+          interfaces.enp1s0.useDHCP = true;
+          # A static IPv6 address puts an `interface enp2s0` block in
+          # dhcpcd.conf, which must not swallow the global readgroup.
+          interfaces.enp2s0.ipv6.addresses = [
+            {
+              address = "fd00:1234:5678:2::42";
+              prefixLength = 64;
+            }
+          ];
+          dhcpcd.readGroup = "dhcpcd-read";
+        };
+        # Merges with the group the dhcpcd module creates.
+        users.groups.dhcpcd-read.members = [ "alice" ];
+        users.users.alice.isNormalUser = true;
+        users.users.bob.isNormalUser = true;
+      };
+      testScript = ''
+        start_all()
+        client.wait_for_unit("dhcpcd.service")
+        client.wait_until_succeeds("ip addr show dev enp1s0 | grep -q '192.168.1'")
+
+        with subtest("The control socket belongs to the read group"):
+            client.succeed("test \"$(stat -c '%a %G' /run/dhcpcd/sock)\" = '660 dhcpcd-read'")
+
+        with subtest("Root and members of the read group can read leases"):
+            client.succeed("dhcpcd -U enp1s0 | grep -q '^ip_address=192.168.1'")
+            client.succeed("runuser -u alice -- dhcpcd -U enp1s0 | grep -q '^ip_address=192.168.1'")
+            client.succeed("runuser -u alice -- dhcpcd --dumplease enp1s0 | grep -q '^ip_address=192.168.1'")
+
+        with subtest("Other users cannot"):
+            client.fail("runuser -u bob -- dhcpcd -U enp1s0")
+      '';
+    };
+  };
+
 in
 lib.mapAttrs (lib.const (
   attrs:
@@ -1565,4 +1609,4 @@ lib.mapAttrs (lib.const (
       meta.maintainers = with lib.maintainers; [ rnhmjoj ];
     }
   )
-)) testCases
+)) (testCases // lib.optionalAttrs (!networkd) scriptedTestCases)
diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index 1df1cadbdd1c..ea794291a901 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       dhcpSimple
       dhcpHostname
       dhcpOneIf
+      dhcpReadGroup
       ;
   };
 
