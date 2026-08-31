From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/airlock: init module
Date: Mon, 31 Aug 2026 14:41:50 +0000
Message-ID: <558423.patch.c2f1008b2770@nixpkgs.nixlore.dev>
In-Reply-To: <558423@nixpkgs.nixlore.dev>
References: <558423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558423/commits/c2f1008b2770b3ab1092434ff71a6a1e18515a42
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/display-managers/airlock.nix     | 122 ++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/airlock.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 79d0b3c8ffd1..65761b5ef40c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -640,6 +640,7 @@
   ./services/development/turborepo-remote-cache.nix
   ./services/development/vsmartcard-vpcd.nix
   ./services/development/zammad.nix
+  ./services/display-managers/airlock.nix
   ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/default.nix
   ./services/display-managers/dms-greeter.nix
diff --git a/nixos/modules/services/display-managers/airlock.nix b/nixos/modules/services/display-managers/airlock.nix
new file mode 100644
index 000000000000..3ab1badfeb4a
--- /dev/null
+++ b/nixos/modules/services/display-managers/airlock.nix
@@ -0,0 +1,122 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.displayManager.airlock;
+  user = config.services.greetd.settings.default_session.user;
+  group =
+    let
+      g = config.users.users.${user}.group or "";
+    in
+    if g != "" then g else "greeter";
+in
+{
+  options.services.displayManager.airlock = {
+    enable = lib.mkEnableOption "Airlock, a clean and modern Material Design 3 Quickshell greeter for greetd";
+
+    package = lib.mkPackageOption pkgs "airlock" { };
+
+    compositor = {
+      package = lib.mkPackageOption pkgs "cage" { };
+
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ "-s" ];
+        example = [
+          "-s"
+          "-m"
+          "last"
+        ];
+        description = ''
+          Arguments to pass to the compositor (defaults to cage).
+        '';
+      };
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--only"
+        "DP-1"
+      ];
+      description = ''
+        Extra command-line arguments to pass to {command}`astra-airlock` (e.g. display output options).
+      '';
+    };
+
+    syncDynamicScheme = {
+      enable = lib.mkEnableOption "sudoers permissions for wheel users to sync active desktop themes to the greeter non-interactively";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    services.accounts-daemon.enable = lib.mkDefault true;
+    hardware.graphics.enable = lib.mkDefault true;
+
+    fonts.packages = with pkgs; [
+      material-symbols
+    ];
+
+    systemd.tmpfiles.settings."10-airlock" = {
+      "/var/cache/astra-airlock".d = {
+        inherit user group;
+        mode = "0755";
+      };
+      "/var/cache/astra-airlock/schemes".d = {
+        inherit user group;
+        mode = "0755";
+      };
+      "/var/cache/astra-airlock/schemes/dynamic".d = {
+        inherit user group;
+        mode = "0777";
+      };
+    };
+
+    services.greetd = {
+      enable = lib.mkDefault true;
+      settings.default_session = {
+        command = lib.mkDefault (
+          lib.escapeShellArgs (
+            [
+              (lib.getExe cfg.compositor.package)
+            ]
+            ++ cfg.compositor.extraArgs
+            ++ [
+              "--"
+              (lib.getExe cfg.package)
+            ]
+            ++ cfg.extraArgs
+          )
+        );
+      };
+    };
+
+    security.sudo.extraRules = lib.mkIf cfg.syncDynamicScheme.enable [
+      {
+        commands = [
+          {
+            command = "${lib.getExe cfg.package} --sync";
+            options = [ "NOPASSWD" ];
+          }
+          {
+            command = "${lib.getExe cfg.package} -s";
+            options = [ "NOPASSWD" ];
+          }
+        ];
+        groups = [ "wheel" ];
+      }
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    rachalaraj
+  ];
+}
