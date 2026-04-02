From: "zaz" <zaz@rtljvp.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-jellyfin-exporter: init at 1.4.0
Date: Thu, 02 Apr 2026 10:38:44 +0000
Message-ID: <505978.patch.d1ca91b94edd@nixpkgs.nixlore.dev>
In-Reply-To: <505978@nixpkgs.nixlore.dev>
References: <505978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505978/commits/d1ca91b94eddd7a6855bdf01315b8ab205f2a8fd
X-GitHub-Login: leafblowersama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/jellyfin.nix         | 48 ++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 18 ++++++
 .../prometheus-jellyfin-exporter/package.nix  | 56 +++++++++++++++++++
 4 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix
 create mode 100644 pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 057839834d52..2a9a9ae98a8b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -73,6 +73,7 @@ let
         "imap-mailstat"
         "influxdb"
         "ipmi"
+        "jellyfin"
         "jitsi"
         "json"
         "junos-czerwonk"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix b/nixos/modules/services/monitoring/prometheus/exporters/jellyfin.nix
new file mode 100644
index 000000000000..e77951b5a55e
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
+  port = 9594;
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
+        ${cfg.package}/bin/jellyfin_exporter ${
+          if cfg.collector.activity.enable then "--collector.activity" else ""
+        }
+      ''} \${CREDENTIALS_DIRECTORY}/apikey";
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 6383f1b54cfd..9067bfae0590 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -571,6 +571,24 @@ let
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
index 000000000000..a912bf2bc23b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  runCommand,
+  nixosTests,
+}:
+let
+  baseAttrs = rec {
+    __structuredAttrs = true;
+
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
+  // {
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
