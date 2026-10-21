From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dux-files: add module
Date: Wed, 21 Oct 2026 07:32:16 +0000
Message-ID: <576721.patch.c78a5532d26f@nixpkgs.nixlore.dev>
In-Reply-To: <576721@nixpkgs.nixlore.dev>
References: <576721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576721/commits/c78a5532d26fc5fd1cef0b7f3c36be937e3bf522
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/dux-files.nix | 79 ++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 nixos/modules/programs/dux-files.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0f7c555e62b1..b1210c44ce34 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -211,6 +211,7 @@
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/dux-calendar.nix
+  ./programs/dux-files.nix
   ./programs/dux-search.nix
   ./programs/ente-auth.nix
   ./programs/environment.nix
diff --git a/nixos/modules/programs/dux-files.nix b/nixos/modules/programs/dux-files.nix
new file mode 100644
index 000000000000..db977f2efb98
--- /dev/null
+++ b/nixos/modules/programs/dux-files.nix
@@ -0,0 +1,79 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.dux-files;
+in
+{
+  options.programs.dux-files = {
+    enable = lib.mkEnableOption "Dux Files, a standalone file manager for Wayland";
+
+    package = lib.mkPackageOption pkgs "dux-files" { };
+
+    systemd = {
+      enable = lib.mkEnableOption "starting Dux Files with the graphical session";
+
+      target = lib.mkOption {
+        type = lib.types.str;
+        default = "graphical-session.target";
+        example = "wayland-session.target";
+        description = "The systemd user target that starts Dux Files.";
+      };
+
+      restartIfChanged = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to restart the Dux Files user service when its package or configuration changes.";
+      };
+    };
+
+    portal.enable = lib.mkEnableOption "the Dux Files file-chooser portal backend" // {
+      description = ''
+        Whether to enable XDG desktop portals and register the Dux Files
+        file-chooser backend.
+
+        Select Dux Files for open and save dialogs with:
+
+        ```nix
+        xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [ "dfiles" ];
+        ```
+
+        Use the configuration for your desktop instead of `common` if your
+        desktop provides its own portal configuration.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+    security.polkit.enable = lib.mkDefault true;
+
+    systemd.user.services.dfiles = lib.mkIf cfg.systemd.enable {
+      description = "Dux Files";
+      documentation = [ "https://github.com/duxlabs-dev/dux-files" ];
+      after = [ cfg.systemd.target ];
+      partOf = [ cfg.systemd.target ];
+      wantedBy = [ cfg.systemd.target ];
+      restartIfChanged = cfg.systemd.restartIfChanged;
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} run --session --hidden --keep-running";
+        Restart = "on-failure";
+        RestartSec = 2;
+        Slice = "app.slice";
+      };
+    };
+
+    xdg.portal = lib.mkIf cfg.portal.enable {
+      enable = true;
+      extraPortals = [ cfg.package ];
+    };
+  };
+
+  meta.teams = [ lib.teams.duxlabs ];
+}
