From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alacritty: init module
Date: Wed, 11 Nov 2026 07:42:35 +0000
Message-ID: <586595.patch.f6b6cda0c399@nixpkgs.nixlore.dev>
In-Reply-To: <586595@nixpkgs.nixlore.dev>
References: <586595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586595/commits/f6b6cda0c399f4fd1e8f955d89978ba879d8ceb3
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/alacritty.nix          | 51 +++++++++++++++++++
 3 files changed, 54 insertions(+)
 create mode 100644 nixos/modules/programs/alacritty.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 93116a7f4c20..07b8632b00ec 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -61,6 +61,8 @@
 
 - [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
 
+- [Alacritty](https://alacritty.org/), a cross-platform, GPU-accelerated terminal emulator. Available as [programs.alacritty](#opt-programs.alacritty.enable).
+
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7256df13dcbf..9506d7ab12b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -164,6 +164,7 @@
   ./misc/wordlist.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
+  ./programs/alacritty.nix
   ./programs/alvr.nix
   ./programs/amnezia-vpn.nix
   ./programs/appgate-sdp.nix
diff --git a/nixos/modules/programs/alacritty.nix b/nixos/modules/programs/alacritty.nix
new file mode 100644
index 000000000000..efb8581dcfc2
--- /dev/null
+++ b/nixos/modules/programs/alacritty.nix
@@ -0,0 +1,51 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.alacritty;
+  settingsFormat = pkgs.formats.toml { };
+in
+{
+  options.programs.alacritty = {
+    enable = lib.mkEnableOption "Alacritty terminal emulator";
+
+    package = lib.mkPackageOption pkgs "alacritty" { };
+
+    settings = lib.mkOption {
+      type = lib.types.attrsOf settingsFormat.type;
+      default = { };
+      example = {
+        general.live_config_reload = false;
+        window.decorations = "None";
+        scrolling = {
+          history = 6000;
+          multiplier = 6;
+        };
+        font = {
+          normal.family = "monospace";
+          size = 12.0;
+        };
+      };
+      description = ''
+        Configuration for the Alacritty terminal emulator. See {manpage}`alacritty(5)` for supported settings.
+
+        When nonempty, writes {file}`/etc/alacritty/alacritty.toml`. Alacritty uses this file only when no user configuration is found and does not automatically merge it with user configuration.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+      etc."alacritty/alacritty.toml" = lib.mkIf (cfg.settings != { }) {
+        source = settingsFormat.generate "alacritty.toml" cfg.settings;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ ozozka ];
+}
