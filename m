From: "kashu-02" <64694079+kashu-02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/snmptrapd: init
Date: Fri, 19 Dec 2025 05:28:36 +0000
Message-ID: <472280.patch.2b2b83d8a405@nixpkgs.nixlore.dev>
In-Reply-To: <472280@nixpkgs.nixlore.dev>
References: <472280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472280/commits/2b2b83d8a405eefe3d26f109d5888c7739df9987
X-GitHub-Login: kashu-02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/monitoring/snmptrapd.nix | 144 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/snmptrapd.nix                     |  21 +++
 5 files changed, 169 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/snmptrapd.nix
 create mode 100644 nixos/tests/snmptrapd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index fc7801aa0c1c..16c95d886353 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -30,6 +30,8 @@
 
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
 
+- [snmptrapd](https://net-snmp.sourceforge.io/), a SNMP trap daemon for receiving and logging SNMP traps. Available as [services.snmptrapd](#opt-services.snmptrapd.enable).
+
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
 
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f0beafd77364..1cbee496e268 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1045,6 +1045,7 @@
   ./services/monitoring/scrutiny.nix
   ./services/monitoring/smartd.nix
   ./services/monitoring/snmpd.nix
+  ./services/monitoring/snmptrapd.nix
   ./services/monitoring/statsd.nix
   ./services/monitoring/sysstat.nix
   ./services/monitoring/teamviewer.nix
diff --git a/nixos/modules/services/monitoring/snmptrapd.nix b/nixos/modules/services/monitoring/snmptrapd.nix
new file mode 100644
index 000000000000..e04f9469daab
--- /dev/null
+++ b/nixos/modules/services/monitoring/snmptrapd.nix
@@ -0,0 +1,144 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.snmptrapd;
+
+  configFile = pkgs.writeText "snmptrapd.conf" ''
+    ${lib.optionalString (cfg.disableAuthorization) "disableAuthorization yes"}
+    ${lib.concatMapStringsSep "\n" (
+      community: "authCommunity log,execute,net ${community}"
+    ) cfg.authCommunity}
+    ${cfg.extraConfig}
+  '';
+in
+{
+  options.services.snmptrapd = {
+    enable = lib.mkEnableOption "snmptrapd";
+
+    package = lib.mkPackageOption pkgs "net-snmp" { };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = ''
+        The address to listen on for SNMP trap messages.
+      '';
+      example = "127.0.0.1";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 162;
+      description = ''
+        The port to listen on for SNMP trap messages.
+        The standard SNMP trap port is 162 (UDP).
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Open the configured port in the firewall for snmptrapd.
+      '';
+    };
+
+    disableAuthorization = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Disable access control checks. This is useful for testing or
+        in trusted environments, but is NOT recommended for production use.
+
+        Starting with Net-SNMP 5.3, access control is enforced by default.
+        Without proper configuration, traps will be dropped.
+      '';
+    };
+
+    authCommunity = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ "public" ];
+      description = ''
+        List of authorized SNMPv1/v2c community strings. This option is
+        ignored if {option}`disableAuthorization` is set to true.
+
+        By default, only traps with the 'public' community string are accepted.
+        Modify this list to include additional community strings as needed.
+
+        Note that using common community strings like 'public' may pose
+        security risks. Consider using more secure and unique community
+        strings in production environments.
+      '';
+      example = [
+        "public"
+        "private"
+        "mySecureCommunity"
+      ];
+    };
+
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        Additional configuration directives to include in the snmptrapd.conf
+        file. This allows for further customization of snmptrapd beyond the
+        options provided by this module.
+      '';
+      example = ''
+        # Log traps to a specific file
+        logFile /var/log/snmptrapd.log
+
+        # Enable SNMPv3 support
+        createUser myUser MD5 myPassword DES
+
+        # Set up SNMPv3 access control
+        authUser log,execute,net myUser
+      '';
+    };
+
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      default = configFile;
+      defaultText = lib.literalMD "generated from configuration options";
+      description = ''
+        Path to the snmptrapd.conf file. This takes precedence over
+        options like {option}`authCommunity` and {option}`extraConfig`.
+      '';
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.snmptrapd = {
+      description = "Simple Network Management Protocol (SNMP) trap daemon";
+      documentation = [
+        "man:snmptrapd(8)"
+        "man:snmptrapd.conf(5)"
+      ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe' cfg.package "snmptrapd"} -f -Lo -c ${cfg.configFile} ${cfg.listenAddress}:${toString cfg.port}";
+        Restart = "on-failure";
+
+        # Security hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ "/var/log" ];
+      };
+    };
+
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ kashu-02 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 77938ed1ac28..3d498485d422 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1403,6 +1403,7 @@ in
   snipe-it = runTest ./web-apps/snipe-it.nix;
   snips-sh = runTest ./snips-sh.nix;
   snmpd = runTest ./snmpd.nix;
+  snmptrapd = runTest ./snmptrapd.nix;
   soapui = runTest ./soapui.nix;
   soft-serve = runTest ./soft-serve.nix;
   sogo = runTest ./sogo.nix;
diff --git a/nixos/tests/snmptrapd.nix b/nixos/tests/snmptrapd.nix
new file mode 100644
index 000000000000..6a9ebfcf628d
--- /dev/null
+++ b/nixos/tests/snmptrapd.nix
@@ -0,0 +1,21 @@
+{ pkgs, lib, ... }:
+{
+  name = "snmptrapd";
+
+  nodes.snmptrapd = {
+    environment.systemPackages = with pkgs; [
+      net-snmp
+    ];
+
+    services.snmptrapd.enable = true;
+  };
+
+  testScript = ''
+    start_all();
+    machine.wait_for_unit("snmptrapd.service")
+
+    machine.succeed("snmptrap -v 2c -c public localhost \'\' 1.3.6.1.4.1.8072.2.3.0.1 1.3.6.1.2.1.1.6.0 s 'Just here'");
+    machine.wait_until_succeeds("journalctl -u snmptrapd -n 200 -o cat | grep -F 'Just here'");
+  '';
+
+}
