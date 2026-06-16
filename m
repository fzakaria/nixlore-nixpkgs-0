From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/bouncarr: init
Date: Tue, 16 Jun 2026 08:05:08 +0000
Message-ID: <532226.patch.746ce31c776f@nixpkgs.nixlore.dev>
In-Reply-To: <532226@nixpkgs.nixlore.dev>
References: <532226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532226/commits/746ce31c776f146bde28e82a8a7148357a5c4e39
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/bouncarr.nix      | 159 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/bouncarr.nix                      |  56 ++++++
 pkgs/by-name/bo/bouncarr/package.nix          |   5 +
 6 files changed, 224 insertions(+)
 create mode 100644 nixos/modules/services/misc/bouncarr.nix
 create mode 100644 nixos/tests/bouncarr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01507338ec5f..67a4dfb6324c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -36,6 +36,8 @@
 
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
 
+- [Bouncarr](https://github.com/teknostom/bouncarr), an authentication proxy that puts the *arr stack (Sonarr, Radarr, Lidarr, ...) behind Jellyfin's single sign-on. Available as [services.bouncarr](#opt-services.bouncarr.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c360229753f..9014498ee6de 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -839,6 +839,7 @@
   ./services/misc/bees.nix
   ./services/misc/bepasty.nix
   ./services/misc/blenderfarm.nix
+  ./services/misc/bouncarr.nix
   ./services/misc/calibre-server.nix
   ./services/misc/canto-daemon.nix
   ./services/misc/castsponsorskip.nix
diff --git a/nixos/modules/services/misc/bouncarr.nix b/nixos/modules/services/misc/bouncarr.nix
new file mode 100644
index 000000000000..26eae3f8e6ed
--- /dev/null
+++ b/nixos/modules/services/misc/bouncarr.nix
@@ -0,0 +1,159 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.bouncarr;
+  format = pkgs.formats.yaml { };
+  stateDir = "/var/lib/bouncarr";
+  # Bouncarr only reads config.yaml from its working directory
+  configPath = "${stateDir}/config.yaml";
+  secretsReplacement = utils.genJqSecretsReplacement {
+    loadCredential = true;
+  } cfg.settings configPath;
+  port = lib.attrByPath [ "server" "port" ] 3000 cfg.settings;
+in
+{
+  options.services.bouncarr = {
+    enable = lib.mkEnableOption "bouncarr";
+
+    package = lib.mkPackageOption pkgs "bouncarr" { };
+
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          jellyfin = {
+            url = "http://localhost:8096";
+            api_key._secret = "/run/secrets/bouncarr-jellyfin-api-key";
+          };
+          arr_apps = [
+            {
+              name = "sonarr";
+              url = "http://localhost:8989";
+            }
+            {
+              name = "radarr";
+              url = "http://localhost:7878";
+            }
+          ];
+          server.port = 3000;
+          security.secure_cookies = true;
+        }
+      '';
+      description = ''
+        Configuration for bouncarr. See the
+        [example configuration](https://github.com/teknostom/bouncarr/blob/master/config.example.yaml)
+        for available options. Secret values can be loaded from files using
+        `._secret = "/path/to/secret";`.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/bouncarr.env";
+      description = "Environment file as defined in {manpage}`systemd.exec(5)`.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the specified port.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "bouncarr";
+      description = "User account under which Bouncarr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "bouncarr";
+      description = "Group under which Bouncarr runs.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users = lib.mkIf (cfg.user == "bouncarr") {
+      bouncarr = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = stateDir;
+        description = "Bouncarr service user";
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "bouncarr") {
+      bouncarr = { };
+    };
+
+    systemd.services.bouncarr = {
+      description = "Authentication proxy for the *arr stack using Jellyfin SSO";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = secretsReplacement.script;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "bouncarr";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = stateDir;
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        RestartSec = 5;
+        LoadCredential = secretsReplacement.credentials;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+        RemoveIPC = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ port ];
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.anish ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2a92d910a25a..e533b209e0eb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -305,6 +305,7 @@ in
   bootspec = handleTestOn [ "x86_64-linux" ] ./bootspec.nix { };
   borgbackup = runTest ./borgbackup.nix;
   borgmatic = runTest ./borgmatic.nix;
+  bouncarr = runTest ./bouncarr.nix;
   bpf = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bpf.nix;
   bpftune = runTest ./bpftune.nix;
   breitbandmessung = runTest ./breitbandmessung.nix;
diff --git a/nixos/tests/bouncarr.nix b/nixos/tests/bouncarr.nix
new file mode 100644
index 000000000000..d4041eb3bc40
--- /dev/null
+++ b/nixos/tests/bouncarr.nix
@@ -0,0 +1,56 @@
+{ lib, ... }:
+{
+  name = "bouncarr";
+
+  meta.maintainers = [ lib.maintainers.anish ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.bouncarr = {
+        enable = true;
+        settings = {
+          jellyfin = {
+            url = "http://127.0.0.1:8096";
+            api_key._secret = "/etc/bouncarr-jellyfin-api-key";
+          };
+          arr_apps = [
+            {
+              name = "sonarr";
+              url = "http://127.0.0.1:8989";
+            }
+          ];
+          server = {
+            host = "127.0.0.1";
+            port = 3000;
+          };
+        };
+        # Exercise the environmentFile code path.
+        environmentFile = "/etc/bouncarr.env";
+      };
+
+      environment.etc."bouncarr-jellyfin-api-key".text = "test-api-key";
+      environment.etc."bouncarr.env".text = "JWT_SECRET=test-jwt-secret";
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("bouncarr.service")
+    machine.wait_for_open_port(3000)
+
+    # Health endpoint confirms config.yaml loaded and the service is serving.
+    machine.succeed(
+        "curl -sf http://127.0.0.1:3000/health | grep -q '\"status\":\"ok\"'"
+    )
+
+    # Protected *arr routes reject requests without a valid token.
+    status = machine.succeed(
+        "curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:3000/sonarr"
+    ).strip()
+    assert status == "401", f"expected 401 for unauthenticated /sonarr, got {status}"
+
+    # The Jellyfin API key secret must be substituted into config.yaml.
+    machine.succeed("grep -q test-api-key /var/lib/bouncarr/config.yaml")
+  '';
+}
diff --git a/pkgs/by-name/bo/bouncarr/package.nix b/pkgs/by-name/bo/bouncarr/package.nix
index 0a60210b3900..3901e16ae0af 100644
--- a/pkgs/by-name/bo/bouncarr/package.nix
+++ b/pkgs/by-name/bo/bouncarr/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,6 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  passthru.tests = {
+    inherit (nixosTests) bouncarr;
+  };
+
   meta = {
     description = "Authentication proxy for the *arr stack using Jellyfin SSO";
     homepage = "https://github.com/teknostom/bouncarr";
