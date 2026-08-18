From: "kintrix007" <60898798+kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vlc: init module
Date: Tue, 18 Aug 2026 18:27:46 +0000
Message-ID: <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
In-Reply-To: <554009@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009/commits/99f8b143d6880a0cc0a560e7e9bf117550c001a4
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following two things required extra config when installing VLC:

- allowing Chromecast (by opening a firewall port)
- adding plugins to VLC

This module is aimed at remedying it.
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/vlc.nix                | 57 +++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/programs/vlc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 35cd86eba702..a8dc0cc75a68 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -76,6 +76,8 @@
 
 - [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), a proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces from OAuth-based AI CLI subscriptions. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
 
+- [VLC media player](https://www.videolan.org/), a free and open source cross-platform multimedia player. Available as [programs.vlc](#opt-programs.vlc.enable).
+
 - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
 
 - [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..d5ab2005a300 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -358,6 +358,7 @@
   ./programs/vim.nix
   ./programs/virt-manager.nix
   ./programs/vivid.nix
+  ./programs/vlc.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
   ./programs/wayland/dms-shell.nix
diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
new file mode 100644
index 000000000000..b5676a737096
--- /dev/null
+++ b/nixos/modules/programs/vlc.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.programs.vlc;
+in
+{
+  options = {
+    programs.vlc = {
+      enable = lib.mkEnableOption "VideoLAN's VLC media player";
+      package = lib.mkPackageOption pkgs "vlc" { };
+
+      chromecast.openFirewall = lib.mkEnableOption "" // {
+        description = ''
+          Open the default port (8010) in the firewall for Chromecast to work.
+
+          Make sure to use the `vlc` package with
+          `chromecastSupport = true`, which is the default.
+        '';
+      };
+
+      plugins = lib.mkOption {
+        default = [ ];
+        # TODO: List 2 plugins in the example once there are enough in nixpkgs
+        example = lib.literalExpression "[ pkgs.vlc-bittorrent ]";
+        type = with lib.types; listOf package;
+        description = ''
+          List of VLC plugins to use.
+        '';
+      };
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.variables = lib.mkIf (cfg.plugins != [ ]) {
+      # VLC_PLUGIN_PATH expects a single folder containing the user-supplied
+      # plugins, not a list of directories separated by a color (:). So we
+      # symlink the plugins together.
+      VLC_PLUGIN_PATH = pkgs.symlinkJoin {
+        name = "custom-vlc-plugins";
+        paths = cfg.plugins;
+      };
+    };
+
+    # vlc's chromecastSupport requires TCP port 8010 to be open for it to work
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.chromecast.openFirewall [
+      8010
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ kintrix ];
+}
