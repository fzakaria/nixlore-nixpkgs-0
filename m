From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/opengist: init
Date: Fri, 21 Aug 2026 16:55:28 +0000
Message-ID: <555141.patch.b346e1b59799@nixpkgs.nixlore.dev>
In-Reply-To: <555141@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141/commits/b346e1b597997ecf6da93444ee2cbd8ded558405
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/opengist.nix  | 73 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/opengist.nix                      | 23 ++++++
 pkgs/by-name/op/opengist/package.nix          |  2 +
 6 files changed, 102 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/opengist.nix
 create mode 100644 nixos/tests/opengist.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fafd7c8af491..d8705aefd0e7 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -48,6 +48,8 @@
 
 - [Noctalia](https://noctalia.dev), a sleek and customizable desktop shell crafted for Wayland. Available as [programs.noctalia](#opt-programs.noctalia.enable).
 
+- [Opengist](https://opengist.io/), a self-hosted pastebin powered by Git. Available as [services.opengist](#opt-services.opengist.enable).
+
 - [Watt](https://github.com/NotAShelf/watt), a CPU frequency and power management daemon for Linux. Available as [services.watt](#opt-services.watt.enable).
 
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d981c49c7813..6b5861d1d689 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1786,6 +1786,7 @@
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
   ./services/web-apps/opencloud.nix
+  ./services/web-apps/opengist.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
   ./services/web-apps/outline.nix
diff --git a/nixos/modules/services/web-apps/opengist.nix b/nixos/modules/services/web-apps/opengist.nix
new file mode 100644
index 000000000000..5bce16d6da68
--- /dev/null
+++ b/nixos/modules/services/web-apps/opengist.nix
@@ -0,0 +1,73 @@
+{
+  pkgs,
+  lib,
+  config,
+  ...
+}:
+let
+  cfg = config.services.opengist;
+  settingsFormat = pkgs.formats.yaml { };
+  settingsFile = settingsFormat.generate "opengist-settings" cfg.settings;
+
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+  inherit (lib.types)
+    nullOr
+    path
+    submodule
+    ;
+in
+{
+  options.services.opengist = {
+    enable = mkEnableOption "opengist";
+
+    package = mkPackageOption pkgs "opengist" { };
+
+    environmentFile = mkOption {
+      type = nullOr path;
+      default = null;
+      description = ''
+        File to load as environment file.
+        See https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md for variable names and description.
+        Some options can be configured through both the config file (via this module) and the environment. Conflict between those two is undocumented.
+      '';
+    };
+
+    settings = mkOption {
+      type = submodule {
+        freeformType = settingsFormat.type;
+        options = {
+        };
+      };
+
+      default = { };
+
+      description = ''
+        Configuration for Opengist.
+        Supported options can be found in the [example config](https://github.com/thomiceli/opengist/blob/master/config.yml). [Most setings](https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md) can also be set from the environment file.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.opengist = {
+      description = "Self-hosted pastebin powered by Git";
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Restart = "on-failure";
+        ExecStart = "${getExe cfg.package} -c ${settingsFile}";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ tomasrivera ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..7d306620de77 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1294,6 +1294,7 @@ in
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
+  opengist = runTest ./opengist.nix;
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
diff --git a/nixos/tests/opengist.nix b/nixos/tests/opengist.nix
new file mode 100644
index 000000000000..2db5ff16f8fe
--- /dev/null
+++ b/nixos/tests/opengist.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+{
+  name = "opengist";
+  meta.maintainers = with lib.maintainers; [ tomasrivera ];
+
+  nodes.machine = { ... }: {
+    services.opengist = {
+      enable = true;
+      settings = {
+        opengist-home = "/tmp/test";
+      };
+    };
+  };
+
+  # Opengist already tests the internals during the checkPhase. Checking them here would be redundant. See https://github.com/thomiceli/opengist/blob/master/internal/web/test/api.go and https://github.com/thomiceli/opengist/blob/master/internal/web/test/server.go for more information.
+
+  testScript = ''
+    machine.wait_for_unit("opengist.service")
+    print(machine.execute("systemctl status opengist"))
+    print(machine.execute("journalctl -u opengist -n 100 --no-pager"))
+    machine.wait_until_succeeds("curl -s http://localhost:6157", timeout=60)
+  '';
+}
diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 828fb595ded6..64c9ab79dcf2 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -9,6 +9,7 @@
   gitMinimal,
   writableTmpDirAsHomeHook,
   makeWrapper,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -86,6 +87,7 @@ buildGoModule (finalAttrs: {
   passthru = {
     inherit (finalAttrs) frontend;
     updateScript = ./update.sh;
+    tests = nixosTests.opengist;
   };
 
   meta = {
