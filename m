From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x11/window-managers: add nixos dusk module
Date: Mon, 31 Aug 2026 00:54:11 +0000
Message-ID: <558209.patch.2fa12b64948f@nixpkgs.nixlore.dev>
In-Reply-To: <558209@nixpkgs.nixlore.dev>
References: <558209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558209/commits/2fa12b64948f685f9a47231da526a1aaa18284bf
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/default.nix  |  1 +
 .../services/x11/window-managers/dusk.nix     | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/dusk.nix

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index cdbafd49cca3..76898f53a6b4 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -13,6 +13,7 @@ in
     ./cwm.nix
     ./clfswm.nix
     ./dk.nix
+    ./dusk.nix
     ./dwm.nix
     ./e16.nix
     ./evilwm.nix
diff --git a/nixos/modules/services/x11/window-managers/dusk.nix b/nixos/modules/services/x11/window-managers/dusk.nix
new file mode 100644
index 000000000000..e5e3c2bfc5b9
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/dusk.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.dusk;
+in
+{
+  ###### interface
+  options = {
+    services.xserver.windowManager.dusk = {
+      enable = mkEnableOption "dusk";
+      extraSessionCommands = mkOption {
+        default = "";
+        type = types.lines;
+        description = ''
+          Shell commands executed just before dusk is started.
+        '';
+      };
+      package = mkPackageOption pkgs "dusk" { };
+    };
+  };
+
+  ###### implementation
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "dusk";
+      # The start attribute is from the x11/dwm module
+      start = ''
+        ${cfg.extraSessionCommands}
+
+        export _JAVA_AWT_WM_NONREPARENTING=1
+        ${cfg.package}/bin/dusk &
+        waitPID=$!
+      '';
+    };
+    environment.systemPackages = [ cfg.package ];
+  };
+}
