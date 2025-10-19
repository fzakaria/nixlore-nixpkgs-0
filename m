From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ghostty: init
Date: Sun, 19 Oct 2025 03:52:35 +0000
Message-ID: <453416.patch.6a8d3ea957f8@nixpkgs.nixlore.dev>
In-Reply-To: <453416@nixpkgs.nixlore.dev>
References: <453416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453416/commits/6a8d3ea957f887f33b3bf024ff5821fc7c1095d7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: linsui <36977733+linsui@users.noreply.github.com>
---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ghostty.nix            | 67 +++++++++++++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 nixos/modules/programs/ghostty.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 16ce699c53f2..727ef17a66ba 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -62,6 +62,8 @@
 
 - [radicle-ci-broker](https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8), runs CI for repositories in the local [Radicle](https://radicle.xyz/) node. Available as [services.radicle.ci.broker.enable](#opt-services.radicle.ci.broker.enable).
 
+- [Ghostty](https://ghostty.org), a fast, feature-rich, and cross-platform terminal emulator. Available as [programs.ghostty](#opt-programs.ghostty.enable).
+
 - [radicle-native-ci](https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z3qg5TKmN83afz2fj9z3fQjU8vaYE), an adapter for the [Radicle CI broker](https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8), for performing CI runs locally. Available as [services.radicle.ci.adapters.native](#opt-services.radicle.ci.adapters.native.instances).
 
 - [llama-swap](https://github.com/mostlygeek/llama-swap), a light weight transparent proxy server that provides automatic model swapping to llama.cpp's server (or any server with an OpenAI compatible endpoint). Available as [](#opt-services.llama-swap.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 457d7923fd63..afbc1527a233 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -225,6 +225,7 @@
   ./programs/gdk-pixbuf.nix
   ./programs/geary.nix
   ./programs/ghidra.nix
+  ./programs/ghostty.nix
   ./programs/git-worktree-switcher.nix
   ./programs/git.nix
   ./programs/gnome-disks.nix
diff --git a/nixos/modules/programs/ghostty.nix b/nixos/modules/programs/ghostty.nix
new file mode 100644
index 000000000000..bcbe12620a53
--- /dev/null
+++ b/nixos/modules/programs/ghostty.nix
@@ -0,0 +1,67 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.ghostty;
+
+  configurationFileFormat = pkgs.formats.keyValue {
+    listsAsDuplicateKeys = true;
+    mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
+  };
+in
+
+{
+  options.programs.ghostty = {
+    enable = lib.mkEnableOption "Ghostty terminal emulator";
+
+    package = lib.mkPackageOption pkgs "ghostty" { } // {
+      apply =
+        pkg:
+        pkg.override (old: {
+          settings = old.settings or { } // cfg.settings;
+        });
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = configurationFileFormat.type;
+      };
+      default = { };
+      description = ''
+        Configuration for Ghostty. See <https://ghostty.org/docs/config/reference> for details.
+      '';
+      example = {
+        font-size = "12";
+        keybind = [
+          "performable:ctrl+c=copy_to_clipboard"
+          "ctrl+v=paste_from_clipboard"
+        ];
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+    };
+
+    services = {
+      dbus = {
+        enable = lib.mkDefault true;
+        packages = [ cfg.package ];
+      };
+    };
+
+    systemd = {
+      packages = [ cfg.package ];
+    };
+  };
+
+  meta = {
+    inherit (pkgs.ghostty.meta) maintainers;
+  };
+}
