From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hydrascale: init
Date: Sat, 03 Oct 2026 08:30:40 +0000
Message-ID: <569707.patch.7c77ee0f4586@nixpkgs.nixlore.dev>
In-Reply-To: <569707@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707/commits/7c77ee0f45869823008f183ffe0cbe4474d4cab1
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/hydrascale.nix        | 120 +++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/hydrascale.nix                    | 127 ++++++++++++++++++
 5 files changed, 251 insertions(+)
 create mode 100644 nixos/modules/services/networking/hydrascale.nix
 create mode 100644 nixos/tests/hydrascale.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 409080f97fa0..a0fc2a84bb2d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -119,6 +119,8 @@
 
 - [OnlyOffice](https://www.onlyoffice.com), a free and open-source office suite. Available as [programs.onlyoffice](#opt-programs.onlyoffice.enable).
 
+- [Hydrascale](https://github.com/Crank-Git/Hydrascale), a daemon that runs several Tailscale tailnets on one host, each in its own network namespace. Available as [services.hydrascale](#opt-services.hydrascale.enable).
+
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59ac903bd1d2..1acd7eafada4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1291,6 +1291,7 @@
   ./services/networking/hostapd.nix
   ./services/networking/htpdate.nix
   ./services/networking/https-dns-proxy.nix
+  ./services/networking/hydrascale.nix
   ./services/networking/hylafax/default.nix
   ./services/networking/hyphanet.nix
   ./services/networking/i2p.nix
diff --git a/nixos/modules/services/networking/hydrascale.nix b/nixos/modules/services/networking/hydrascale.nix
new file mode 100644
index 000000000000..64a6a815b121
--- /dev/null
+++ b/nixos/modules/services/networking/hydrascale.nix
@@ -0,0 +1,120 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.hydrascale;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  meta.maintainers = with lib.maintainers; [ sophronesis ];
+
+  options.services.hydrascale = {
+    enable = lib.mkEnableOption "Hydrascale, a daemon that runs several Tailscale tailnets on one host";
+
+    package = lib.mkPackageOption pkgs "hydrascale" { };
+
+    tailscalePackage = lib.mkOption {
+      type = lib.types.package;
+      default = config.services.tailscale.package;
+      defaultText = lib.literalExpression "config.services.tailscale.package";
+      description = ''
+        The Tailscale package whose `tailscaled` and `tailscale` binaries
+        Hydrascale starts inside each network namespace.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options.version = lib.mkOption {
+          type = lib.types.int;
+          default = 2;
+          description = "Schema version of the configuration file.";
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          tailnets = [
+            { id = "work"; }
+            {
+              id = "homelab";
+              control_url = "https://headscale.example.com";
+              host_access = true;
+            }
+          ];
+          access = {
+            mode = "enforce";
+            rules = [
+              { from = "work"; to = "internet"; }
+              { from = "homelab"; to = "internet"; }
+              { from = "host"; to = "homelab"; }
+            ];
+          };
+        }
+      '';
+      description = ''
+        Contents of {file}`/etc/hydrascale/config.yaml`. See the
+        [configuration reference](https://github.com/Crank-Git/Hydrascale#configuration-reference)
+        for the available keys.
+
+        The file is installed as a regular, writable file rather than a
+        store symlink, because Hydrascale rewrites it (the web console edits
+        local rules, and a file without an `access` key is migrated in place).
+        Every activation resets it to the value of this option.
+
+        Do not put credentials here. Auth keys and API credentials belong in
+        the root-only file named by `secrets_file`
+        (default {file}`/etc/hydrascale/secrets.yaml`).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # the default path, so the CLI (`hydrascale status`, `hydrascale tailscale <id> -- ...`)
+    # finds the same file as the daemon
+    environment.etc."hydrascale/config.yaml" = {
+      source = settingsFormat.generate "hydrascale.yaml" cfg.settings;
+      mode = "0644";
+    };
+
+    # namespace traffic is forwarded and masqueraded through the host
+    boot.kernel.sysctl."net.ipv4.ip_forward" = lib.mkDefault 1;
+
+    # host side of the per-tailnet veth pairs (vh<hash>)
+    networking.networkmanager.unmanaged = lib.mkIf config.networking.networkmanager.enable [
+      "interface-name:vh*"
+    ];
+
+    systemd.services.hydrascale = {
+      description = "Hydrascale multi-tailnet manager";
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      reloadTriggers = [ config.environment.etc."hydrascale/config.yaml".source ];
+      path = [
+        cfg.tailscalePackage
+        config.systemd.package
+        pkgs.iproute2
+        pkgs.iptables
+        pkgs.procps
+      ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} serve --config /etc/hydrascale/config.yaml";
+        ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        StateDirectory = "hydrascale";
+        WorkingDirectory = "/var/lib/hydrascale";
+        # No sandboxing: the daemon creates network namespaces, mounts an
+        # overlay over /etc for each namespaced tailscaled, and writes host
+        # routes, iptables rules and resolved/hosts entries.
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 37b49ba22820..314e77d2b905 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -880,6 +880,7 @@ in
   hound = runTest ./hound.nix;
   hub = runTest ./git/hub.nix;
   hydra = runTest ./hydra;
+  hydrascale = runTest ./hydrascale.nix;
   hyphanet = runTest ./hyphanet.nix;
   i18n = runTest ./i18n.nix;
   i2pd = runTest ./i2pd.nix;
diff --git a/nixos/tests/hydrascale.nix b/nixos/tests/hydrascale.nix
new file mode 100644
index 000000000000..cae4c48535b2
--- /dev/null
+++ b/nixos/tests/hydrascale.nix
@@ -0,0 +1,127 @@
+{ pkgs, lib, ... }:
+let
+  tls-cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
+    openssl req \
+      -x509 -newkey rsa:4096 -sha256 -days 365 \
+      -nodes -out cert.pem -keyout key.pem \
+      -subj '/CN=headscale' -addext "subjectAltName=DNS:headscale"
+
+    mkdir -p $out
+    cp key.pem cert.pem $out
+  '';
+  headscalePort = 8080;
+  stunPort = 3478;
+in
+{
+  name = "hydrascale";
+  meta.maintainers = with lib.maintainers; [ sophronesis ];
+
+  nodes = {
+    headscale = {
+      services = {
+        headscale = {
+          enable = true;
+          port = headscalePort;
+          settings = {
+            server_url = "https://headscale";
+            derp = {
+              server = {
+                enabled = true;
+                region_id = 999;
+                stun_listen_addr = "0.0.0.0:${toString stunPort}";
+              };
+              urls = [ ];
+            };
+            dns = {
+              base_domain = "tailnet";
+              override_local_dns = false;
+            };
+          };
+        };
+        nginx = {
+          enable = true;
+          virtualHosts.headscale = {
+            addSSL = true;
+            sslCertificate = "${tls-cert}/cert.pem";
+            sslCertificateKey = "${tls-cert}/key.pem";
+            locations."/" = {
+              proxyPass = "http://127.0.0.1:${toString headscalePort}";
+              proxyWebsockets = true;
+            };
+          };
+        };
+      };
+      networking.firewall = {
+        allowedTCPPorts = [
+          80
+          443
+        ];
+        allowedUDPPorts = [ stunPort ];
+      };
+      environment.systemPackages = [ pkgs.headscale ];
+    };
+
+    # a plain tailscale node on the headscale tailnet
+    peer = {
+      services.tailscale.enable = true;
+      security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
+    };
+
+    # joins the same tailnet from inside a hydrascale network namespace
+    machine = {
+      security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
+      services.hydrascale = {
+        enable = true;
+        settings = {
+          tailnets = [
+            {
+              id = "hs";
+              control_url = "https://headscale";
+              host_access = true;
+            }
+          ];
+          access = {
+            # the "internet" target excludes RFC 1918 ranges, so enforce mode
+            # would block the namespace from the headscale node on the test LAN
+            mode = "observe";
+            rules = [
+              {
+                from = "hs";
+                to = "internet";
+              }
+              {
+                from = "host";
+                to = "hs";
+              }
+            ];
+          };
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    headscale.wait_for_unit("headscale")
+    headscale.wait_for_open_port(443)
+
+    headscale.succeed("headscale users create test")
+    authkey = headscale.succeed("headscale preauthkeys -u 1 create --reusable").strip()
+
+    peer.wait_for_unit("tailscaled")
+    peer.execute(f"tailscale up --login-server 'https://headscale' --auth-key {authkey}")
+
+    machine.wait_for_unit("hydrascale")
+    machine.wait_until_succeeds("ip netns list | grep -q ns-hs")
+    machine.wait_until_succeeds("${lib.getExe pkgs.curl} -fsS http://127.0.0.1:9443/ >/dev/null")
+    machine.wait_until_succeeds(
+      f"hydrascale tailscale hs -- up --login-server 'https://headscale' --auth-key {authkey}"
+    )
+    machine.wait_until_succeeds("hydrascale tailscale hs -- ip -4")
+
+    # host access: the host reaches the peer over the namespaced tailscaled
+    peer_ip = peer.wait_until_succeeds("tailscale ip -4").strip()
+    machine.wait_until_succeeds(f"ping -c1 -W2 {peer_ip}")
+    peer.wait_until_succeeds("tailscale ping machine")
+  '';
+}
