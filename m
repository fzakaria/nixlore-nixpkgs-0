From: "kashu-02" <64694079+kashu-02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/snmptrapd: init
Date: Fri, 24 Apr 2026 12:07:27 +0000
Message-ID: <513066.patch.1713d6eab722@nixpkgs.nixlore.dev>
In-Reply-To: <513066@nixpkgs.nixlore.dev>
References: <513066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513066/commits/1713d6eab722b5579eddaaeea5359323d29a88bb
X-GitHub-Login: kashu-02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/monitoring/snmptrapd.nix | 97 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/snmptrapd.nix                     | 25 +++++
 5 files changed, 126 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/snmptrapd.nix
 create mode 100644 nixos/tests/snmptrapd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 7166945d0b1e..8c5bf34df2d0 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -123,6 +123,8 @@
 
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
 
+- [snmptrapd](https://net-snmp.sourceforge.io/), a SNMP trap daemon for receiving and logging SNMP traps. Available as [services.snmptrapd](#opt-services.snmptrapd.enable).
+
 - [turborepo-remote-cache](https://ducktors.github.io/turborepo-remote-cache/), an open-source implementation of the [Turborepo custom remote cache server](https://turbo.build/repo/docs/core-concepts/remote-caching#self-hosting). Available as [services.turborepo-remote-cache](options.html#opt-services.turborepo-remote-cache).
 
 - [RSSHub](https://github.com/DIYgod/RSSHub), a service to convert many sources into rss. Available as `services.rsshub`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4a9d5b7695bb..23781cce6812 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1068,6 +1068,7 @@
   ./services/monitoring/scrutiny.nix
   ./services/monitoring/smartd.nix
   ./services/monitoring/snmpd.nix
+  ./services/monitoring/snmptrapd.nix
   ./services/monitoring/sysstat.nix
   ./services/monitoring/teamviewer.nix
   ./services/monitoring/telegraf.nix
diff --git a/nixos/modules/services/monitoring/snmptrapd.nix b/nixos/modules/services/monitoring/snmptrapd.nix
new file mode 100644
index 000000000000..9a04179d609e
--- /dev/null
+++ b/nixos/modules/services/monitoring/snmptrapd.nix
@@ -0,0 +1,97 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.snmptrapd;
+  configFile = pkgs.writeText "snmptrapd.conf" ''
+    ${cfg.configText}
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
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Open port in firewall for snmptrapd.
+      '';
+    };
+
+    configText = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        The contents of the snmptrapd.conf. If the {option}`configFile` option
+        is set, this value will be ignored.
+
+        Note that the contents of this option will be added to the Nix
+        store as world-readable plain text, {option}`configFile` can be used in
+        addition to a secret management tool to protect sensitive data, such as
+        SNMPv3 authentication and privacy credentials.
+      '';
+      example = ''
+        authCommunity log,execute,net public
+      '';
+    };
+
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      default = configFile;
+      defaultText = lib.literalMD "The value of {option}`configText`.";
+      description = ''
+        Path to the snmptrapd.conf file. By default, a config file is
+        automatically generated from {option}`configText`.
+
+        Use this option with a secret management tool for SNMPv3 configuration
+        containing credentials.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.snmptrapd = {
+      description = "Simple Network Management Protocol (SNMP) trap daemon.";
+      documentation = [
+        "man:snmptrapd(8)"
+        "man:snmptrapd.conf(5)"
+      ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe' cfg.package "snmptrapd"} -f -Lo -c ${cfg.configFile} ${cfg.listenAddress}:${toString cfg.port}";
+      };
+    };
+
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [
+      cfg.port
+    ];
+  };
+
+  meta.maintainers = [ lib.maintainers.kashu-02 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8a1173f52cd5..419a99b43dbe 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1494,6 +1494,7 @@ in
   snipe-it = runTest ./web-apps/snipe-it.nix;
   snips-sh = runTest ./snips-sh.nix;
   snmpd = runTest ./snmpd.nix;
+  snmptrapd = runTest ./snmptrapd.nix;
   soapui = runTest ./soapui.nix;
   soft-serve = runTest ./soft-serve.nix;
   sogo = runTest ./sogo.nix;
diff --git a/nixos/tests/snmptrapd.nix b/nixos/tests/snmptrapd.nix
new file mode 100644
index 000000000000..08307a7bd4c8
--- /dev/null
+++ b/nixos/tests/snmptrapd.nix
@@ -0,0 +1,25 @@
+{ pkgs, ... }:
+{
+  name = "snmptrapd";
+
+  nodes.snmptrapd = {
+    environment.systemPackages = with pkgs; [
+      net-snmp
+    ];
+
+    services.snmptrapd = {
+      enable = true;
+      configText = ''
+        authCommunity log,execute,net public
+      '';
+    };
+  };
+
+  testScript = ''
+    start_all();
+    machine.wait_for_unit("snmptrapd.service")
+
+    machine.succeed("snmptrap -v 2c -c public localhost \'\' 1.3.6.1.4.1.8072.2.3.0.1 1.3.6.1.2.1.1.6.0 s 'Just here'");
+    machine.wait_until_succeeds("journalctl -u snmptrapd -n 200 -o cat | grep -F 'Just here'");
+  '';
+}
