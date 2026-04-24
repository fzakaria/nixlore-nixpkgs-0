From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/ghost-complete: init
Date: Fri, 24 Apr 2026 13:44:03 +0000
Message-ID: <513079.patch.e1bea7308ee7@nixpkgs.nixlore.dev>
In-Reply-To: <513079@nixpkgs.nixlore.dev>
References: <513079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513079/commits/e1bea7308ee739af1e1da5f20c87a91132981478
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS module that installs the ghost-complete package and sources
the store-installed shell integration scripts, replacing the imperative
`ghost-complete install` step. Supports zsh (init.zsh + ghost-complete.zsh),
bash, and fish, gated on the respective `programs.<shell>.enable`.
---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ghost-complete.nix     | 64 +++++++++++++++++++
 3 files changed, 67 insertions(+)
 create mode 100644 nixos/modules/programs/ghost-complete.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index b57dd6e1fa70..f1607d87bba3 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -97,6 +97,8 @@
 
 - [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
 
+- [Ghost Complete](https://github.com/StanMarek/ghost-complete), a terminal-native autocomplete engine using PTY proxying for macOS terminals. Available as [programs.ghost-complete](#opt-programs.ghost-complete.enable).
+
 - [pyroscope](https://github.com/grafana/pyroscope), a continuous profiling platform. that allows for performance debugging. Available as [services.pyroscope](#opt-services.pyroscope.enable)
 
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 746c8b05a964..c8231a9f9770 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -227,6 +227,7 @@
   ./programs/gdk-pixbuf.nix
   ./programs/geary.nix
   ./programs/ghidra.nix
+  ./programs/ghost-complete.nix
   ./programs/git-worktree-switcher.nix
   ./programs/git.nix
   ./programs/gnome-disks.nix
diff --git a/nixos/modules/programs/ghost-complete.nix b/nixos/modules/programs/ghost-complete.nix
new file mode 100644
index 000000000000..75de46f22832
--- /dev/null
+++ b/nixos/modules/programs/ghost-complete.nix
@@ -0,0 +1,64 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.ghost-complete;
+
+  shellDir = "${cfg.package}/share/ghost-complete/shell";
+in
+{
+  options.programs.ghost-complete = {
+    enable = lib.mkEnableOption "ghost-complete";
+
+    package = lib.mkPackageOption pkgs "ghost-complete" { };
+
+    enableBashIntegration = lib.mkEnableOption "Bash integration" // {
+      default = config.programs.bash.enable;
+      defaultText = lib.literalExpression "config.programs.bash.enable";
+    };
+
+    enableZshIntegration = lib.mkEnableOption "Zsh integration" // {
+      default = config.programs.zsh.enable;
+      defaultText = lib.literalExpression "config.programs.zsh.enable";
+    };
+
+    enableFishIntegration = lib.mkEnableOption "Fish integration" // {
+      default = config.programs.fish.enable;
+      defaultText = lib.literalExpression "config.programs.fish.enable";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # `init.zsh` must run as early as possible in `/etc/zshrc` because on a
+    # supported terminal it `exec`s the ghost-complete binary to wrap the
+    # shell in a PTY proxy. Anything before it in the first-pass shell init
+    # is wasted; anything after is never reached. The spawned child zsh
+    # re-enters `/etc/zshrc` with `GHOST_COMPLETE_ACTIVE=1` set, which the
+    # guard inside `init.zsh` uses to short-circuit on the second pass.
+    #
+    # `ghost-complete.zsh` installs OSC 133 / 7771 prompt markers, OSC 7
+    # cwd reporting, and a `zle-line-pre-redraw` buffer hook, so it must
+    # run after the user's prompt/zle configuration is in place.
+    programs.zsh.interactiveShellInit = lib.mkIf cfg.enableZshIntegration (
+      lib.mkMerge [
+        (lib.mkBefore "source ${shellDir}/init.zsh")
+        (lib.mkAfter "source ${shellDir}/ghost-complete.zsh")
+      ]
+    );
+
+    programs.bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
+      source ${shellDir}/ghost-complete.bash
+    '';
+
+    programs.fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration ''
+      source ${shellDir}/ghost-complete.fish
+    '';
+  };
+
+  meta.maintainers = cfg.package.meta.maintainers;
+}
