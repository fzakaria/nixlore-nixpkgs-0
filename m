From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/xwayland-satellite: init
Date: Sat, 06 Sep 2025 20:25:52 +0000
Message-ID: <440765.patch.cd8207d62fc2@nixpkgs.nixlore.dev>
In-Reply-To: <440765@nixpkgs.nixlore.dev>
References: <440765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440765/commits/cd8207d62fc2593d561742ec09649d5493902286
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/xwayland-satellite.nix       | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/services/x11/xwayland-satellite.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e8cd0f7e7c94..d47ecebd1431 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1791,6 +1791,7 @@
   ./services/x11/xfs.nix
   ./services/x11/xscreensaver.nix
   ./services/x11/xserver.nix
+  ./services/x11/xwayland-satellite.nix
   ./system/activation/activatable-system.nix
   ./system/activation/activation-script.nix
   ./system/activation/bootspec.nix
diff --git a/nixos/modules/services/x11/xwayland-satellite.nix b/nixos/modules/services/x11/xwayland-satellite.nix
new file mode 100644
index 000000000000..5339bd5b91ad
--- /dev/null
+++ b/nixos/modules/services/x11/xwayland-satellite.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.services.xwayland-satellite;
+in
+{
+  options.services.xwayland-satellite = {
+    enable = lib.mkEnableOption "xwayland-satellite, rootless XWayland integration for any Wayland compositor";
+    package = lib.mkPackageOption pkgs "xwayland-satellite" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd = {
+      packages = [ cfg.package ];
+      user.services.xwayland-satellite.wantedBy = [ "graphical-session.target" ];
+    };
+  };
+
+  meta = {
+    inherit (pkgs.xwayland-satellite.meta) maintainers;
+  };
+}
