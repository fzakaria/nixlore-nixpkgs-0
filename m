From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/orbit: init module
Date: Fri, 29 May 2026 20:50:13 +0000
Message-ID: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
In-Reply-To: <525702@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702/commits/7e52e1b78e196ca9a562863301379282848275c4
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/monitoring/orbit.nix | 182 ++++++++++++++++++++
 nixos/tests/all-tests.nix                   |   1 +
 nixos/tests/orbit.nix                       |  47 +++++
 pkgs/by-name/fl/fleet-desktop/package.nix   |   5 +-
 pkgs/by-name/fl/fleet-orbit/package.nix     |   5 +-
 6 files changed, 239 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/monitoring/orbit.nix
 create mode 100644 nixos/tests/orbit.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de6172266d5e..308f51bd18a5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1067,6 +1067,7 @@
   ./services/monitoring/nezha.nix
   ./services/monitoring/ocsinventory-agent.nix
   ./services/monitoring/opentelemetry-collector.nix
+  ./services/monitoring/orbit.nix
   ./services/monitoring/osquery.nix
   ./services/monitoring/parsedmarc.nix
   ./services/monitoring/perses.nix
diff --git a/nixos/modules/services/monitoring/orbit.nix b/nixos/modules/services/monitoring/orbit.nix
new file mode 100644
index 000000000000..bbaa7f3a0627
--- /dev/null
+++ b/nixos/modules/services/monitoring/orbit.nix
@@ -0,0 +1,182 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.orbit;
+in
+{
+  options.services.orbit = {
+    enable = lib.mkEnableOption "Fleet Orbit agent" // {
+      description = "Enable the Fleet Orbit agent.";
+      example = lib.literalExpression ''
+        # Use an enrollment secret from a plaintext file managed outside the Nix store.
+        {
+          services.orbit = {
+            enable = true;
+            fleetUrl = "https://fleet.example.com";
+            enrollSecretPath = "/etc/fleet/enroll-secret";
+
+            desktop.enable = true;
+          };
+        }
+
+        # Use an enrollment secret from sops-nix.
+        { config, ... }:
+        {
+          sops.secrets.fleet-orbit-enroll-secret = { };
+
+          services.orbit = {
+            enable = true;
+            fleetUrl = "https://fleet.example.com";
+            enrollSecretPath = config.sops.secrets.fleet-orbit-enroll-secret.path;
+
+            desktop.enable = true;
+          };
+        }
+      '';
+    };
+
+    orbitPackage = lib.mkPackageOption pkgs "fleet-orbit" { };
+
+    osqueryPackage = lib.mkPackageOption pkgs "osquery" { };
+
+    desktop = {
+      enable = lib.mkEnableOption "Fleet Desktop tray application";
+
+      package = lib.mkPackageOption pkgs "fleet-desktop" { };
+
+      alternativeBrowserHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "fleet-browser.example.com";
+        description = ''
+          Alternative host to use for Fleet Desktop browser URLs. This can be
+          required when Fleet uses TLS client authentication.
+        '';
+      };
+    };
+
+    fleetUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://fleet.example.com";
+      description = "The base URL of the Fleet server.";
+    };
+
+    enrollSecretPath = lib.mkOption {
+      type = lib.types.path;
+      example = "/run/secrets/fleet-enroll-secret";
+      description = ''
+        Path to a file containing the enroll secret for authenticating to the Fleet server.
+        This should point to a secret outside the Nix store, for example a sops-nix or agenix
+        secret path.
+      '';
+    };
+
+    fleetCertificate = lib.mkOption {
+      type = lib.types.path;
+      default = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+      defaultText = lib.literalExpression "\"\${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt\"";
+      description = "Path to the Fleet server certificate chain.";
+    };
+
+    debug = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable debug logging.";
+    };
+
+    devMode = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Run Orbit in development mode.";
+    };
+
+    enableScripts = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable Fleet script execution.";
+    };
+
+    endUserEmail = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "user@example.com";
+      description = "End-user email to pass to Orbit.";
+    };
+
+    fleetManagedHostIdentityCertificate = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Configure Orbit to use Fleet-managed host identity certificates.
+        This requires a Fleet Enterprise Edition subscription.
+      '';
+    };
+
+    hostIdentifier = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.enum [
+          "uuid"
+          "instance"
+        ]
+      );
+      default = null;
+      example = "uuid";
+      description = "Host identifier mode to use when Orbit and osquery enroll to Fleet.";
+    };
+
+    insecure = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Disable TLS certificate verification.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.orbit = {
+      description = "Fleet Orbit agent";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      environment = lib.filterAttrs (_: value: value != null) {
+        ORBIT_FLEET_URL = cfg.fleetUrl;
+        ORBIT_ENROLL_SECRET_PATH = "%d/enroll-secret";
+        ORBIT_FLEET_CERTIFICATE = cfg.fleetCertificate;
+        ORBIT_DEBUG = lib.boolToString cfg.debug;
+        ORBIT_DEV_MODE = lib.boolToString cfg.devMode;
+        ORBIT_ENABLE_SCRIPTS = lib.boolToString cfg.enableScripts;
+        ORBIT_END_USER_EMAIL = cfg.endUserEmail;
+        ORBIT_FLEET_MANAGED_HOST_IDENTITY_CERTIFICATE = lib.boolToString cfg.fleetManagedHostIdentityCertificate;
+        ORBIT_HOST_IDENTIFIER = cfg.hostIdentifier;
+        ORBIT_INSECURE = lib.boolToString cfg.insecure;
+        ORBIT_FLEET_DESKTOP_ALTERNATIVE_BROWSER_HOST = cfg.desktop.alternativeBrowserHost;
+
+        ORBIT_DISABLE_KEYSTORE = "true";
+        ORBIT_DISABLE_UPDATES = "true";
+        ORBIT_FLEET_DESKTOP = lib.boolToString cfg.desktop.enable;
+        ORBIT_LOG_FILE = "/var/log/orbit/orbit.log";
+        ORBIT_OSQUERY_DB = "/var/lib/orbit/osquery.db";
+        ORBIT_ROOT_DIR = "/var/lib/orbit";
+        NIX_ORBIT_OSQUERYD_PATH = lib.getExe' cfg.osqueryPackage "osqueryd";
+        NIX_ORBIT_OSQUERY_LOG_PATH = "/var/log/orbit/osquery";
+        NIX_ORBIT_DESKTOP_PATH = if cfg.desktop.enable then lib.getExe cfg.desktop.package else null;
+      };
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.orbitPackage;
+        LoadCredential = [ "enroll-secret:${cfg.enrollSecretPath}" ];
+        StateDirectory = "orbit";
+        LogsDirectory = "orbit";
+        TimeoutStartSec = 0;
+        Restart = "always";
+        RestartSec = 60;
+        KillMode = "control-group";
+        KillSignal = "SIGTERM";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f892390cefd5..e77eec5f9f55 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1296,6 +1296,7 @@ in
   openvswitch = runTest ./openvswitch.nix;
   optee = runTestOn [ "aarch64-linux" ] ./optee.nix;
   orangefs = runTest ./orangefs.nix;
+  orbit = runTestOn [ "x86_64-linux" ] ./orbit.nix;
   orthanc = runTest ./orthanc.nix;
   os-prober = handleTestOn [ "x86_64-linux" ] ./os-prober.nix { };
   osquery = handleTestOn [ "x86_64-linux" ] ./osquery.nix { };
diff --git a/nixos/tests/orbit.nix b/nixos/tests/orbit.nix
new file mode 100644
index 000000000000..2c9b1cfbc7a1
--- /dev/null
+++ b/nixos/tests/orbit.nix
@@ -0,0 +1,47 @@
+{ ... }:
+
+{
+  name = "orbit";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.etc."fleet/enroll-secret".text = "test-secret";
+
+      services.orbit = {
+        enable = true;
+        orbitPackage = pkgs.writeShellApplication {
+          name = "orbit";
+          text = ''
+            test "$ORBIT_FLEET_URL" = "https://fleet.example.test"
+            test -r "$ORBIT_ENROLL_SECRET_PATH"
+            test "$(cat "$ORBIT_ENROLL_SECRET_PATH")" = "test-secret"
+            test -x "$NIX_ORBIT_OSQUERYD_PATH"
+            sleep infinity
+          '';
+        };
+        osqueryPackage = pkgs.writeShellApplication {
+          name = "osqueryd";
+          text = "echo osquery";
+        };
+        desktop = {
+          enable = true;
+          package = pkgs.writeShellApplication {
+            name = "fleet-desktop";
+            text = "echo fleet-desktop";
+          };
+          alternativeBrowserHost = "fleet-browser.example.test";
+        };
+        fleetUrl = "https://fleet.example.test";
+        enrollSecretPath = "/etc/fleet/enroll-secret";
+        debug = true;
+        enableScripts = true;
+        hostIdentifier = "uuid";
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("orbit.service")
+  '';
+}
diff --git a/pkgs/by-name/fl/fleet-desktop/package.nix b/pkgs/by-name/fl/fleet-desktop/package.nix
index 63e665ed0b52..162dc3617700 100644
--- a/pkgs/by-name/fl/fleet-desktop/package.nix
+++ b/pkgs/by-name/fl/fleet-desktop/package.nix
@@ -54,7 +54,10 @@ buildGoModule {
     changelog = "https://github.com/fleetdm/fleet/releases/tag/orbit-v${fleet-orbit.version}";
     license = lib.licenses.mit;
     mainProgram = "fleet-desktop";
-    maintainers = with lib.maintainers; [ adrielvelazquez ];
+    maintainers = with lib.maintainers; [
+      adrielvelazquez
+      faukah
+    ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
index 0404c214a29a..ac56a97c4d34 100644
--- a/pkgs/by-name/fl/fleet-orbit/package.nix
+++ b/pkgs/by-name/fl/fleet-orbit/package.nix
@@ -63,7 +63,10 @@ buildGoModule (finalAttrs: {
       }
     ];
     mainProgram = "orbit";
-    maintainers = with lib.maintainers; [ adrielvelazquez ];
+    maintainers = with lib.maintainers; [
+      adrielvelazquez
+      faukah
+    ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
