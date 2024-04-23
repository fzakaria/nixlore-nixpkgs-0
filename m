From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/swhkd: init
Date: Tue, 23 Apr 2024 02:35:10 +0000
Message-ID: <306159.patch.91fe7d0b5f95@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159/commits/91fe7d0b5f95da04adc60e11b352b70385bf689a
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/swhkd.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 nixos/modules/services/wayland/swhkd.nix

diff --git a/nixos/modules/services/wayland/swhkd.nix b/nixos/modules/services/wayland/swhkd.nix
new file mode 100644
index 000000000000..87ed8f309426
--- /dev/null
+++ b/nixos/modules/services/wayland/swhkd.nix
@@ -0,0 +1,28 @@
+{ config, pkgs, lib, ... }:
+
+let
+  inherit (lib) mkIf mkOption mkEnableOption mkPackageOption optional;
+  cfg = config.services.swhkd;
+in {
+  options.services.swhkd = {
+    enable = mkEnableOption (lib.mdDoc "simple wayland hotkey daemon");
+    package = mkPackageOption pkgs "swhkd" {};
+    installManpages = mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "install swhkd manual pages";
+    };
+    swhkdrc = mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "contents of the system-wide swhkdrc file";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages =
+      [ cfg.package.bin cfg.package.out ] ++ optional cfg.installManpages cfg.package.man;
+    environment.etc."swhkd/swhkdrc".text = cfg.swhkdrc;
+    security.polkit.enable = true;
+  };
+}
