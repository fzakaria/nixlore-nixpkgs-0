From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nushell: add module
Date: Sun, 19 Jul 2026 07:55:39 +0000
Message-ID: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446/commits/885c272a438aa50e187c7e355a16f082b893140f
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* adds `programs.nushell.{enable,package,plugins}`.
* adds a test to check that plugins get loaded correctly.
---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/nushell.nix | 65 +++++++++++++++++++++++++++
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/nushell.nix            | 71 ++++++++++++++++++++++++++++++
 4 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/programs/nushell.nix
 create mode 100644 nixos/tests/nushell.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b9b3fade7ea3..1f58ba9b39be 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -290,6 +290,7 @@
   ./programs/noisetorch.nix
   ./programs/npm.nix
   ./programs/ns-usbloader.nix
+  ./programs/nushell.nix
   ./programs/nxdumpclient.nix
   ./programs/oblogout.nix
   ./programs/obs-studio.nix
diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
new file mode 100644
index 000000000000..a588ef71a71d
--- /dev/null
+++ b/nixos/modules/programs/nushell.nix
@@ -0,0 +1,65 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.nushell;
+in
+{
+  options.programs.nushell = {
+    enable = lib.mkEnableOption "nushell";
+
+    package = lib.mkPackageOption pkgs "nushell" { };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.nushellPlugins.formats ]";
+      description = ''
+        List of nushell plugins to install to `lib/nushell/plugins/`.
+
+        Plugins are registered via nushell's vendor autoload on the first
+        interactive launch of each user. After registration, plugins persist
+        in the user's `plugin.msgpackz` and can be managed at runtime with
+        `plugin rm` and `plugin add`.
+
+        See https://www.nushell.sh/book/plugins.html.
+      '';
+    };
+
+    autoloads = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = ''
+        Vendor autoload scripts to install. The default location is
+        `share/nushell/vendor/autoload/<name>.nu`.
+
+        By default, when `programs.nushell.plugins` is non-empty, a
+        script that registers the listed plugins via `plugin add` is
+        generated here.
+
+        Set this to override the generated script(s).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    programs.nushell.autoloads = lib.mkDefault (
+      lib.optional (cfg.plugins != [ ]) (
+        pkgs.writeTextDir "share/nushell/vendor/autoload/50-nixos-plugins.nu" (
+          lib.concatLines (map (p: "plugin add ${lib.getExe p}") cfg.plugins)
+        )
+      )
+    );
+
+    environment.systemPackages = [
+      cfg.package
+    ]
+    ++ cfg.plugins
+    ++ cfg.autoloads;
+
+    environment.pathsToLink = [ "/share/nushell" ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93de2aeb2ded..9eac63329dff 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1228,6 +1228,7 @@ in
   ntfy-sh-migration = handleTest ./ntfy-sh-migration.nix { };
   ntpd = runTest ./ntpd.nix;
   ntpd-rs = runTest ./ntpd-rs.nix;
+  nushell = runTest ./nushell.nix;
   nvidia-container-toolkit = runTest ./nvidia-container-toolkit.nix;
   nvme-rs = runTest ./nvme-rs.nix;
   nvmetcfg = runTest ./nvmetcfg.nix;
diff --git a/nixos/tests/nushell.nix b/nixos/tests/nushell.nix
new file mode 100644
index 000000000000..1ea2c62ad9f7
--- /dev/null
+++ b/nixos/tests/nushell.nix
@@ -0,0 +1,71 @@
+{ pkgs, ... }: {
+  name = "nushell";
+  meta.maintainers = pkgs.nushell.meta.maintainers;
+
+  # Tests the case of plugins being specified.
+  nodes.machine = { ... }: {
+    programs.nushell = {
+      enable = true;
+      plugins = with pkgs.nushellPlugins; [
+        formats
+        query
+      ];
+    };
+
+    users.users.test = {
+      isNormalUser = true;
+      password = "test";
+      shell = pkgs.nushell;
+    };
+    services.getty.autologinUser = "test";
+  };
+
+  # Tests the case where no plugins are specified (the default).
+  nodes.noPlugins = { ... }: {
+    programs.nushell = {
+      enable = true;
+      plugins = [ ];
+    };
+    users.users.test = {
+      isNormalUser = true;
+      password = "test";
+      shell = pkgs.nushell;
+    };
+    services.getty.autologinUser = "test";
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("default.target")
+
+    with subtest("interactive shell loads plugins via vendor autoload"):
+        machine.wait_until_tty_matches("1", "Welcome to Nushell")
+        machine.sleep(2)
+
+        machine.send_chars("plugin list | to json | save -f /tmp/plugins.json\n")
+        machine.sleep(2)
+
+        output = machine.succeed("cat /tmp/plugins.json")
+        assert "formats" in output, f"formats plugin not loaded in interactive session:\n{output}"
+        assert "query" in output, f"query plugin not loaded in interactive session:\n{output}"
+
+    with subtest("non-interactive invocation finds plugins via the registry"):
+        # The first interactive launch should have registered the plugins via
+        # `plugin add`, making them available for non-interactive shells.
+        machine.succeed(
+          "su - test -c 'nu -c \"plugin list | where name == formats | length\"' | grep 1"
+        )
+        machine.succeed(
+          "su - test -c 'nu -c \"plugin list | where name == query | length\"' | grep 1"
+        )
+
+    with subtest("empty plugins list does not produce vendor autoload file"):
+        noPlugins.wait_for_unit("default.target")
+        noPlugins.succeed(
+          "test ! -f /run/current-system/sw/share/nushell/vendor/autoload/50-nixos-plugins.nu"
+        )
+        noPlugins.succeed(
+          "su - test -c 'nu -c \"plugin list | length\"' | grep 0"
+        )
+  '';
+}
