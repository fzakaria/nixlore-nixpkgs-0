From: "Christian Harke" <christian@harke.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/hid-fanatecff: init module
Date: Mon, 09 Feb 2026 01:28:55 +0000
Message-ID: <488542.patch.2afcce156940@nixpkgs.nixlore.dev>
In-Reply-To: <488542@nixpkgs.nixlore.dev>
References: <488542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488542/commits/2afcce156940bcffd0bef4cc546c77596a7584a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea3e190c7ef0ee0b79c41b68bb508198f7767e2e)
---
 nixos/modules/hardware/hid-fanatecff.nix | 19 +++++++++++++++++++
 nixos/modules/module-list.nix            |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/modules/hardware/hid-fanatecff.nix

diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
new file mode 100644
index 000000000000..b227eff5fb3c
--- /dev/null
+++ b/nixos/modules/hardware/hid-fanatecff.nix
@@ -0,0 +1,19 @@
+{ lib, config, ... }:
+
+let
+  cfg = config.hardware.hid-fanatecff;
+  inherit (config.boot.kernelPackages) hid-fanatecff;
+  inherit (lib) maintainers mkEnableOption mkIf;
+in
+{
+  options.hardware.hid-fanatecff = {
+    enable = mkEnableOption "hid-fanatecff, a Linux kernel driver that aims to add support for Fanatec devices";
+  };
+
+  config = mkIf cfg.enable {
+    boot.extraModulePackages = [ hid-fanatecff ];
+    services.udev.packages = [ hid-fanatecff ];
+  };
+
+  meta.maintainers = with maintainers; [ rake5k ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 06fa8e152794..ed2411195d27 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -74,6 +74,7 @@
   ./hardware/gpgsmartcards.nix
   ./hardware/graphics.nix
   ./hardware/hackrf.nix
+  ./hardware/hid-fanatecff.nix
   ./hardware/i2c.nix
   ./hardware/infiniband.nix
   ./hardware/inputmodule.nix
