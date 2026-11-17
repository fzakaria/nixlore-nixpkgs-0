From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2026-11-03 -> 0-unstable-2026-11-17
Date: Tue, 17 Nov 2026 10:30:02 +0000
Message-ID: <589449.patch.ee088b31f3d6@nixpkgs.nixlore.dev>
In-Reply-To: <589449@nixpkgs.nixlore.dev>
References: <589449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589449/commits/ee088b31f3d68998bd22b6d2d1b7427533db90a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/12053f31df077f9d1bbcb2c5907aaf2b69b52ff2...c7eee7d7635df188c4e6640b38036ce127457109
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../continuous-integration/hydra/builder.nix  |  17 ++-
 .../continuous-integration/hydra/default.nix  |  75 ++++++++++---
 .../continuous-integration/hydra/otel.nix     | 106 ++++++++++++++++++
 pkgs/by-name/hy/hydra-ad-hoc/package.nix      |   2 +-
 pkgs/by-name/hy/hydra-builder/package.nix     |   2 +-
 pkgs/by-name/hy/hydra-evaluator/package.nix   |   2 +-
 .../by-name/hy/hydra-queue-runner/package.nix |   2 +-
 pkgs/by-name/hy/hydra-ws/package.nix          |   7 +-
 pkgs/by-name/hy/hydra/package.nix             |   6 +-
 10 files changed, 196 insertions(+), 25 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/hydra/otel.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c92f6be653e0..bb572816764b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -568,6 +568,8 @@
   - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
   - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via `services.hydra.queueRunner.settings`, [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and `services.hydra.ws.settings` respectively, instead of `hydra.conf`.
   - The experimental `hydra-ad-hoc` service, which presents Hydra as a Nix daemon so that clients can submit builds directly, can be enabled with [services.hydra.adHoc.enable](#opt-services.hydra.adHoc.enable).
+  - The queue runner, the builder and `hydra-ad-hoc` can export OpenTelemetry traces, see [services.hydra.queueRunner.otel.enable](#opt-services.hydra.queueRunner.otel.enable), [services.hydra-builder.otel.enable](#opt-services.hydra-builder.otel.enable) and [services.hydra.adHoc.otel.enable](#opt-services.hydra.adHoc.otel.enable).
+  - [services.hydra.tracker](#opt-services.hydra.tracker) is now written to `hydra.conf`. It previously had no effect, since Hydra stopped reading `HYDRA_TRACKER` in 2022.
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
diff --git a/nixos/modules/services/continuous-integration/hydra/builder.nix b/nixos/modules/services/continuous-integration/hydra/builder.nix
index 288b93e1d623..3c146603117c 100644
--- a/nixos/modules/services/continuous-integration/hydra/builder.nix
+++ b/nixos/modules/services/continuous-integration/hydra/builder.nix
@@ -10,12 +10,24 @@ let
   user = "hydra-builder";
 
   format = pkgs.formats.toml { };
+
+  otel = import ./otel.nix { inherit lib; };
 in
 {
   options.services.hydra-builder = {
     enable = lib.mkEnableOption "the Hydra build agent, which connects to the queue runner over gRPC and executes builds";
 
-    package = lib.mkPackageOption pkgs "hydra-builder" { };
+    package = otel.mkPackageOption {
+      inherit pkgs;
+      name = "hydra-builder";
+      otelCfg = cfg.otel;
+      otelPath = "services.hydra-builder.otel";
+    };
+
+    otel = otel.mkOtelOption {
+      component = "the builder";
+      binary = "hydra-builder";
+    };
 
     queueRunnerAddr = lib.mkOption {
       type = lib.types.singleLineStr;
@@ -206,7 +218,8 @@ in
         RUST_BACKTRACE = "1";
         # nix-store wants $HOME for its cache dir.
         HOME = "/run/hydra-builder";
-      };
+      }
+      // otel.otelEnv cfg.otel;
 
       path = [ config.nix.package ];
 
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 4d69118d0c3c..556fc548b0ec 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -11,6 +11,8 @@ let
 
   toml = pkgs.formats.toml { };
 
+  otel = import ./otel.nix { inherit lib; };
+
   baseDir = "/var/lib/hydra";
 
   hydraConf = pkgs.writeScript "hydra.conf" cfg.extraConfig;
@@ -45,7 +47,6 @@ let
   serverEnv =
     env
     // {
-      HYDRA_TRACKER = cfg.tracker;
       XDG_CACHE_HOME = "${baseDir}/www/.cache";
       COLUMNS = "80";
       PGPASSFILE = "${baseDir}/pgpass-www"; # grrr
@@ -241,7 +242,17 @@ in
           '';
         };
 
-        package = lib.mkPackageOption pkgs "hydra-ad-hoc" { };
+        package = otel.mkPackageOption {
+          inherit pkgs;
+          name = "hydra-ad-hoc";
+          otelCfg = cfg.adHoc.otel;
+          otelPath = "services.hydra.adHoc.otel";
+        };
+
+        otel = otel.mkOtelOption {
+          component = "hydra-ad-hoc";
+          binary = "hydra-ad-hoc";
+        };
 
         socketPath = lib.mkOption {
           type = lib.types.path;
@@ -428,7 +439,17 @@ in
       };
 
       queueRunner = {
-        package = lib.mkPackageOption pkgs "hydra-queue-runner" { };
+        package = otel.mkPackageOption {
+          inherit pkgs;
+          name = "hydra-queue-runner";
+          otelCfg = queueRunnerCfg.otel;
+          otelPath = "services.hydra.queueRunner.otel";
+        };
+
+        otel = otel.mkOtelOption {
+          component = "the queue runner";
+          binary = "hydra-queue-runner";
+        };
 
         settings = lib.mkOption {
           description = ''
@@ -833,6 +854,11 @@ in
       gc_roots_dir = ${cfg.gcRootsDir}
       use-substitutes = ${if cfg.useSubstitutes then "1" else "0"}
       queue_runner_endpoint = http://${queueRunnerCfg.rest.address}:${toString queueRunnerCfg.rest.port}
+      ${lib.optionalString (cfg.tracker != "") ''
+        tracker = <<TRACKER
+        ${cfg.tracker}
+        TRACKER
+      ''}
     '';
 
     environment.systemPackages = [ hydra-package ];
@@ -977,7 +1003,8 @@ in
       }
       // lib.optionalAttrs (queueRunnerCfg.awsCredentialsFile != null) {
         AWS_SHARED_CREDENTIALS_FILE = queueRunnerCfg.awsCredentialsFile;
-      };
+      }
+      // otel.otelEnv queueRunnerCfg.otel;
 
       serviceConfig = {
         Type = "notify";
@@ -1174,7 +1201,10 @@ in
       # The daemon cannot reload its configuration.
       restartTriggers = [ config.environment.etc."hydra/ad-hoc.toml".source ];
 
-      environment.RUST_BACKTRACE = "1";
+      environment = {
+        RUST_BACKTRACE = "1";
+      }
+      // otel.otelEnv cfg.adHoc.otel;
 
       serviceConfig = {
         Type = "notify";
@@ -1345,18 +1375,33 @@ in
       };
     };
 
-    # If there is less than a certain amount of free disk space, stop
-    # the queue/evaluator to prevent builds from failing or aborting.
+    # If there is less than a certain amount of free disk space, stop the
+    # queue runner/evaluator to prevent builds from failing or aborting.
+    # A tag file records this, so that the service is started again once
+    # there is 10 GiB more than the threshold.
     systemd.services.hydra-check-space = {
       script = ''
-        if [ $(($(stat -f -c '%a' /nix/store) * $(stat -f -c '%S' /nix/store))) -lt $((${toString cfg.minimumDiskFree} * 1024**3)) ]; then
-            echo "stopping Hydra queue runner due to lack of free space..."
-            systemctl stop hydra-queue-runner
-        fi
-        if [ $(($(stat -f -c '%a' /nix/store) * $(stat -f -c '%S' /nix/store))) -lt $((${toString cfg.minimumDiskFreeEvaluator} * 1024**3)) ]; then
-            echo "stopping Hydra evaluator due to lack of free space..."
-            systemctl stop hydra-evaluator
-        fi
+        spaceleft=$(($(stat -f -c '%a' /nix/store) * $(stat -f -c '%S' /nix/store)))
+        spacestopstart() {
+          service=$1
+          minFreeGB=$2
+          if [ $spaceleft -lt $(($minFreeGB * 1024**3)) ]; then
+            if [ "$(systemctl is-active $service)" == active ]; then
+              echo "stopping $service due to lack of free space..."
+              systemctl stop $service
+              date > ${baseDir}/.$service-stopped-minspace
+            fi
+          else
+            if [ $spaceleft -gt $((($minFreeGB + 10) * 1024**3)) -a \
+                 -r ${baseDir}/.$service-stopped-minspace ]; then
+              rm ${baseDir}/.$service-stopped-minspace
+              echo "restarting $service due to newly available free space..."
+              systemctl start $service
+            fi
+          fi
+        }
+        spacestopstart hydra-queue-runner ${toString cfg.minimumDiskFree}
+        spacestopstart hydra-evaluator ${toString cfg.minimumDiskFreeEvaluator}
       '';
       startAt = "*:0/5";
       serviceConfig.Slice = "system-hydra.slice";
diff --git a/nixos/modules/services/continuous-integration/hydra/otel.nix b/nixos/modules/services/continuous-integration/hydra/otel.nix
new file mode 100644
index 000000000000..cd27526ef14c
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/hydra/otel.nix
@@ -0,0 +1,106 @@
+# OpenTelemetry (OTLP) options shared by the Hydra services built with the
+# `otel` cargo feature.
+# Synced with https://github.com/NixOS/hydra/blob/master/nixos-modules/otel.nix
+{ lib }:
+
+{
+  # `component` names the service in option descriptions; `binary` is what the
+  # collector sees when `serviceName` is left unset.
+  mkOtelOption =
+    { component, binary }:
+    lib.mkOption {
+      description = "OpenTelemetry (OTLP) tracing options for ${component}.";
+      default = { };
+      type = lib.types.submodule {
+        options = {
+          enable = lib.mkEnableOption ''
+            OpenTelemetry tracing. This builds ${component} with the `otel`
+            cargo feature and exports spans via OTLP/gRPC, configured through
+            the standard `OTEL_*` environment variables
+          '';
+
+          endpoint = lib.mkOption {
+            type = lib.types.nullOr lib.types.singleLineStr;
+            default = null;
+            example = "http://127.0.0.1:4317";
+            description = ''
+              OTLP collector endpoint (`OTEL_EXPORTER_OTLP_ENDPOINT`). The
+              exporter uses gRPC, so point it at the gRPC port (typically 4317).
+            '';
+          };
+
+          protocol = lib.mkOption {
+            type = lib.types.nullOr (
+              lib.types.enum [
+                "grpc"
+                "http/protobuf"
+                "http/json"
+              ]
+            );
+            default = null;
+            description = "OTLP protocol (`OTEL_EXPORTER_OTLP_PROTOCOL`).";
+          };
+
+          headers = lib.mkOption {
+            type = lib.types.nullOr lib.types.singleLineStr;
+            default = null;
+            example = "authorization=Bearer token";
+            description = ''
+              Headers sent to the collector (`OTEL_EXPORTER_OTLP_HEADERS`). They
+              end up in the world-readable systemd unit, so do not put secrets
+              here.
+            '';
+          };
+
+          serviceName = lib.mkOption {
+            type = lib.types.nullOr lib.types.singleLineStr;
+            default = null;
+            description = ''
+              Service name reported to the collector (`OTEL_SERVICE_NAME`).
+              Defaults to the binary name (`${binary}`).
+            '';
+          };
+
+          extraEnv = lib.mkOption {
+            type = lib.types.attrsOf lib.types.singleLineStr;
+            default = { };
+            example = {
+              OTEL_TRACES_SAMPLER = "parentbased_traceidratio";
+              OTEL_TRACES_SAMPLER_ARG = "0.1";
+            };
+            description = "Additional `OTEL_*` environment variables not exposed as dedicated options.";
+          };
+        };
+      };
+    };
+
+  # Package option whose default is built with the `otel` feature when tracing
+  # is enabled.
+  mkPackageOption =
+    {
+      pkgs,
+      name,
+      otelCfg,
+      otelPath,
+    }:
+    lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.${name}.override { withOtel = otelCfg.enable; };
+      defaultText = lib.literalExpression "pkgs.${name}.override { withOtel = config.${otelPath}.enable; }";
+      description = "The `${name}` package to use.";
+    };
+
+  # The `OTEL_*` environment of a service. Empty when tracing is off, so it can
+  # be merged unconditionally.
+  otelEnv =
+    otel:
+    lib.optionalAttrs otel.enable (
+      lib.filterAttrs (_: v: v != null) {
+        OTEL_EXPORTER_OTLP_ENDPOINT = otel.endpoint;
+        OTEL_EXPORTER_OTLP_PROTOCOL = otel.protocol;
+        OTEL_EXPORTER_OTLP_HEADERS = otel.headers;
+        OTEL_SERVICE_NAME = otel.serviceName;
+      }
+      // otel.extraEnv
+    );
+}
diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
index 69f7a541be7c..5e172c536ef6 100644
--- a/pkgs/by-name/hy/hydra-ad-hoc/package.nix
+++ b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-kKQTbnivtC/YzvIHj408b2lZlj4eEUKdMBcdocnXsS0=";
+  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index 256038503c8b..b684e2de31af 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-kKQTbnivtC/YzvIHj408b2lZlj4eEUKdMBcdocnXsS0=";
+  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
index b01760205dd5..107620bd07ae 100644
--- a/pkgs/by-name/hy/hydra-evaluator/package.nix
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-kKQTbnivtC/YzvIHj408b2lZlj4eEUKdMBcdocnXsS0=";
+  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-queue-runner/package.nix b/pkgs/by-name/hy/hydra-queue-runner/package.nix
index 760d617fc224..29a828f64f4e 100644
--- a/pkgs/by-name/hy/hydra-queue-runner/package.nix
+++ b/pkgs/by-name/hy/hydra-queue-runner/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-kKQTbnivtC/YzvIHj408b2lZlj4eEUKdMBcdocnXsS0=";
+  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-ws/package.nix b/pkgs/by-name/hy/hydra-ws/package.nix
index aa3c8f56d7f7..d0c32ea871c9 100644
--- a/pkgs/by-name/hy/hydra-ws/package.nix
+++ b/pkgs/by-name/hy/hydra-ws/package.nix
@@ -7,19 +7,24 @@
   rust-jemalloc-sys,
   aws-lc,
   nixosTests,
+  withOtel ? false,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hydra-ws";
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-kKQTbnivtC/YzvIHj408b2lZlj4eEUKdMBcdocnXsS0=";
+  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
 
   cargoBuildFlags = [
     "--package"
     "hydra-ws"
   ];
 
+  buildFeatures = lib.optionals withOtel [
+    "otel"
+  ];
+
   nativeBuildInputs = [
     pkg-config
     protobuf
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 023355466007..097e46f15e59 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -45,13 +45,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-11-03";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "12053f31df077f9d1bbcb2c5907aaf2b69b52ff2";
-    hash = "sha256-eAb1+rQFFxrtQwrghAFV0DISMh0rRQZ40at2ohAk4Gc=";
+    rev = "c7eee7d7635df188c4e6640b38036ce127457109";
+    hash = "sha256-8UBNpDE2Y1//nePVSESxKIX52wsiWKyAsGJxPAcTtxg=";
   };
 
   nix-perl = callPackage ./nix-perl.nix {
