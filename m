From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/signond: init
Date: Wed, 06 May 2026 15:50:21 +0000
Message-ID: <517355.patch.c441abb58211@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355/commits/c441abb58211bb88986199fcb57a32250ef750cc
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Christoph Honal <christoph.honal@web.de>
---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/desktops/signond.nix | 47 +++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/services/desktops/signond.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 082c26f90560..4e381b26d144 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -595,6 +595,7 @@
   ./services/desktops/playerctld.nix
   ./services/desktops/profile-sync-daemon.nix
   ./services/desktops/seatd.nix
+  ./services/desktops/signond.nix
   ./services/desktops/system76-scheduler.nix
   ./services/desktops/system-config-printer.nix
   ./services/desktops/telepathy.nix
diff --git a/nixos/modules/services/desktops/signond.nix b/nixos/modules/services/desktops/signond.nix
new file mode 100644
index 000000000000..7663c02441b4
--- /dev/null
+++ b/nixos/modules/services/desktops/signond.nix
@@ -0,0 +1,47 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  package = config.services.signond.package.override { plugins = config.services.signond.plugins; };
+in
+{
+  options = {
+    services.signond = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable signond, a DBus service
+          which performs user authentication on behalf of its clients.
+        '';
+      };
+
+      package = lib.mkPackageOption pkgs.kdePackages "signond" { };
+
+      plugins = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = with pkgs.kdePackages; [
+          signon-plugin-oauth2
+          signon-kwallet-extension
+        ];
+        defaultText = lib.literalExpression ''
+          with pkgs.kdePackages; [ signon-plugin-oauth2 signon-kwallet-extension ]
+        '';
+        description = ''
+          What plugins to use with the signon daemon.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf config.services.signond.enable {
+    services.dbus.packages = [ package ];
+    environment.systemPackages = [
+      (lib.hiPrio package)
+      pkgs.kdePackages.signon-ui
+    ];
+  };
+}
