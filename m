From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-podman-exporter: init at 2.0.0
Date: Sun, 05 Apr 2026 23:01:39 +0000
Message-ID: <507097.patch.d70e8bc28afa@nixpkgs.nixlore.dev>
In-Reply-To: <507097@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097/commits/d70e8bc28afa8563d6112aa1129eca0a8466c55b
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |   2 +
 .../monitoring/prometheus/exporters.nix       |   1 +
 .../prometheus/exporters/podman.nix           | 182 ++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          |  17 ++
 .../pr/prometheus-podman-exporter/package.nix |  64 ++++++
 5 files changed, 266 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/podman.nix
 create mode 100644 pkgs/by-name/pr/prometheus-podman-exporter/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b9a8378c0617..55484054df6a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -407,6 +407,8 @@
 - Swift has been upgraded to Swift 6.3.3 from Swift 5.10.1.
   The Swift packaging has been rewritten.
 
+- Added the `prometheus-podman-exporter` package and an accompanying `prometheus.exporters.podman` service.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 60322a3f6b70..b52686d0916d 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -107,6 +107,7 @@ let
         "pihole"
         "ping"
         "postfix"
+        "podman"
         "postgres"
         "process"
         "pve"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
new file mode 100644
index 000000000000..c661075d98ee
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
@@ -0,0 +1,182 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.podman;
+  boolFlag = name: value: lib.optional (value == true) name;
+  inherit (lib)
+    mkOption
+    types
+    ;
+
+  args = [
+    "--web.listen-address"
+    "${cfg.listenAddress}:${toString cfg.port}"
+  ]
+  ++ lib.optionals (cfg.collector.cacheDuration != null) [
+    "--collector.cache-duration"
+    (toString cfg.collector.cacheDuration)
+  ]
+  ++ lib.optionals (cfg.collector.containerStatsTimeout != null) [
+    "--collector.container-stats-timeout"
+    (toString cfg.collector.containerStatsTimeout)
+  ]
+  ++ lib.optionals (cfg.web.maxRequests != null) [
+    "--web.max-requests"
+    (toString cfg.web.maxRequests)
+  ]
+  ++ lib.optionals (cfg.web.telemetryPath != null) [
+    "--web.telemetry-path"
+    cfg.web.telemetryPath
+  ]
+  ++ boolFlag "--collector.enable-all" cfg.collector.enableAll
+  ++ boolFlag "--collector.enhance-metrics" cfg.collector.enhanceMetrics
+  ++ boolFlag "--collector.image" cfg.collector.image
+  ++ boolFlag "--collector.network" cfg.collector.network
+  ++ boolFlag "--collector.pod" cfg.collector.pod
+  ++ boolFlag "--collector.store-labels" cfg.collector.storeLabels
+  ++ boolFlag "--collector.system" cfg.collector.system
+  ++ boolFlag "--collector.volume" cfg.collector.volume
+  ++ boolFlag "--debug" cfg.debug
+  ++ boolFlag "--web.disable-exporter-metrics" cfg.web.disableExporterMetrics
+  ++ lib.optionals (cfg.collector.whitelistedLabels != null) [
+    "--collector.whitelisted-labels"
+    cfg.collector.whitelistedLabels
+  ]
+  ++ lib.optionals (cfg.web.configFile != null) [
+    "--web.config.file"
+    (toString cfg.web.configFile)
+  ];
+in
+{
+  port = 9156;
+  extraOpts = {
+    package = lib.mkPackageOption pkgs "prometheus-podman-exporter" { };
+
+    podmanSocket = mkOption {
+      type = types.str;
+      default = "unix:///var/run/podman/podman.sock";
+      description = "path to podman UNIX or network socket for connection";
+    };
+
+    collector = {
+      cacheDuration = mkOption {
+        type = types.nullOr types.ints.positive;
+        default = null;
+        description = "Duration (seconds) to retrieve container, size and refresh the cache";
+      };
+      containerStatsTimeout = mkOption {
+        type = types.nullOr types.ints.positive;
+        default = null;
+        description = "Timeout for collecting container statistics in seconds";
+      };
+      enableAll = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable all collectors by default";
+      };
+      enhanceMetrics = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enhance all metrics with the same field as their podman_<...>_info metrics";
+      };
+      image = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enable image collector";
+      };
+      network = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enable network collector";
+      };
+      pod = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enable pod collector";
+      };
+      storeLabels = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Convert pod/container/image labels to labels on prometheus metrics";
+      };
+      system = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enable system collector";
+      };
+      volume = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enable volume collector";
+      };
+      whitelistedLabels = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Comma separated list of pod/container/image labels to be converted";
+      };
+    };
+
+    debug = lib.mkOption {
+      type = types.nullOr types.bool;
+      default = null;
+      description = "Set log level to debug";
+    };
+
+    web = {
+      configFile = lib.mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = "Path to configuration file that can enable TLS or authentication";
+      };
+      disableExporterMetrics = lib.mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Exclude metrics about the exporter itself (promhttp_*, process_*, go_*)";
+      };
+      maxRequests = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        description = "Maximum number of parallel scrape requests. Use 0 to disable";
+      };
+      telemetryPath = lib.mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Path under which to expose metrics";
+      };
+    };
+  };
+  serviceOpts = {
+    # NOTE: this is based on contrib/systemd/system/prometheus-podman-exporter.service
+    # It was overwritten to pass the custom shellArgs and env variables
+    serviceConfig = {
+      DynamicUser = false;
+      ExecStart = lib.escapeShellArgs ([ (lib.getExe cfg.package) ] ++ args);
+      StateDirectory = "prometheus-podman-exporter";
+      SupplementaryGroups = lib.optional config.virtualisation.podman.enable "podman";
+      TimeoutStopSec = "20s";
+      SendSIGKILL = false;
+      Restart = "on-failure";
+      RestrictAddressFamilies = [
+        "AF_INET"
+        "AF_INET6"
+        "AF_UNIX"
+      ];
+    };
+
+    environment = {
+      CONTAINER_HOST = cfg.podmanSocket;
+      HOME = "/var/lib/prometheus-podman-exporter";
+      XDG_CONFIG_HOME = "/var/lib/prometheus-podman-exporter";
+    };
+
+    path = [ config.virtualisation.podman.package.helpersBin ];
+
+    after = lib.optional config.virtualisation.podman.enable "podman.service";
+    wantedBy = [ "multi-user.target" ];
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 41a036598822..101c2657cedb 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1446,6 +1446,22 @@ let
         '';
       };
 
+    podman =
+      { ... }:
+      {
+        exporterConfig = {
+          enable = true;
+        };
+        metricProvider = {
+          virtualisation.podman.enable = true;
+        };
+        exporterTest = ''
+          wait_for_unit("prometheus-podman-exporter.service")
+          wait_for_open_port(9156)
+          wait_until_succeeds("curl -sSf http://localhost:9156/metrics | grep prometheus_podman_exporter_build_info")
+        '';
+      };
+
     postfix =
       { ... }:
       {
@@ -1457,6 +1473,7 @@ let
         };
         exporterTest = ''
           wait_for_unit("prometheus-postfix-exporter.service")
+          wait_for_open_port(8020, "0.0.0.0", 300)
           wait_for_file("/var/lib/postfix/queue/public/showq")
           wait_for_open_port(9154)
           wait_until_succeeds(
diff --git a/pkgs/by-name/pr/prometheus-podman-exporter/package.nix b/pkgs/by-name/pr/prometheus-podman-exporter/package.nix
new file mode 100644
index 000000000000..eaf46ae8b22a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-podman-exporter/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  gpgme,
+  libassuan,
+  systemd,
+  withBtrfs ? true,
+  btrfs-progs,
+}:
+buildGoModule (finalAttrs: {
+  pname = "prometheus-podman-exporter";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "prometheus-podman-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-713r7COiEEO+zGVQPhFoWPpr9ILYxABQrRshvF9bfVU=";
+  };
+
+  buildInputs = [
+    gpgme
+    libassuan
+    systemd
+  ]
+  ++ lib.optional withBtrfs btrfs-progs;
+  nativeBuildInputs = [ pkg-config ];
+
+  # NOTE: this is mostly just copied from the Makefile + the scripts in hack/
+  # The .spec file in rpm/ also contains some useful information in the %build section
+  tags = [
+    "remote"
+    "containers_image_openpgp"
+    "systemd"
+  ]
+  ++ lib.optionals (!withBtrfs) [
+    "exclude_graphdriver_btrfs"
+  ];
+
+  ldflags = [
+    # NOTE: upstream manually defines this in a VERSION file
+    "-X github.com/containers/prometheus-podman-exporter/cmd.buildVersion=${finalAttrs.version}"
+    "-X github.com/containers/prometheus-podman-exporter/cmd.buildRevision=${lib.versions.major finalAttrs.version}"
+    # this should be the git ref, for tags it is HEAD
+    "-X github.com/containers/prometheus-podman-exporter/cmd.buildBranch=HEAD"
+  ];
+
+  vendorHash = null;
+
+  __structuredAttrs = true;
+
+  # NOTE: requires a running podman daemon and a $HOME in scripts
+  doCheck = false;
+
+  meta = {
+    description = "Prometheus exporter for podman environments exposing containers, pods, images, volumes and networks information";
+    homepage = "https://github.com/containers/prometheus-podman-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cobalt ];
+    mainProgram = "prometheus-podman-exporter";
+  };
+})
