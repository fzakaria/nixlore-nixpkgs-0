From: "zaz" <zaz@rtljvp.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-jellyfin-exporter: init at 1.4.0
Date: Thu, 02 Apr 2026 10:25:22 +0000
Message-ID: <505977.patch.96253b4f4572@nixpkgs.nixlore.dev>
In-Reply-To: <505977@nixpkgs.nixlore.dev>
References: <505977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505977/commits/96253b4f457268641e11cfe3303c080130c6f10a
X-GitHub-Login: leafblowersama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/jellyfin.nix         | 48 +++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 18 +++++++
 .../prometheus-jellyfin-exporter/package.nix  | 54 +++++++++++++++++++
 4 files changed, 121 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix
 create mode 100644 pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 0e38fb27508f..86aac2984c85 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -76,6 +76,7 @@ let
         "imap-mailstat"
         "influxdb"
         "ipmi"
+        "jellyfin"
         "jitsi"
         "json"
         "junos-czerwonk"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix b/nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix
new file mode 100644
index 000000000000..4edf8fc74431
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix
@@ -0,0 +1,48 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.jellyfin;
+in
+{
+  port = 9708;
+  extraOpts = {
+    url = lib.mkOption {
+      type = lib.types.str;
+      default = "http://127.0.0.1";
+      description = ''
+        The full URL to Jellyfin, including port and urlbase
+      '';
+      example = "https://127.0.0.1:8906/jellyfin";
+    };
+
+    collector.activity.enable = lib.mkEnableOption "activity collector";
+
+    package = lib.mkPackageOption pkgs "prometheus-jellyfin-exporter" { };
+
+    apiKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        File containing the Jellyfin API key
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      LoadCredential = lib.optionalString (cfg.apiKeyFile != null) "apikey:${cfg.apiKeyFile}";
+      ExecStart = "${pkgs.writeShellScript "prometheus-jellyfin-exporter-wrapper" ''
+        export JELLYFIN_TOKEN="$(cat $1)"
+        export JELLYFIN_ADDRESS="${cfg.url}"
+        ${pkgs.prometheus-jellyfin-exporter}/bin/jellyfin_exporter ${
+          if cfg.collector.activity.enable then "--collector.activity" else ""
+        }
+      ''} \${CREDENTIALS_DIRECTORY}/apikey";
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 3a70bd554e1e..e5337f46da0e 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -553,6 +553,24 @@ let
         '';
       };
 
+    jellyfin =
+      { pkgs, ... }:
+      {
+        exporterConfig = {
+          enable = true;
+          apiKeyFile = pkgs.writeText "apikey" "FAKE_KEY";
+        };
+        # Jellyfin has no EASY way of spawning the service with an existing API key, so let's
+        # just check the exporter replies with something
+        exporterTest = ''
+          wait_for_unit("prometheus-jellyfin-exporter.service")
+          wait_for_open_port(9594)
+          succeed(
+            "curl -sSf http://localhost:9594/metrics | grep 'jellyfin'"
+          )
+        '';
+      };
+
     jitsi =
       { ... }:
       {
diff --git a/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix b/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix
new file mode 100644
index 000000000000..0fc13e0c8315
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  runCommand,
+  nixosTests,
+}:
+let
+  baseAttrs = rec {
+    pname = "prometheus-jellyfin-exporter";
+    version = "1.4.0";
+
+    src = fetchFromGitHub {
+      owner = "rebelcore";
+      repo = "jellyfin_exporter";
+      rev = "v${version}";
+      sha256 = "0pghbfqgapwx2zxf1pszryn3qwiwyqp744q0dskgix4r58l4d6f2";
+    };
+
+    vendorHash = "sha256-e08u10e/wNapNZSsD/fGVN9ybMHe3sW0yDIOqI8ZcYs=";
+    meta = {
+      description = "Prometheus exporter for Jellyfin";
+      homepage = "https://github.com/rebelcore/jellyfin_exporter";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ zaz ];
+      mainProgram = "jellyfin_exporter";
+    };
+  };
+  testpkg = buildGoModule (baseAttrs // { buildTestBinaries = true; });
+in
+buildGoModule (
+  baseAttrs
+  // rec {
+    # as of v1.4.0, upstream go tests don't work in the nix build sandbox, as they are actually
+    # integration tests that spawn the binary and use the network.
+    # instead of running them directly, we build them separately and run them here
+    # TODO revisit on next release if i manage to contribute more compliant upstream tests
+    doCheck = false;
+    passthru.tests = {
+      inherit (nixosTests.prometheus-exporters) jellyfin;
+      gotests =
+        runCommand "${baseAttrs.pname}-test"
+          {
+            nativeBuildInputs = [
+              testpkg
+            ];
+          }
+          ''
+            jellyfin_exporter.test > $out
+            [ "$(cat $out)" = "PASS" ] || { echo "tests failed to pass" && cat $out && exit 1; };
+          '';
+    };
+  }
+)
