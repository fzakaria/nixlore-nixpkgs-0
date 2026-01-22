From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/proton-vpn: init module
Date: Thu, 22 Jan 2026 02:37:27 +0000
Message-ID: <482519.patch.e14d41380008@nixpkgs.nixlore.dev>
In-Reply-To: <482519@nixpkgs.nixlore.dev>
References: <482519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482519/commits/e14d41380008cafbff5b0228a9dc4df3dfb0fca2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/proton-vpn.nix        | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/services/networking/proton-vpn.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c74f339e40e1..e6314df14e9a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1333,6 +1333,7 @@
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
   ./services/networking/proton-vpn-daemon.nix
+  ./services/networking/proton-vpn.nix
   ./services/networking/pyload.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
diff --git a/nixos/modules/services/networking/proton-vpn.nix b/nixos/modules/services/networking/proton-vpn.nix
new file mode 100644
index 000000000000..20f009287706
--- /dev/null
+++ b/nixos/modules/services/networking/proton-vpn.nix
@@ -0,0 +1,23 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.proton-vpn;
+in
+{
+  meta.maintainers = [ lib.maintainers.HeitorAugustoLN ];
+
+  options.services.proton-vpn = {
+    enable = lib.mkEnableOption "Proton VPN";
+    package = lib.mkPackageOption pkgs "protonvpn-gui" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    networking.firewall.checkReversePath = lib.mkDefault false;
+    services.proton-vpn-daemon.enable = lib.mkDefault true;
+  };
+}
