From: "skilletfun" <skilletfun.laptew.sergey@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/opdshelf: init module
Date: Sat, 05 Dec 2026 09:18:07 +0000
Message-ID: <597860.patch.2c88c1f17683@nixpkgs.nixlore.dev>
In-Reply-To: <597860@nixpkgs.nixlore.dev>
References: <597860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597860/commits/2c88c1f17683b99511ee4ae0ca750fa4932bc94a
X-GitHub-Login: skilletfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Grok 4.7
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/opdshelf.nix  | 120 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/opdshelf.nix                      |  22 ++++
 pkgs/by-name/op/opdshelf/package.nix          |  16 ++-
 6 files changed, 156 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/opdshelf.nix
 create mode 100644 nixos/tests/opdshelf.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8bcecc62dbc1..ca351fcfff24 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Opdshelf](https://github.com/DanielPereod/opdshelf), self-hosted OPDS server for an eBook library. Available as [services.opdshelf](#opt-services.opdshelf.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c93c4dda7b3f..21bf1a962e16 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1840,6 +1840,7 @@
   ./services/web-apps/omniroute.nix
   ./services/web-apps/oncall.nix
   ./services/web-apps/onlyoffice.nix
+  ./services/web-apps/opdshelf.nix
   ./services/web-apps/open-web-calendar.nix
   ./services/web-apps/opencloud.nix
   ./services/web-apps/openvscode-server.nix
diff --git a/nixos/modules/services/web-apps/opdshelf.nix b/nixos/modules/services/web-apps/opdshelf.nix
new file mode 100644
index 000000000000..b5f054fdd36d
--- /dev/null
+++ b/nixos/modules/services/web-apps/opdshelf.nix
@@ -0,0 +1,120 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.opdshelf;
+
+  environment = lib.mapAttrs (
+    _: value: if lib.isBool value then lib.boolToString value else toString value
+  ) cfg.settings;
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ skilletfun ];
+
+  options.services.opdshelf = {
+    enable = lib.mkEnableOption "opdshelf";
+
+    package = lib.mkPackageOption pkgs "opdshelf" { };
+
+    settings = lib.mkOption {
+      description = ''
+        Configuration of opdshelf.
+        See <https://github.com/DanielPereod/opdshelf#configuration> for a list of options.
+      '';
+      example = {
+        HOST = "0.0.0.0";
+        PORT = 3000;
+      };
+
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (oneOf [
+            str
+            int
+            bool
+          ]);
+
+        options = {
+          HOST = lib.mkOption {
+            type = lib.types.str;
+            description = "The host to listen on.";
+            default = "127.0.0.1";
+            example = "0.0.0.0";
+          };
+
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            description = "The port to listen on.";
+            default = 3000;
+          };
+
+          BOOKS_DIR = lib.mkOption {
+            type = lib.types.str;
+            description = "Library folder.";
+            default = "/var/lib/opdshelf";
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.opdshelf = {
+      wantedBy = [ "multi-user.target" ];
+
+      inherit environment;
+
+      serviceConfig = {
+        User = "opdshelf";
+        Group = "opdshelf";
+        DynamicUser = true;
+        StateDirectory = "opdshelf";
+        StateDirectoryMode = "0700";
+
+        ExecStart = lib.getExe cfg.package;
+
+        # hardening
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = [ "" ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        ReadWritePaths = [ cfg.settings.BOOKS_DIR ];
+        RemoveIPC = true;
+        RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SocketBindAllow = "tcp:${toString cfg.settings.PORT}";
+        SocketBindDeny = "any";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8c2e35667342..0a02ac46af02 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1385,6 +1385,7 @@ in
   omnom = runTest ./omnom;
   oncall = runTest ./web-apps/oncall.nix;
   onlyoffice = runTest ./onlyoffice.nix;
+  opdshelf = runTest ./opdshelf.nix;
   open-web-calendar = runTest ./web-apps/open-web-calendar.nix;
   open-webui = runTest ./open-webui.nix;
   openafs = runTest ./openafs.nix;
diff --git a/nixos/tests/opdshelf.nix b/nixos/tests/opdshelf.nix
new file mode 100644
index 000000000000..8b733d8198a4
--- /dev/null
+++ b/nixos/tests/opdshelf.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+
+{
+  name = "opdshelf";
+  meta.maintainers = with lib.maintainers; [ skilletfun ];
+
+  nodes.machine.services.opdshelf.enable = true;
+
+  testScript = ''
+    from xml.etree import ElementTree as ET
+
+    machine.wait_for_unit("opdshelf.service")
+    machine.wait_for_open_port(3000)
+
+    response = machine.succeed("curl --fail http://localhost:3000/").strip()
+    root = ET.fromstring(response)
+    title_el = root.find("{http://www.w3.org/2005/Atom}title")
+    assert title_el is not None, "Title element not found"
+    title = title_el.text
+    assert title == "OPDShelf", f"Title is '{title}', but expected 'OPDShelf'"
+  '';
+}
diff --git a/pkgs/by-name/op/opdshelf/package.nix b/pkgs/by-name/op/opdshelf/package.nix
index f4bf7d6960ea..3f03b284fd5e 100644
--- a/pkgs/by-name/op/opdshelf/package.nix
+++ b/pkgs/by-name/op/opdshelf/package.nix
@@ -7,6 +7,7 @@
   poppler-utils,
   libarchive,
   tzdata,
+  nixosTests,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -57,12 +58,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version=branch"
-      "--subpackage"
-      "opdshelf-front"
-    ];
+  passthru = {
+    tests = { inherit (nixosTests) opdshelf; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--subpackage"
+        "opdshelf-front"
+      ];
+    };
   };
 
   meta = {
