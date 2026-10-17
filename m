From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/any2nix-api: init
Date: Sat, 17 Oct 2026 17:00:42 +0000
Message-ID: <575331.patch.f680c332e926@nixpkgs.nixlore.dev>
In-Reply-To: <575331@nixpkgs.nixlore.dev>
References: <575331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575331/commits/f680c332e926d11e9d85cf4abbd99cbfbb565fdb
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/any2nix-api.nix   | 81 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/any2nix-api.nix                   | 31 +++++++
 pkgs/by-name/an/any2nix-api/package.nix       |  8 +-
 6 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/any2nix-api.nix
 create mode 100644 nixos/tests/any2nix-api.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 284de5d3e13c..cb168cec2b04 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [any2nix-api](https://github.com/gbr-ufs/any2nix), a JSON-based API server for translating serialization formats to Nix, is available as [services.any2nix-api](#opt-services.any2nix-api.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df184e2caec5..a67e1c1eff33 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -859,6 +859,7 @@
   ./services/misc/ananicy.nix
   ./services/misc/angrr.nix
   ./services/misc/anki-sync-server.nix
+  ./services/misc/any2nix-api.nix
   ./services/misc/apache-kafka.nix
   ./services/misc/atuin.nix
   ./services/misc/aurral.nix
diff --git a/nixos/modules/services/misc/any2nix-api.nix b/nixos/modules/services/misc/any2nix-api.nix
new file mode 100644
index 000000000000..34fdff3efcf0
--- /dev/null
+++ b/nixos/modules/services/misc/any2nix-api.nix
@@ -0,0 +1,81 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.any2nix-api;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    gbr-ufs
+  ];
+  options.services.any2nix-api = {
+    enable = lib.mkEnableOption "any2nix-api, a JSON-based API for translating from different formats to Nix.";
+    package = lib.mkPackageOption pkgs "any2nix-api" { };
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        The IP address on which any2nix-api listens.
+      '';
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      example = 8080;
+      description = ''
+        The port on which any2nix-api listens.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/any2nix-api.env";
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
+        Extra environment variables to pass to the any2nix-api service.
+      '';
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for any2nix-api.
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.any2nix-api = {
+      description = "any2nix-api service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        ANY2NIX_API_HOST = cfg.address;
+        ANY2NIX_API_PORT = toString cfg.port;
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
index 782908e3a6b5..962e56640411 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -284,6 +284,7 @@ in
   angie-api = runTest ./angie-api.nix;
   angrr = runTest ./angrr.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
+  any2nix-api = runTest ./any2nix-api.nix;
   anubis = runTest ./anubis.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
   apcupsd = runTest ./apcupsd.nix;
diff --git a/nixos/tests/any2nix-api.nix b/nixos/tests/any2nix-api.nix
new file mode 100644
index 000000000000..785824c27231
--- /dev/null
+++ b/nixos/tests/any2nix-api.nix
@@ -0,0 +1,31 @@
+{ lib, ... }:
+let
+  port = 3000;
+in
+{
+  name = "any2nix-api";
+  meta.maintainers = with lib.maintainers; [
+    gbr-ufs
+  ];
+  nodes.machine =
+    { ... }:
+    {
+      services.any2nix-api = {
+        enable = true;
+        address = "127.0.0.1";
+        inherit port;
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("any2nix-api.service")
+    machine.wait_for_open_port(${toString port})
+    # Test root endpoint.
+    response = machine.succeed("curl -fsS http://127.0.0.1:${toString port}/")
+    assert "any2nix-api" in response
+    # Test conversion endpoint.
+    conversion = machine.succeed(
+        'curl -fsS -X POST -H "Content-Type: application/json" -d \'{"input": "[package]\\nname = \\"any2nix\\""}\' http://127.0.0.1:${toString port}/v1/toml'
+    )
+    assert "any2nix" in conversion
+  '';
+}
diff --git a/pkgs/by-name/an/any2nix-api/package.nix b/pkgs/by-name/an/any2nix-api/package.nix
index 34eec7f293b7..947c87b348b3 100644
--- a/pkgs/by-name/an/any2nix-api/package.nix
+++ b/pkgs/by-name/an/any2nix-api/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  nixosTests,
   rustPlatform,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -16,7 +17,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
   cargoHash = "sha256-k+7FXcyn5hdW3da9xFMePaZZ90ET3zrq0HtSHgGdS0I=";
   buildAndTestSubdir = "any2nix-api";
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) any2nix-api;
+    };
+    updateScript = nix-update-script { };
+  };
   meta = {
     description = "JSON-based API for translating from different formats to Nix.";
     homepage = "https://github.com/gbr-ufs/any2nix";
