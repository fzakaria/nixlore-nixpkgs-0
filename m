From: "James" <me@jameshollister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptime-kuma: add modular service
Date: Tue, 03 Mar 2026 19:00:03 +0000
Message-ID: <496296.patch.a11689e3fcaa@nixpkgs.nixlore.dev>
In-Reply-To: <496296@nixpkgs.nixlore.dev>
References: <496296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496296/commits/a11689e3fcaae0bdabaacd29f2718c4cca17c7c5
X-GitHub-Login: James-1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documented steps:

  Adding self to maintainers/maintainer-list.nix
  Finding preexisting test, service and package declarations:
    - Test: nixos/tests/uptime-kuma.nix
    - Service: nixos/modules/services/monitoring/uptime-kuma.nix
    - Package: pkgs/by-name/up/uptime-kuma/package.nix
  Add passthru.services to pkgs/by-name/up/uptime-kuma/package.nix
    - Replace rec with (finalAttrs: ... ) if needed
  Cut the systemd.services.uptime-kuma attrset and replace with system.services.uptime-kuma.imports = [ pkgs.uptime-kuma.services.default ];
  Create the modular service file as service.nix in the same dir as the package:
    - pkgs/by-name/up/uptime-kuma/service.nix
  Move the old systemd service and NixOS options to the new service.nix
  Make needed adjustments to service.nix
  Write test for modular service at nixos/tests/uptime-kuma-modular.nix
  Add test to nixos/tests/all-tests.nix

All requirements for modular services meet:

- [X] Has a NixOS VM test
- [X] Has a meta.maintainers attribute
- [X] Systemd-specific definitions are behind optionalAttrs (options ? systemd) to promote portability.
- [X] _class = "service"
- [X] Modular services provided through passthru.services must override the default of the package option using finalAttrs.finalPackage
- [X] Is the modular services infrastructure sufficient for this service?
---
 maintainers/maintainer-list.nix               |   5 +
 .../misc/documentation/modular-services.nix   |   2 +
 .../services/monitoring/uptime-kuma.nix       | 100 +++-----------
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/uptime-kuma-modular.nix           |  20 +++
 pkgs/by-name/up/uptime-kuma/package.nix       |  15 ++-
 pkgs/by-name/up/uptime-kuma/service.nix       | 123 ++++++++++++++++++
 7 files changed, 186 insertions(+), 80 deletions(-)
 create mode 100644 nixos/tests/uptime-kuma-modular.nix
 create mode 100644 pkgs/by-name/up/uptime-kuma/service.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca6e42c86957..96c9470ba5cf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11828,6 +11828,11 @@
     github = "jamerrq";
     githubId = 35697365;
   };
+  james-1701 = {
+    name = "James H";
+    github = "james-1701";
+    githubId = 76922491;
+  };
   james-atkins = {
     name = "James Atkins";
     github = "james-atkins";
diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 5e004d6a8332..1d70b5760fe9 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -21,6 +21,8 @@ let
     _file = "${__curPos.file}:${toString __curPos.line}";
     options = {
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
+      "<imports = [ pkgs.uptime-kuma.services.default ]>" =
+        fakeSubmodule pkgs.uptime-kuma.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
     };
   };
diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
index 5c2100607c73..60424431f1b3 100644
--- a/nixos/modules/services/monitoring/uptime-kuma.nix
+++ b/nixos/modules/services/monitoring/uptime-kuma.nix
@@ -4,97 +4,39 @@
   lib,
   ...
 }:
+
 let
   cfg = config.services.uptime-kuma;
 in
 {
-
-  meta.maintainers = [ lib.maintainers.julienmalka ];
+  imports =
+    map
+      (
+        opt:
+        lib.mkAliasOptionModule
+          [ "services" "uptime-kuma" opt ]
+          [ "system" "services" "uptime-kuma" "uptime-kuma" opt ]
+      )
+      [
+        "package"
+        "appriseSupport"
+        "settings"
+      ];
 
   options = {
     services.uptime-kuma = {
       enable = lib.mkEnableOption "Uptime Kuma, this assumes a reverse proxy to be set";
-
-      package = lib.mkPackageOption pkgs "uptime-kuma" { };
-
-      appriseSupport = lib.mkEnableOption "apprise support for notifications";
-
-      settings = lib.mkOption {
-        type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };
-        default = { };
-        example = {
-          PORT = "4000";
-          NODE_EXTRA_CA_CERTS = lib.literalExpression "config.security.pki.caBundle";
-          UPTIME_KUMA_DB_TYPE = "mariadb";
-          UPTIME_KUMA_DB_HOSTNAME = "localhost";
-          UPTIME_KUMA_DB_NAME = "uptime-kuma";
-          UPTIME_KUMA_DB_USERNAME = "uptime-kuma";
-          UPTIME_KUMA_DB_PASSWORD = "uptime-kuma";
-        };
-        description = ''
-          Additional configuration for Uptime Kuma, see
-          <https://github.com/louislam/uptime-kuma/wiki/Environment-Variables>
-          for supported values.
-        '';
-      };
     };
   };
 
   config = lib.mkIf cfg.enable {
-
-    services.uptime-kuma.settings = {
-      DATA_DIR = "/var/lib/uptime-kuma/";
-      NODE_ENV = lib.mkDefault "production";
-      HOST = lib.mkDefault "127.0.0.1";
-      PORT = lib.mkDefault "3001";
-      UPTIME_KUMA_DB_TYPE = lib.mkDefault "sqlite";
-    };
-
-    systemd.services.uptime-kuma = {
-      description = "Uptime Kuma";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = cfg.settings;
-      path = with pkgs; [ unixtools.ping ] ++ lib.optional cfg.appriseSupport apprise;
-      serviceConfig = {
-        Type = "simple";
-        StateDirectory = "uptime-kuma";
-        StateDirectoryMode = "750";
-        DynamicUser = true;
-        ExecStart = "${cfg.package}/bin/uptime-kuma-server";
-        Restart = "on-failure";
-        AmbientCapabilities = "";
-        CapabilityBoundingSet = "";
-        LockPersonality = true;
-        MemoryDenyWriteExecute = false; # enabling it breaks execution
-        MountAPIVFS = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = "strict";
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProtectSystem = "strict";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-          "AF_NETLINK"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        UMask = 27;
-      };
+    system.services.uptime-kuma = {
+      imports = [ pkgs.uptime-kuma.services.default ];
     };
   };
+
+  meta.maintainers = with lib.maintainers; [
+    james-1701
+    julienmalka
+  ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 343500f195e2..55c3a0d99af6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1686,6 +1686,7 @@ in
   upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
   uptermd = runTest ./uptermd.nix;
   uptime-kuma = runTest ./uptime-kuma.nix;
+  uptime-kuma-modular = runTest ./uptime-kuma-modular.nix;
   urn-timer = runTest ./urn-timer.nix;
   usbguard = runTest ./usbguard.nix;
   user-activation-scripts = runTest ./user-activation-scripts.nix;
diff --git a/nixos/tests/uptime-kuma-modular.nix b/nixos/tests/uptime-kuma-modular.nix
new file mode 100644
index 000000000000..0ac9c8e3957c
--- /dev/null
+++ b/nixos/tests/uptime-kuma-modular.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+
+{
+  _class = "nixosTest";
+
+  name = "uptime-kuma";
+
+  nodes.machine = _: {
+    services.uptime-kuma.enable = true;
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("uptime-kuma.service")
+    machine.wait_for_open_port(3001)
+    machine.succeed("curl --fail http://localhost:3001/")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ james-1701 ];
+}
diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 0634ee4ac69b..4404851a35b4 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
@@ -39,7 +40,18 @@ buildNpmPackage (finalAttrs: {
       --chdir $out/lib/node_modules/uptime-kuma
   '';
 
-  passthru.tests.uptime-kuma = nixosTests.uptime-kuma;
+  passthru = {
+    services.default = {
+      imports = [
+        (lib.modules.importApply ./service.nix {
+          inherit (pkgs) unixtools apprise;
+        })
+      ];
+      uptime-kuma.package = lib.mkDefault finalAttrs.finalPackage;
+    };
+
+    tests.uptime-kuma = nixosTests.uptime-kuma;
+  };
 
   meta = {
     description = "Fancy self-hosted monitoring tool";
@@ -48,6 +60,7 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://github.com/louislam/uptime-kuma/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      james-1701
       julienmalka
       felixsinger
     ];
diff --git a/pkgs/by-name/up/uptime-kuma/service.nix b/pkgs/by-name/up/uptime-kuma/service.nix
new file mode 100644
index 000000000000..a7244de48f10
--- /dev/null
+++ b/pkgs/by-name/up/uptime-kuma/service.nix
@@ -0,0 +1,123 @@
+# Non-module dependencies (importApply)
+{ unixtools, apprise }:
+
+# Service module
+{
+  options,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.uptime-kuma;
+
+  inherit (lib)
+    mkEnableOption
+    literalExpression
+    optionalAttrs
+    optional
+    mkOption
+    maintainers
+    types
+    getExe
+    ;
+in
+{
+  _class = "service";
+
+  options.uptime-kuma = {
+    # FIXME: Should this be `mkPackageOption` or something like redlib's `mkModularPackageOption`
+    package = mkOption {
+      description = "Package to use for uptime-kuma";
+      defaultText = "The uptime-kuma package that provided this module.";
+      type = types.package;
+    };
+
+    appriseSupport = mkEnableOption "apprise support for notifications";
+
+    settings = mkOption {
+      type = types.submodule { freeformType = with types; attrsOf str; };
+      # FIXME: This needs to be looked over by someone who has more experience with modular services
+      # Im not sure if these apply the same way as `lib.mkDefault`s do
+      # Im unsure how `config.services.uptime-kuma.settings` is supposed to be scoped here so this is what I did
+      default = {
+        DATA_DIR = "/var/lib/uptime-kuma/";
+        NODE_ENV = "production";
+        HOST = "127.0.0.1";
+        PORT = "3001";
+        UPTIME_KUMA_DB_TYPE = "sqlite";
+      };
+      example = {
+        PORT = "4000";
+        NODE_EXTRA_CA_CERTS = literalExpression "config.security.pki.caBundle";
+        UPTIME_KUMA_DB_TYPE = "mariadb";
+        UPTIME_KUMA_DB_HOSTNAME = "localhost";
+        UPTIME_KUMA_DB_NAME = "uptime-kuma";
+        UPTIME_KUMA_DB_USERNAME = "uptime-kuma";
+        UPTIME_KUMA_DB_PASSWORD = "uptime-kuma";
+      };
+      description = ''
+        Additional configuration for Uptime Kuma, see
+        <https://github.com/louislam/uptime-kuma/wiki/Environment-Variables>
+        for supported values.
+      '';
+    };
+  };
+
+  config = {
+    process.argv = [
+      (getExe cfg.package)
+    ];
+  }
+  // optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description = "Uptime Kuma";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
+      # FIXME: Not sure if the proper way is to get pkgs into scope here or move this elsewhere
+      path = [ unixtools.ping ] ++ optional cfg.appriseSupport apprise;
+      serviceConfig = {
+        Type = "simple";
+        StateDirectory = "uptime-kuma";
+        StateDirectoryMode = "750";
+        DynamicUser = true;
+        Restart = "on-failure";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # enabling it breaks execution
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = 27;
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ james-1701 ];
+}
