From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/iperf2: init
Date: Mon, 30 Nov 2026 04:52:25 +0000
Message-ID: <595380.patch.96b4cb0e0b11@nixpkgs.nixlore.dev>
In-Reply-To: <595380@nixpkgs.nixlore.dev>
References: <595380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595380/commits/96b4cb0e0b11e554637408f502c28efef6d0c202
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, Claude Fable 5.2)
Assisted-by: GLM 5.3 (review)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/iperf2.nix  | 192 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/iperf2.nix                        | 135 ++++++++++++
 pkgs/by-name/ip/iperf2/package.nix            |   2 +
 6 files changed, 333 insertions(+)
 create mode 100644 nixos/modules/services/networking/iperf2.nix
 create mode 100644 nixos/tests/iperf2.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..a4138c6897db 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [iperf2](https://sourceforge.net/projects/iperf2/), a network throughput and latency testing tool. Available as [services.iperf2](#opt-services.iperf2.enable).
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..e871e84d5b7a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1309,6 +1309,7 @@
   ./services/networking/inspircd.nix
   ./services/networking/iocaine.nix
   ./services/networking/iodine.nix
+  ./services/networking/iperf2.nix
   ./services/networking/iperf3.nix
   ./services/networking/ircd-hybrid/default.nix
   ./services/networking/iscsi/initiator.nix
diff --git a/nixos/modules/services/networking/iperf2.nix b/nixos/modules/services/networking/iperf2.nix
new file mode 100644
index 000000000000..5d05fa33225d
--- /dev/null
+++ b/nixos/modules/services/networking/iperf2.nix
@@ -0,0 +1,192 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.iperf2;
+  keyed = cfg.permitKeyFile != null;
+
+  args =
+    lib.cli.toCommandLineGNU { } {
+      server = true;
+      inherit (cfg) port bind;
+      ipv6_domain = cfg.ipv6;
+      enhanced = cfg.enhancedReports;
+      dual-transport = cfg.dualTransport;
+      # Otherwise the listener stops accepting after 20 seconds.
+      permit-key-timeout = if keyed then 0 else null;
+    }
+    ++ cfg.extraFlags;
+in
+{
+  options.services.iperf2 = {
+    enable = lib.mkEnableOption "iperf2 network throughput testing server";
+
+    package = lib.mkPackageOption pkgs "iperf2" {
+      extraDescription = ''
+        Use `pkgs.iperf2.override { enableProfessional = true; }` for
+        [](#opt-services.iperf2.permitKeyFile).
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5001;
+      description = ''
+        TCP port to listen on. A port below 1024 grants the service
+        `CAP_NET_BIND_SERVICE`.
+      '';
+    };
+
+    bind = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "192.0.2.1";
+      description = ''
+        Address to bind to, optionally as `address%interface`.
+      '';
+    };
+
+    ipv6 = lib.mkOption {
+      type = lib.types.bool;
+      # iperf2 exits if told to use IPv6 with an IPv4 bind address.
+      default = config.networking.enableIPv6 && (cfg.bind == null || lib.hasInfix ":" cfg.bind);
+      defaultText = lib.literalExpression ''
+        config.networking.enableIPv6
+        && (config.services.iperf2.bind == null || lib.hasInfix ":" config.services.iperf2.bind)
+      '';
+      description = ''
+        Listen on IPv6. This includes IPv4 unless
+        [](#opt-services.iperf2.bind) is set. Must be off to bind to an IPv4
+        address.
+      '';
+    };
+
+    enhancedReports = lib.mkEnableOption "enhanced reports, such as RTT, CWND and latency";
+
+    dualTransport = lib.mkEnableOption "" // {
+      description = ''
+        Whether to also listen on UDP, on [](#opt-services.iperf2.port) + 1.
+        With a professional-edition [](#opt-services.iperf2.package), this
+        listener serves only UDP L4S tests (`--udp-l4s`), not plain UDP.
+      '';
+    };
+
+    permitKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.externalPath;
+      default = null;
+      example = "/run/secrets/iperf2-permit-keys.env";
+      description = ''
+        Path to a file of permit keys that clients must present with
+        `--permit-key=<key>`. It uses `EnvironmentFile=` syntax; every line
+        whose name contains `PERMIT_KEY`, such as `PERMIT_KEY=hunter2`,
+        adds one valid key.
+
+        The file is passed in with systemd `LoadCredential=`, so it can be
+        readable by root only. Run `systemctl reload iperf2` after changing
+        it; running tests are not interrupted.
+
+        Needs a professional-edition [](#opt-services.iperf2.package).
+      '';
+    };
+
+    openFirewall = lib.mkEnableOption "opening the firewall for the TCP port, and the UDP port of [](#opt-services.iperf2.dualTransport)";
+
+    extraFlags = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--interval"
+        "10"
+      ];
+      description = "Extra flags to pass to {manpage}`iperf(1)`.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = keyed -> cfg.package.professional or false;
+        message = ''
+          services.iperf2.permitKeyFile needs the iperf2 professional edition. Set
+          services.iperf2.package = pkgs.iperf2.override { enableProfessional = true; };
+        '';
+      }
+      {
+        assertion = cfg.dualTransport -> cfg.port < 65535;
+        message = "services.iperf2.dualTransport also listens on port + 1, so port must be below 65535.";
+      }
+    ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+      allowedUDPPorts = lib.optional cfg.dualTransport (cfg.port + 1);
+    };
+
+    systemd.services.iperf2 = {
+      description = "iperf2 network throughput testing server";
+      documentation = [
+        "man:iperf(1)"
+        "https://iperf2.sourceforge.io/iperf-manpage.html"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        ExecStart =
+          utils.escapeSystemdExecArgs ([ (lib.getExe cfg.package) ] ++ args)
+          # %d is the credentials directory, so this part must stay unescaped.
+          + lib.optionalString keyed " --permit-key-file=%d/permit-keys";
+        # Reload re-reads the credential, then tells iperf2 to load the keys.
+        RefreshOnReload = "credentials";
+        ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
+        Type = "exec";
+        # An unattended responder should come back however it exited.
+        Restart = "always";
+        RestartSec = 5;
+        LoadCredential = lib.optional keyed "permit-keys:${cfg.permitKeyFile}";
+        # Every client connection holds a socket.
+        LimitNOFILE = 65536;
+
+        # No CPUQuota or MemoryMax: limits would skew the measurements.
+        # DynamicUser implies NoNewPrivileges, PrivateTmp, RestrictSUIDSGID
+        # and ProtectSystem=strict.
+        DynamicUser = true;
+        # Only needed to bind ports below 1024.
+        AmbientCapabilities = lib.optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = if cfg.port < 1024 then "CAP_NET_BIND_SERVICE" else "";
+        PrivateDevices = true;
+        ProtectHome = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          # Interface lookups, e.g. for `--bind address%interface`.
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ randomizedcoder ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..6f39efe1b4b0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -930,6 +930,7 @@ in
   iodine = runTest ./iodine.nix;
   iosched = runTest ./iosched.nix;
   ipa = runTest ./ipa.nix;
+  iperf2 = runTest ./iperf2.nix;
   ipv6 = runTest ./ipv6.nix;
   irqbalance = runTest ./irqbalance.nix;
   isolate = runTest ./isolate.nix;
diff --git a/nixos/tests/iperf2.nix b/nixos/tests/iperf2.nix
new file mode 100644
index 000000000000..33581009da51
--- /dev/null
+++ b/nixos/tests/iperf2.nix
@@ -0,0 +1,135 @@
+{ lib, ... }:
+{
+  name = "iperf2";
+  meta.maintainers = with lib.maintainers; [ randomizedcoder ];
+
+  nodes = {
+    server = {
+      services.iperf2 = {
+        enable = true;
+        dualTransport = true;
+        enhancedReports = true;
+        openFirewall = true;
+      };
+    };
+
+    lowport = {
+      services.iperf2 = {
+        enable = true;
+        port = 80;
+        openFirewall = true;
+      };
+    };
+
+    bound =
+      { config, ... }:
+      {
+        services.iperf2 = {
+          enable = true;
+          bind = config.networking.primaryIPAddress;
+          openFirewall = true;
+        };
+      };
+
+    keyed =
+      { pkgs, ... }:
+      {
+        services.iperf2 = {
+          enable = true;
+          package = pkgs.iperf2.override { enableProfessional = true; };
+          dualTransport = true;
+          permitKeyFile = "/etc/iperf2/permit-keys.env";
+          openFirewall = true;
+        };
+        # Root-only in /etc, so the DynamicUser can read it only through
+        # LoadCredential. The text is still in the Nix store, which is fine
+        # for a test; real keys belong in a secret manager.
+        environment.etc."iperf2/permit-keys.env" = {
+          mode = "0400";
+          text = ''
+            # comment lines are ignored
+            PERMIT_KEY=correct-horse
+            PERMIT_KEY_OLD=battery-staple
+          '';
+        };
+      };
+
+    client =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.iperf2 ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      iperf2Pro = lib.getExe nodes.keyed.services.iperf2.package;
+      serverIPv6 = nodes.server.networking.primaryIPv6Address;
+    in
+    ''
+      import re
+
+      start_all()
+
+      def udp_received(args, iperf2="iperf2"):
+          # Datagrams counted by the server, 0 if it sent no report.
+          out = client.succeed(f"{iperf2} -u -t 2 {args} 2>&1")
+          report = re.search(r"Server Report:.*?(\d+)/\s*(\d+) \(", out, re.S)
+          return int(report[2]) - int(report[1]) if report else 0
+
+      with subtest("TCP, UDP on the adjacent port, and IPv6"):
+          server.wait_for_unit("iperf2.service")
+          server.wait_for_open_port(5001)
+          client.wait_for_unit("multi-user.target")
+          # Match in Python, not with `| grep`, so a failing iperf2 fails the test.
+          assert "bits/sec" in client.succeed("iperf2 -c server -t 2")
+          assert udp_received("-c server -p 5002") > 10
+          assert "bits/sec" in client.succeed("iperf2 -c ${serverIPv6} -V -t 2")
+
+      with subtest("a port below 1024"):
+          lowport.wait_for_unit("iperf2.service")
+          lowport.wait_for_open_port(80)
+          assert "bits/sec" in client.succeed("iperf2 -c lowport -p 80 -t 2")
+
+      with subtest("binding to an IPv4 address"):
+          bound.wait_for_unit("iperf2.service")
+          bound.wait_for_open_port(5001, "${nodes.bound.networking.primaryIPAddress}")
+          assert "bits/sec" in client.succeed("iperf2 -c bound -t 2")
+
+      def accepted(args):
+          # A rejected client still exits 0; the server resets the connection
+          # and the client reports a failed write.
+          out = client.succeed(f"iperf2 -c keyed -t 1 {args} 2>&1")
+          return "bits/sec" in out and "failed" not in out
+
+      with subtest("permit keys are enforced"):
+          keyed.wait_for_unit("iperf2.service")
+          keyed.wait_for_open_port(5001)
+          assert not accepted("--permit-key=wrong")
+          assert not accepted("")
+          assert "permit key fail" in keyed.succeed("journalctl -u iperf2")
+          l4s = "-c keyed -p 5002 --udp-l4s"
+          assert udp_received(l4s, "${iperf2Pro}") == 0
+          assert udp_received(f"{l4s} --permit-key=wrong", "${iperf2Pro}") == 0
+          assert udp_received(f"{l4s} --permit-key=correct-horse", "${iperf2Pro}") > 10
+          # iperf2 stops listening when the key lifetime ends, 20 seconds by
+          # default. The module sets --permit-key-timeout=0, so the keys must
+          # still work after that.
+          started = int(keyed.succeed("systemctl show iperf2 -P ActiveEnterTimestampMonotonic"))
+          deadline = started // 1_000_000 + 20
+          keyed.wait_until_succeeds(f"read -r up _ < /proc/uptime && (( ''${{up%.*}} > {deadline} ))")
+          assert accepted("--permit-key=correct-horse")
+          assert accepted("--permit-key=battery-staple")
+
+      with subtest("keys rotate on reload"):
+          keyed.succeed(
+              "echo PERMIT_KEY=rotated > /etc/iperf2/permit-keys.env",
+              "systemctl reload iperf2",
+          )
+          # The very first client after the reload must see the new keys.
+          assert accepted("--permit-key=rotated")
+          assert not accepted("--permit-key=correct-horse")
+          assert "Loaded 1 permit key" in keyed.succeed("journalctl -u iperf2")
+    '';
+}
diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
index 365ba4fb2b34..b1b44e54b7ac 100644
--- a/pkgs/by-name/ip/iperf2/package.nix
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   versionCheckHook,
   pkgsCross,
+  nixosTests,
   # Professional edition: server-side --permit-key access control and UDP L4S.
   enableProfessional ? false,
 }:
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     professional = enableProfessional;
     tests = {
       cross-aarch64 = pkgsCross.aarch64-multiplatform.iperf2;
+      nixos = nixosTests.iperf2;
     };
   };
 
