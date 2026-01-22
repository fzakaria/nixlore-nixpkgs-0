From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/proton-vpn-daemon: init module
Date: Thu, 22 Jan 2026 02:37:26 +0000
Message-ID: <482519.patch.0a50d204c897@nixpkgs.nixlore.dev>
In-Reply-To: <482519@nixpkgs.nixlore.dev>
References: <482519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482519/commits/0a50d204c89702e5c647fa08a19f70078f93cb44
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/proton-vpn-daemon.nix | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/services/networking/proton-vpn-daemon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1bf89a1c1f67..c74f339e40e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1332,6 +1332,7 @@
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
+  ./services/networking/proton-vpn-daemon.nix
   ./services/networking/pyload.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
diff --git a/nixos/modules/services/networking/proton-vpn-daemon.nix b/nixos/modules/services/networking/proton-vpn-daemon.nix
new file mode 100644
index 000000000000..f1e469aec931
--- /dev/null
+++ b/nixos/modules/services/networking/proton-vpn-daemon.nix
@@ -0,0 +1,23 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.proton-vpn-daemon;
+in
+{
+  meta.maintainers = [ lib.maintainers.HeitorAugustoLN ];
+
+  options.services.proton-vpn-daemon = {
+    enable = lib.mkEnableOption "Proton VPN Daemon";
+    package = lib.mkPackageOption pkgs [ "python3Packages" "proton-vpn-daemon" ] { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+  };
+}
