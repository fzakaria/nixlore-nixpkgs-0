From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/vellum: move options to services
Date: Sat, 22 Aug 2026 15:30:59 +0000
Message-ID: <555427.patch.d6f219b5b423@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/d6f219b5b4233a4c6345e0620678e9332f25293a
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/vellum.nix             | 81 -------------------
 nixos/modules/services/wayland/vellum.nix     | 76 +++++++++++++++++
 4 files changed, 78 insertions(+), 83 deletions(-)
 delete mode 100644 nixos/modules/programs/vellum.nix
 create mode 100644 nixos/modules/services/wayland/vellum.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01a6fca7eee8..a59a4f91fb23 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -110,7 +110,7 @@
 
 - [Krill](https://nlnetlabs.nl/projects/krill/about), RPKI CA and Publication Server written in Rust. Available as [services.krill](#opt-services.krill.enable).
 
-- [vellum](https://github.com/greyxp1/vellum) is a live screen annotation overlay for Wayland. Available as [programs.vellum](#opt-programs.vellum.enable).
+- [vellum](https://github.com/greyxp1/vellum) is a live screen annotation overlay for Wayland. Available as [services.vellum](#opt-services.vellum.enable).
 
 - [iocaine](https://git.madhouse-project.org/iocaine/iocaine) is a defense mechanism against unwanted scrapers. Available as [services.iocaine](#opt-services.iocaine.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fef459fe7e89..36e2cd97acb7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -355,7 +355,6 @@
   ./programs/udevil.nix
   ./programs/upki.nix
   ./programs/usbtop.nix
-  ./programs/vellum.nix
   ./programs/vim.nix
   ./programs/virt-manager.nix
   ./programs/vivid.nix
@@ -1665,6 +1664,7 @@
   ./services/video/wivrn.nix
   ./services/wayland/cage.nix
   ./services/wayland/hypridle.nix
+  ./services/wayland/vellum.nix
   ./services/web-apps/actual.nix
   ./services/web-apps/agorakit.nix
   ./services/web-apps/akkoma.nix
diff --git a/nixos/modules/programs/vellum.nix b/nixos/modules/programs/vellum.nix
deleted file mode 100644
index 810546e69301..000000000000
--- a/nixos/modules/programs/vellum.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.vellum;
-
-  inherit (lib)
-    getExe
-    literalExpression
-    mkEnableOption
-    mkIf
-    mkOption
-    mkPackageOption
-    ;
-  inherit (lib.types) separatedString;
-
-  toml = pkgs.formats.toml { };
-in
-{
-  options.programs.vellum = {
-    enable = mkEnableOption "vellum, a live screen annotation overlay for Wayland";
-
-    package = mkPackageOption pkgs "vellum" { };
-
-    settings = mkOption {
-      inherit (toml) type;
-      default = { };
-      description = ''
-        Configuration options for vellum.
-        See available options at <https://github.com/greyxp1/vellum/blob/master/docs/configuration.md>.
-      '';
-      example = literalExpression ''
-        {
-          default_tool = "arrow";
-          remember_last_tool = false;
-          feedback_duration_ms = 250;
-        }
-      '';
-    };
-
-    extraOptions = mkOption {
-      type = separatedString " ";
-      default = "";
-      description = ''
-        Extra command-line options to pass to
-        the {command}`vellum` daemon.
-      '';
-      example = "--force-backend vulkan";
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment = {
-      systemPackages = [ cfg.package ];
-
-      etc."xdg/vellum/config.toml" = mkIf (cfg.settings != { }) {
-        source = toml.generate "vellum-config.toml" cfg.settings;
-      };
-    };
-
-    systemd.user.services.vellum = {
-      description = "Vellum screen annotation overlay";
-      after = [ "graphical-session.target" ];
-      partOf = [ "graphical-session.target" ];
-      wantedBy = [ "graphical-session.target" ];
-      restartTriggers = [ "/etc/xdg/vellum/config.toml" ];
-      serviceConfig = {
-        ExecStart = "${getExe cfg.package} ${cfg.extraOptions}";
-        Restart = "on-failure";
-      };
-    };
-  };
-
-  meta = {
-    maintainers = with lib.maintainers; [ poz ];
-  };
-}
diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
new file mode 100644
index 000000000000..319318fb9e9f
--- /dev/null
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.vellum;
+
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+
+  toml = pkgs.formats.toml { };
+in
+{
+  options.services.vellum = {
+    enable = mkEnableOption "vellum, a live screen annotation overlay for Wayland";
+
+    package = mkPackageOption pkgs "vellum" { };
+
+    settings = mkOption {
+      inherit (toml) type;
+      default = { };
+      description = ''
+        Configuration options for vellum.
+        See available options at <https://github.com/greyxp1/vellum/blob/master/docs/configuration.md>.
+      '';
+      example = {
+        default_tool = "arrow";
+        remember_last_tool = false;
+        default_fill_shapes = true;
+        feedback_duration_ms = 250;
+        tools.pen.opacity = 0.75;
+        palette = [
+          "#FF6B6B"
+          "#FFD93D"
+          "#6BCB77"
+          "#4D96FF"
+          "#845EC2"
+        ];
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+
+      etc."xdg/vellum/config.toml" = mkIf (cfg.settings != { }) {
+        source = toml.generate "vellum-config.toml" cfg.settings;
+      };
+    };
+
+    systemd.user.services.vellum = {
+      description = "Vellum screen annotation overlay";
+      after = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      restartTriggers = [ "/etc/xdg/vellum/config.toml" ];
+      serviceConfig = {
+        ExecStart = getExe cfg.package;
+        Restart = "on-failure";
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ poz ];
+  };
+}
