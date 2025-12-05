From: "Sin Ser'Hao" <serhao_shobu@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timr-tui: add nixos module
Date: Fri, 05 Dec 2025 09:33:46 +0000
Message-ID: <468045.patch.93e2f283560b@nixpkgs.nixlore.dev>
In-Reply-To: <468045@nixpkgs.nixlore.dev>
References: <468045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468045/commits/93e2f283560b5f77f3195868839e9e9f626d9c36
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/timr-tui.nix | 47 +++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/programs/timr-tui.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e70f9d0675bb..d5d1dccecc30 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -329,6 +329,7 @@
   ./programs/throne.nix
   ./programs/thunar.nix
   ./programs/thunderbird.nix
+  ./programs/timr-tui.nix
   ./programs/tmux.nix
   ./programs/traceroute.nix
   ./programs/trippy.nix
diff --git a/nixos/modules/programs/timr-tui.nix b/nixos/modules/programs/timr-tui.nix
new file mode 100644
index 000000000000..352a2f0902cc
--- /dev/null
+++ b/nixos/modules/programs/timr-tui.nix
@@ -0,0 +1,47 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.timr-tui;
+
+  timr-tui-sound = pkgs.timr-tui.override (
+    prev:
+    prev
+    // {
+      enableSound = true;
+    }
+  );
+  timr-tui-sound-wrapped = pkgs.writeShellScriptBin "timr-tui" ''
+    ${lib.getExe timr-tui-sound} --sound ${cfg.soundFile} "$@"
+  '';
+
+  timr-tui = if cfg.enableSound then timr-tui-sound-wrapped else pkgs.timr-tui;
+in
+{
+  meta.maintainers = [ lib.maintainers.serhao ];
+  options.programs.timr-tui = {
+    enable = lib.mkEnableOption "timr-tui, a cli timr / pomodoro tool";
+    enableSound = lib.mkEnableOption ''
+      Enable sound notification when a timer end, this will wrap the timr command
+      with the --sound <programs.timr-tui.soundFile> flag.
+    '';
+    soundFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to a file to play when a timer reach the end,
+        and the `programs.timr-tui.enableSound` option is enabled.
+        The provided file must be in .mp3 or .wav format.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      timr-tui
+    ];
+  };
+}
