From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vxwm: init module
Date: Tue, 25 Aug 2026 22:42:28 +0000
Message-ID: <556558.patch.3c7c2cfd4a1f@nixpkgs.nixlore.dev>
In-Reply-To: <556558@nixpkgs.nixlore.dev>
References: <556558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556558/commits/3c7c2cfd4a1ffb2f20e6662e00580c81d93ea9f2
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/window-managers/vxwm.nix     | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/vxwm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c77c2014238..6891cd2980ca 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1939,6 +1939,7 @@
   ./services/x11/window-managers/none.nix
   ./services/x11/window-managers/oxwm.nix
   ./services/x11/window-managers/twm.nix
+  ./services/x11/window-managers/vxwm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
   ./services/x11/window-managers/xmonad.nix
diff --git a/nixos/modules/services/x11/window-managers/vxwm.nix b/nixos/modules/services/x11/window-managers/vxwm.nix
new file mode 100644
index 000000000000..e2c55fda81f7
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/vxwm.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.vxwm;
+in
+{
+  options = {
+    services.xserver.windowManager.vxwm.enable = mkEnableOption "vxwm";
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "vxwm";
+      start = ''
+        ${pkgs.vxwm}/bin/vxwm &
+        waitPID=$!
+      '';
+    };
+    environment.systemPackages = [ pkgs.vxwm ];
+  };
+}
