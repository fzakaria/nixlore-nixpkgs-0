From: "Filip Myslinski" <filipmyslinski2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/cloudfoundry-cli: init
Date: Mon, 12 Oct 2026 14:21:28 +0000
Message-ID: <573214.patch.81c545a330ba@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214/commits/81c545a330babc402807a8e312cf28a00878848d
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/cloudfoundry-cli.nix   | 39 +++++++++++++++++++
 3 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/cloudfoundry-cli.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index b5357101c7f4..a44cc69f4c73 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 97e190309284..3d1c1834ed2e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -196,6 +196,7 @@
   ./programs/chromium.nix
   ./programs/chrysalis.nix
   ./programs/clash-verge.nix
+  ./programs/cloudfoundry-cli.nix
   ./programs/cnping.nix
   ./programs/comma.nix
   ./programs/command-not-found/command-not-found.nix
diff --git a/nixos/modules/programs/cloudfoundry-cli.nix b/nixos/modules/programs/cloudfoundry-cli.nix
new file mode 100644
index 000000000000..5da196db464a
--- /dev/null
+++ b/nixos/modules/programs/cloudfoundry-cli.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.cloudfoundry-cli;
+in
+{
+  options.programs.cloudfoundry-cli = {
+    enable = lib.mkEnableOption "the Cloud Foundry CLI";
+
+    package = lib.mkPackageOption pkgs "cloudfoundry-cli" { };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.cloudfoundryCliPlugins.multiapps ]";
+      description = ''
+        List of Cloud Foundry CLI plugins to install.
+
+        The plugins are made available to {command}`cf` via a read-only
+        {env}`CF_PLUGIN_HOME` in the Nix store, so plugins cannot be installed
+        or uninstalled imperatively with {command}`cf install-plugin` unless
+        {env}`CF_PLUGIN_HOME` is overridden.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      (if cfg.plugins == [ ] then cfg.package else cfg.package.withPlugins (_: cfg.plugins))
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ vo1dsh4d0w ];
+}
