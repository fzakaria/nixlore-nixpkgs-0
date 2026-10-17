From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/any2nix-website: init
Date: Sat, 17 Oct 2026 17:00:46 +0000
Message-ID: <575331.patch.86f0240d9f79@nixpkgs.nixlore.dev>
In-Reply-To: <575331@nixpkgs.nixlore.dev>
References: <575331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575331/commits/86f0240d9f79c695064af41654086c5324ec7cbe
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/misc/any2nix-website.nix | 81 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  3 +-
 nixos/tests/any2nix-website.nix               | 29 +++++++
 5 files changed, 115 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/any2nix-website.nix
 create mode 100644 nixos/tests/any2nix-website.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index cb168cec2b04..8235606ad542 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -26,6 +26,8 @@
 
 - [any2nix-api](https://github.com/gbr-ufs/any2nix), a JSON-based API server for translating serialization formats to Nix, is available as [services.any2nix-api](#opt-services.any2nix-api.enable).
 
+- [any2nix-website](https://github.com/gbr-ufs/any2nix), a web interface for translating serialization formats to Nix, is available as [services.any2nix-website](#opt-services.any2nix-website.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a67e1c1eff33..e817d9c2e2fe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -860,6 +860,7 @@
   ./services/misc/angrr.nix
   ./services/misc/anki-sync-server.nix
   ./services/misc/any2nix-api.nix
+  ./services/misc/any2nix-website.nix
   ./services/misc/apache-kafka.nix
   ./services/misc/atuin.nix
   ./services/misc/aurral.nix
diff --git a/nixos/modules/services/misc/any2nix-website.nix b/nixos/modules/services/misc/any2nix-website.nix
new file mode 100644
index 000000000000..7ce49e5fc7eb
--- /dev/null
+++ b/nixos/modules/services/misc/any2nix-website.nix
@@ -0,0 +1,81 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.any2nix-website;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    gbr-ufs
+  ];
+  options.services.any2nix-website = {
+    enable = lib.mkEnableOption "any2nix-website, a web interface for translating from various formats to Nix";
+    package = lib.mkPackageOption pkgs "any2nix-website" { };
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        The IP address on which any2nix-website listens.
+      '';
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      example = 8080;
+      description = ''
+        The port on which any2nix-website listens.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/any2nix-website.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)` to be passed to the service.
+      '';
+    };
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        RUST_LOG = "debug";
+      };
+      description = ''
+        Extra environment variables to pass to the any2nix-website service.
+      '';
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for any2nix-website.
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.any2nix-website = {
+      description = "any2nix-website service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        ANY2NIX_WEBSITE_HOST = cfg.address;
+        ANY2NIX_WEBSITE_PORT = toString cfg.port;
+      }
+      // cfg.extraEnvironment;
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        Restart = "on-failure";
+        RestartSec = "5s";
+        DynamicUser = true;
+      };
+    };
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 962e56640411..ece58a5600ce 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -284,9 +284,10 @@ in
   angie-api = runTest ./angie-api.nix;
   angrr = runTest ./angrr.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
-  any2nix-api = runTest ./any2nix-api.nix;
   anubis = runTest ./anubis.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
+  any2nix-api = runTest ./any2nix-api.nix;
+  any2nix-website = runTest ./any2nix-website.nix;
   apcupsd = runTest ./apcupsd.nix;
   apfs = runTest ./apfs.nix;
   apparmor = runTest ./apparmor;
diff --git a/nixos/tests/any2nix-website.nix b/nixos/tests/any2nix-website.nix
new file mode 100644
index 000000000000..45bc49db83f2
--- /dev/null
+++ b/nixos/tests/any2nix-website.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+let
+  port = 3000;
+in
+{
+  name = "any2nix-website";
+  meta.maintainers = with lib.maintainers; [
+    gbr-ufs
+  ];
+  nodes.machine =
+    { ... }:
+    {
+      services.any2nix-website = {
+        enable = true;
+        address = "127.0.0.1";
+        inherit port;
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("any2nix-website.service")
+    machine.wait_for_open_port(${toString port})
+    # Test root HTML page.
+    response = machine.succeed("curl -fsS http://127.0.0.1:${toString port}/")
+    assert "<title>any2nix</title>" in response
+    # Test static assets.
+    machine.succeed("curl -fsS http://127.0.0.1:${toString port}/assets/index.css")
+    machine.succeed("curl -fsS http://127.0.0.1:${toString port}/assets/index.js")
+  '';
+}
