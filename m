From: "Ivan Zatevakhin" <zatevaxin.ivan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otelite: init at 0.1.153
Date: Sat, 29 Aug 2026 16:31:11 +0000
Message-ID: <557742.patch.d372c0085444@nixpkgs.nixlore.dev>
In-Reply-To: <557742@nixpkgs.nixlore.dev>
References: <557742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557742/commits/d372c00854444c1013c9e148c753481ee14ae474
X-GitHub-Login: zatevakhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: QueryMT (codex/gpt-5.6-sol)
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/monitoring/otelite.nix | 112 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/otelite.nix                       |  25 ++++
 pkgs/by-name/ot/otelite/package.nix           |  88 ++++++++++++++
 5 files changed, 227 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/otelite.nix
 create mode 100644 nixos/tests/otelite.nix
 create mode 100644 pkgs/by-name/ot/otelite/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..28763150aa38 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1090,6 +1090,7 @@
   ./services/monitoring/opentelemetry-collector.nix
   ./services/monitoring/orbit.nix
   ./services/monitoring/osquery.nix
+  ./services/monitoring/otelite.nix
   ./services/monitoring/parsedmarc.nix
   ./services/monitoring/perses.nix
   ./services/monitoring/pgscv.nix
diff --git a/nixos/modules/services/monitoring/otelite.nix b/nixos/modules/services/monitoring/otelite.nix
new file mode 100644
index 000000000000..e439d7ad39d4
--- /dev/null
+++ b/nixos/modules/services/monitoring/otelite.nix
@@ -0,0 +1,112 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.otelite;
+in
+{
+  meta.maintainers = [ lib.maintainers.zatevakhin ];
+
+  options.services.otelite = {
+    enable = lib.mkEnableOption "Otelite OpenTelemetry receiver and dashboard";
+
+    package = lib.mkPackageOption pkgs "otelite" { };
+
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = "Address on which the dashboard, API, and OTLP receivers listen.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "Port on which the dashboard and API listen.";
+    };
+
+    otlpGrpcPort = lib.mkOption {
+      type = lib.types.port;
+      default = 4317;
+      description = "Port on which the OTLP gRPC receiver listens.";
+    };
+
+    otlpHttpPort = lib.mkOption {
+      type = lib.types.port;
+      default = 4318;
+      description = "Port on which the OTLP HTTP receiver listens.";
+    };
+
+    retentionDays = lib.mkOption {
+      type = lib.types.ints.between 0 365;
+      default = 90;
+      description = ''
+        Number of days to retain telemetry data. Set to 0 to disable automatic purging and retain
+        data indefinitely.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open the dashboard and OTLP receiver ports in the firewall.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.port != cfg.otlpGrpcPort
+          && cfg.port != cfg.otlpHttpPort
+          && cfg.otlpGrpcPort != cfg.otlpHttpPort;
+        message = "services.otelite ports must be distinct";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+      cfg.port
+      cfg.otlpGrpcPort
+      cfg.otlpHttpPort
+    ];
+
+    systemd.services.otelite = {
+      description = "Otelite OpenTelemetry receiver and dashboard";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        HOME = "/var/lib/otelite";
+        OTELITE_OTLP_GRPC_PORT = toString cfg.otlpGrpcPort;
+        OTELITE_OTLP_HTTP_PORT = toString cfg.otlpHttpPort;
+        OTELITE_RETENTION_DAYS = toString cfg.retentionDays;
+      };
+
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe cfg.package)
+          "serve"
+          "--addr"
+          "${cfg.address}:${toString cfg.port}"
+          "--storage-path"
+          "/var/lib/otelite"
+        ];
+        DynamicUser = true;
+        StateDirectory = "otelite";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = "/var/lib/otelite";
+        UMask = "0027";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9f9c1e2703cc..7dc3fac270a6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1428,6 +1428,7 @@ in
   os-prober = handleTestOn [ "x86_64-linux" ] ./os-prober.nix { };
   osquery = handleTestOn [ "x86_64-linux" ] ./osquery.nix { };
   osrm-backend = runTest ./osrm-backend.nix;
+  otelite = runTest ./otelite.nix;
   outline = runTest ./outline.nix;
   overlayfs = runTest ./overlayfs.nix;
   owi = runTest ./owi.nix;
diff --git a/nixos/tests/otelite.nix b/nixos/tests/otelite.nix
new file mode 100644
index 000000000000..62551be315bb
--- /dev/null
+++ b/nixos/tests/otelite.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+
+{
+  name = "otelite";
+  meta.maintainers = [ lib.maintainers.zatevakhin ];
+
+  nodes.machine.services.otelite = {
+    enable = true;
+    otlpGrpcPort = 14317;
+    otlpHttpPort = 14318;
+    retentionDays = 30;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("otelite.service")
+    machine.wait_for_open_port(3000)
+    machine.wait_for_open_port(14317)
+    machine.wait_for_open_port(14318)
+    machine.succeed("curl --fail http://localhost:3000/api/health | grep -F '\"otlp_grpc_port\":14317'")
+    machine.succeed("curl --fail http://localhost:3000/api/health | grep -F '\"otlp_http_port\":14318'")
+    machine.succeed("curl --fail http://localhost:14318/health")
+    machine.succeed("systemctl show --property=Environment --value otelite.service | grep -F 'OTELITE_RETENTION_DAYS=30'")
+    machine.succeed("test $(stat -Lc %a /var/lib/otelite) = 750")
+  '';
+}
diff --git a/pkgs/by-name/ot/otelite/package.nix b/pkgs/by-name/ot/otelite/package.nix
new file mode 100644
index 000000000000..1b7750dad091
--- /dev/null
+++ b/pkgs/by-name/ot/otelite/package.nix
@@ -0,0 +1,88 @@
+{
+  darwin,
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  lsof,
+  nixosTests,
+  openssl,
+  pkg-config,
+  procps,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "otelite";
+  version = "0.1.153";
+
+  src = fetchFromGitHub {
+    owner = "planetf1";
+    repo = "otelite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0p3qyR2P9iIvteo+bUGFqJ78al4bwDGGIoqk9OzDyjo=";
+  };
+
+  cargoHash = "sha256-xcp81lBwffnSY5yM+xAb0hH/M21klDVKlHMB2Oz5HZE=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  # Upstream service-discovery tests use lsof and ps to inspect running processes.
+  nativeCheckInputs = [
+    lsof
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ procps ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.ps ];
+
+  cargoBuildFlags = [
+    "-p"
+    "otelite"
+    "--bin"
+    "otelite"
+  ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # These tests require launchctl, which is unavailable in the Darwin sandbox.
+    "--skip=test_discovery_finds_serve_without_pid_file"
+    "--skip=test_status_recovers_from_corrupt_pid_file"
+  ];
+
+  swaggerUi = fetchurl {
+    url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.17.12.zip";
+    hash = "sha256-HK4z/JI+1yq8BTBJveYXv9bpN/sXru7bn/8g5mf2B/I=";
+  };
+
+  preBuild = ''
+    install -m 0644 ${finalAttrs.swaggerUi} "$TMPDIR/swagger-ui.zip"
+    export SWAGGER_UI_DOWNLOAD_URL="file:$TMPDIR/swagger-ui.zip"
+  '';
+
+  preCheck = ''
+    install -m 0644 ${finalAttrs.swaggerUi} "$TMPDIR/swagger-ui.zip"
+    export SWAGGER_UI_DOWNLOAD_URL="file:$TMPDIR/swagger-ui.zip"
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/otelite" --help
+    "$out/bin/otelite" --version
+    runHook postInstallCheck
+  '';
+
+  passthru.tests.nixos = nixosTests.otelite;
+
+  meta = {
+    description = "Lightweight OpenTelemetry receiver and dashboard for local development";
+    homepage = "https://github.com/planetf1/otelite";
+    changelog = "https://github.com/planetf1/otelite/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zatevakhin ];
+    mainProgram = "otelite";
+  };
+})
