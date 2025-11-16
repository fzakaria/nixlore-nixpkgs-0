From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/xscreensaver: init
Date: Sun, 16 Nov 2025 14:00:36 +0000
Message-ID: <462242.patch.ba19c819cf11@nixpkgs.nixlore.dev>
In-Reply-To: <462242@nixpkgs.nixlore.dev>
References: <462242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462242/commits/ba19c819cf1104b958c5a02c8ec0e436e6de1b04
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/module-list.nix                 |  2 ++
 nixos/modules/programs/xscreensaver/sonar.nix | 26 +++++++++++++++++++
 .../programs/xscreensaver/xscreensaver.nix    | 20 ++++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/programs/xscreensaver/sonar.nix
 create mode 100644 nixos/modules/programs/xscreensaver/xscreensaver.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54ebc0b65767..fca172d5596d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -365,6 +365,8 @@
   ./programs/xfs_quota.nix
   ./programs/xonsh.nix
   ./programs/xppen.nix
+  ./programs/xscreensaver/sonar.nix
+  ./programs/xscreensaver/xscreensaver.nix
   ./programs/xss-lock.nix
   ./programs/xwayland.nix
   ./programs/yazi.nix
diff --git a/nixos/modules/programs/xscreensaver/sonar.nix b/nixos/modules/programs/xscreensaver/sonar.nix
new file mode 100644
index 000000000000..3b3fea0bd71c
--- /dev/null
+++ b/nixos/modules/programs/xscreensaver/sonar.nix
@@ -0,0 +1,26 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.xscreensaver.sonar;
+  globalCfg = config.programs.xscreensaver;
+in
+{
+  options.programs.xscreensaver.sonar = {
+    enable = lib.mkEnableOption "xscreensaver";
+  };
+  config = lib.mkIf cfg.enable {
+    security.wrappers.sonar = {
+      capabilities = "cap_net_raw+ep";
+      owner = "root";
+      group = "root";
+      source = pkgs.writeShellScript "sonar-fakeroot" ''
+        exec ${lib.getExe pkgs.fakeroot} ${globalCfg.package}/libexec/xscreensaver/sonar "$@"
+      '';
+    };
+  };
+}
diff --git a/nixos/modules/programs/xscreensaver/xscreensaver.nix b/nixos/modules/programs/xscreensaver/xscreensaver.nix
new file mode 100644
index 000000000000..b0437c141a47
--- /dev/null
+++ b/nixos/modules/programs/xscreensaver/xscreensaver.nix
@@ -0,0 +1,20 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.xscreensaver;
+in
+{
+  options.programs.xscreensaver = {
+    enable = lib.mkEnableOption "all of the xscreensaver programs";
+    package = lib.mkPackageOption pkgs "xscreensaver" { };
+  };
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    programs.xscreensaver.sonar.enable = true;
+  };
+}
