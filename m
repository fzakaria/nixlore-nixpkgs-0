From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/programs/idescriptor: init
Date: Mon, 26 Jan 2026 12:20:14 +0000
Message-ID: <483975.patch.c7931ddf3255@nixpkgs.nixlore.dev>
In-Reply-To: <483975@nixpkgs.nixlore.dev>
References: <483975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483975/commits/c7931ddf3255b914d31024921447eb6f1cbe495a
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/idescriptor.nix | 38 ++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/programs/idescriptor.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1dcb5cf8694a..a6913729e510 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -237,6 +237,7 @@
   ./programs/htop.nix
   ./programs/i3lock.nix
   ./programs/iay.nix
+  ./programs/idescriptor.nix
   ./programs/iftop.nix
   ./programs/iio-hyprland.nix
   ./programs/immersed.nix
diff --git a/nixos/modules/programs/idescriptor.nix b/nixos/modules/programs/idescriptor.nix
new file mode 100644
index 000000000000..3f28ae6534f2
--- /dev/null
+++ b/nixos/modules/programs/idescriptor.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.programs.idescriptor;
+in
+{
+  options.programs.idescriptor = {
+    enable = lib.mkEnableOption "iDescriptor, a cross-platform iDevice management tool";
+
+    package = lib.mkPackageOption pkgs "idescriptor" { };
+
+    users = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      description = "Users to be added to the idevice group.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services = {
+      udev.packages = [ cfg.package ];
+
+      usbmuxd.enable = true;
+    };
+
+    users.groups.idevice = {
+      members = cfg.users;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ amadejkastelic ];
+}
