From: "tonybtw" <tonybtw@tonybtw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/oxwm: init module
Date: Wed, 03 Dec 2025 06:02:59 +0000
Message-ID: <467382.patch.50050d807c16@nixpkgs.nixlore.dev>
In-Reply-To: <467382@nixpkgs.nixlore.dev>
References: <467382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467382/commits/50050d807c1685a750e5c696d05bc8106d46327c
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/window-managers/oxwm.nix     | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/oxwm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50323f0dd888..87d92eaf6d01 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1810,6 +1810,7 @@
   ./services/x11/window-managers/metacity.nix
   ./services/x11/window-managers/nimdow.nix
   ./services/x11/window-managers/none.nix
+  ./services/x11/window-managers/oxwm.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/oxwm.nix b/nixos/modules/services/x11/window-managers/oxwm.nix
new file mode 100644
index 000000000000..88277f95233e
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/oxwm.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.xserver.windowManager.oxwm;
+in
+{
+  options.services.xserver.windowManager.oxwm = {
+    enable = lib.mkEnableOption "oxwm";
+    package = lib.mkPackageOption pkgs "oxwm" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.displayManager.sessionPackages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+    environment.pathsToLink = [
+      "/share/oxwm"
+      "/share/xsessions"
+    ];
+  };
+}
