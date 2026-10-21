From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/dsearch: rename to dux-search
Date: Wed, 21 Oct 2026 14:49:17 +0000
Message-ID: <576876.patch.e8f2de8e3cc9@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/e8f2de8e3cc9bcae5e575be4a9819a24e733c52a
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/dsearch.nix            | 53 -----------------
 nixos/modules/programs/dux-search.nix         | 57 +++++++++++++++++++
 4 files changed, 59 insertions(+), 55 deletions(-)
 delete mode 100644 nixos/modules/programs/dsearch.nix
 create mode 100644 nixos/modules/programs/dux-search.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 43cf5669e3ff..a8e211fbf949 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -122,7 +122,7 @@
 
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
 
-- [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as [programs.dsearch](#opt-programs.dsearch.enable).
+- [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as `programs.dsearch`.
 
 - [Rustical](https://github.com/lennart-k/rustical), a CalDav/CardDav server aiming to be simple, fast and passwordless. Available as [services.rustical](#opt-services.rustical.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 89d630ea3418..a4a0bba8dc98 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -209,8 +209,8 @@
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
   ./programs/droidcam.nix
-  ./programs/dsearch.nix
   ./programs/dublin-traceroute.nix
+  ./programs/dux-search.nix
   ./programs/ente-auth.nix
   ./programs/environment.nix
   ./programs/envision.nix
diff --git a/nixos/modules/programs/dsearch.nix b/nixos/modules/programs/dsearch.nix
deleted file mode 100644
index f6e90a088c8c..000000000000
--- a/nixos/modules/programs/dsearch.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkEnableOption
-    mkOption
-    mkIf
-    mkPackageOption
-    types
-    ;
-
-  cfg = config.programs.dsearch;
-in
-{
-  options.programs.dsearch = {
-    enable = mkEnableOption "dsearch, a fast filesystem search service with fuzzy matching";
-
-    package = mkPackageOption pkgs "dsearch" { };
-
-    systemd = {
-      enable = mkEnableOption "systemd user service for dsearch" // {
-        default = true;
-      };
-
-      target = mkOption {
-        type = types.str;
-        default = "default.target";
-        description = ''
-          The systemd target that will automatically start the dsearch service.
-
-          By default, dsearch starts with the user session (`default.target`).
-          You can change this to `graphical-session.target` if you only want
-          it to run in graphical sessions.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.packages = [ cfg.package ];
-
-    systemd.user.services.dsearch.wantedBy = mkIf cfg.systemd.enable [ cfg.systemd.target ];
-  };
-
-  meta.teams = [ lib.teams.duxlabs ];
-}
diff --git a/nixos/modules/programs/dux-search.nix b/nixos/modules/programs/dux-search.nix
new file mode 100644
index 000000000000..24be2cb1ddb9
--- /dev/null
+++ b/nixos/modules/programs/dux-search.nix
@@ -0,0 +1,57 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkIf
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.programs.dux-search;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "dsearch" ] [ "programs" "dux-search" ])
+  ];
+
+  options.programs.dux-search = {
+    enable = mkEnableOption "Dux Search, a fast filesystem search service with fuzzy matching";
+
+    package = mkPackageOption pkgs "dux-search" { };
+
+    systemd = {
+      enable = mkEnableOption "systemd user service for Dux Search" // {
+        default = true;
+      };
+
+      target = mkOption {
+        type = types.str;
+        default = "default.target";
+        description = ''
+          The systemd target that will automatically start the Dux Search service.
+
+          By default, Dux Search starts with the user session (`default.target`).
+          You can change this to `graphical-session.target` if you only want
+          it to run in graphical sessions.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.dsearch.wantedBy = mkIf cfg.systemd.enable [ cfg.systemd.target ];
+  };
+
+  meta.teams = [ lib.teams.duxlabs ];
+}
