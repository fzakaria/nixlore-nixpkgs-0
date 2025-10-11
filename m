From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tenstorrent: init
Date: Sat, 11 Oct 2025 02:24:32 +0000
Message-ID: <450873.patch.47348f554eb7@nixpkgs.nixlore.dev>
In-Reply-To: <450873@nixpkgs.nixlore.dev>
References: <450873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450873/commits/47348f554eb71fa9b466cbc542c2981821d20664
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tenstorrent.nix | 29 ++++++++++++++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/hardware/tenstorrent.nix

diff --git a/nixos/modules/hardware/tenstorrent.nix b/nixos/modules/hardware/tenstorrent.nix
new file mode 100644
index 000000000000..7c3fa2b92cb0
--- /dev/null
+++ b/nixos/modules/hardware/tenstorrent.nix
@@ -0,0 +1,29 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkEnableOption mkIf;
+  inherit (config.boot.kernelPackages) tt-kmd;
+
+  cfg = config.hardware.tenstorrent;
+in
+{
+  options.hardware.tenstorrent.enable = mkEnableOption "Tenstorrent driver & utilities";
+
+  config = mkIf cfg.enable {
+    boot = {
+      extraModulePackages = [ tt-kmd ];
+      kernelModules = [ "tenstorrent" ];
+    };
+
+    services.udev.packages = [
+      tt-kmd
+    ];
+
+    # TODO: add tt-smi to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444714 is merged
+    # TODO: add tt-system-tools to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444748 is merged
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cda428430449..a8ebddbd019d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -109,6 +109,7 @@
   ./hardware/sheep-net.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
+  ./hardware/tenstorrent.nix
   ./hardware/tuxedo-drivers.nix
   ./hardware/ubertooth.nix
   ./hardware/uinput.nix
