From: "Elias Graf" <elias@elias-graf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/azure-vpn-client: init module
Date: Sun, 19 Apr 2026 18:56:45 +0000
Message-ID: <511518.patch.f7e8ded6c815@nixpkgs.nixlore.dev>
In-Reply-To: <511518@nixpkgs.nixlore.dev>
References: <511518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511518/commits/f7e8ded6c8151d21b7ad62a03906e57eb357df5e
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/azure-vpn-client.nix   | 79 +++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 nixos/modules/programs/azure-vpn-client.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 7166945d0b1e..41303ce73da1 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -121,6 +121,8 @@
 
 - [linux-enable-ir-emitter](https://github.com/EmixamPP/linux-enable-ir-emitter), a tool used to set up IR cameras, used with Howdy.
 
+- [Microsoft Azure VPN Client](https://learn.microsoft.com/en-us/azure/vpn-gateway/point-to-site-entra-vpn-client-linux), a Point-to-Site VPN client for Microsoft Azure. Available as [programs.azure-vpn-client](#opt-programs.azure-vpn-client.enable).
+
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
 
 - [turborepo-remote-cache](https://ducktors.github.io/turborepo-remote-cache/), an open-source implementation of the [Turborepo custom remote cache server](https://turbo.build/repo/docs/core-concepts/remote-caching#self-hosting). Available as [services.turborepo-remote-cache](options.html#opt-services.turborepo-remote-cache).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4a9d5b7695bb..49f671aba364 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -171,6 +171,7 @@
   ./programs/ausweisapp.nix
   ./programs/autoenv.nix
   ./programs/autojump.nix
+  ./programs/azure-vpn-client.nix
   ./programs/bandwhich.nix
   ./programs/bash-my-aws.nix
   ./programs/bash/bash-completion.nix
diff --git a/nixos/modules/programs/azure-vpn-client.nix b/nixos/modules/programs/azure-vpn-client.nix
new file mode 100644
index 000000000000..3844f898a722
--- /dev/null
+++ b/nixos/modules/programs/azure-vpn-client.nix
@@ -0,0 +1,79 @@
+{
+  # keep-sorted start
+  config,
+  lib,
+  pkgs,
+  # keep-sorted end
+  ...
+}:
+let
+  cfg = config.programs.azure-vpn-client;
+  desktopItem = pkgs.makeDesktopItem {
+    name = "Azure VPN Client";
+    desktopName = "Azure VPN Client";
+    comment = "Azure VPN client";
+    exec = "azure-vpn-client";
+    tryExec = "azure-vpn-client";
+    icon = "${cfg.package}/share/icons/microsoft-azurevpnclient.png";
+    terminal = false;
+    categories = [ "Utility" ];
+    startupWMClass = "AzureVpnClient";
+  };
+in
+{
+  options.programs.azure-vpn-client = {
+    enable = lib.mkEnableOption "Microsoft Azure VPN Client";
+
+    package = lib.mkPackageOption pkgs "azure-vpn-client-unwrapped" { };
+
+    certificates = lib.mkOption {
+      type = lib.types.attrsOf lib.types.path;
+      default = pkgs.azure-vpn-client-unwrapped.certificates;
+      defaultText = lib.literalExpression "pkgs.azure-vpn-client-unwrapped.certificates";
+      example = lib.literalExpression ''
+        {
+          "corp-root-ca.pem" = pkgs.azure-vpn-client-unwrapped.toPem ./certs/corp-root-ca.crt;
+          "DigiCert_Global_Root_CA.pem" =
+            pkgs.azure-vpn-client-unwrapped.toPem "''${cacert.unbundled}/etc/ssl/certs/DigiCert_Global_Root_CA:83be056904246b1a1756ac95991c74a.crt";
+        }
+      '';
+      description = ''
+        Certificates to install.
+
+        The certificates need to be processed with openssl x509 into the PEM
+        format. Otherwise they will be rejected by the VPN.
+
+        See the example for more information and a helper to convert them.
+      '';
+    };
+  };
+
+  config =
+    let
+      makeCertificatesDir =
+        attrs:
+        lib.mapAttrs' (name: source: lib.nameValuePair "ssl/certs/${name}" { inherit source; }) attrs;
+    in
+    lib.mkIf cfg.enable {
+      # The VPN is hardcoded to enumerate the `/etc/ssl/certs` directory and list
+      # every file as individual certificate.
+      environment.etc = makeCertificatesDir cfg.certificates;
+
+      environment.systemPackages = [ desktopItem ];
+
+      services.resolved.enable = lib.mkDefault true;
+
+      boot.kernelModules = lib.mkDefault [ "tun" ];
+
+      security.polkit.enable = lib.mkDefault true;
+
+      security.wrappers.azure-vpn-client = {
+        source = "${cfg.package}/bin/microsoft-azurevpnclient";
+        capabilities = "cap_net_admin+ep";
+        owner = "root";
+        group = "root";
+      };
+    };
+
+  meta.maintainers = with lib.maintainers; [ elias-graf ];
+}
