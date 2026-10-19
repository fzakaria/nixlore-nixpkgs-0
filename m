From: "Jonathan Gopel" <jgopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Mon, 19 Oct 2026 03:42:56 +0000
Message-ID: <575835.patch.bad002042222@nixpkgs.nixlore.dev>
In-Reply-To: <575835@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835/commits/bad002042222be25a895b5107f172950b03822a6
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this changeset, the update script replaces version and hash
strings, but it cannot change the structure of a plugin's `zipHash`. In
pull request #572162, part of the problem is addressed by requiring the
archive type to match the type already used by the package. However, if
Grafana stops publishing that archive, updates fail until the package
definition is manually changed. Failures in unattended updates have
previously left plugins stuck on old versions for years. Ryan does not
open a PR for an update that fails to build, so these failures do not
produce an update PR that would draw attention to the problem.

Instead, generate each plugin's version and a complete table of archive
hashes and URLs in a per-plugin `sources.toml`, imported by
`default.nix`. Keep upstream package keys and record every archive
returned by the API, including `any` and platforms not currently
supported by Grafana in Nixpkgs. This separates generated metadata from
handwritten configuration and lets updates follow changes in archive
availability without manual changes to the package definition.

Keep archive-selection policy in `grafanaPlugin`. Use the host
platform's Go OS and architecture to select a platform-specific archive,
preferring its smaller download over the combined `any` archive. Fall
back to `any` when no specific archive exists, and fail when neither is
available.

Notes:
- This migration preserves existing plugin versions and hashes while
  recording additional archives for those versions. Ryan can handle
  version updates after this merges.
- If the version does not change but the hashes do, Ryan rejects the
  resulting update. Hash-only updates remain supported by the script,
  but must be submitted manually.

Assisted-by: Amp (GPT-6 Astra xhigh, Fable 5.1 xhigh, GPT-5.6 Sol, GLM-5.3)
---
 .../bsull-console-datasource/default.nix      |  4 +-
 .../bsull-console-datasource/sources.toml     |  6 ++
 .../doitintl-bigquery-datasource/default.nix  |  4 +-
 .../doitintl-bigquery-datasource/sources.toml |  6 ++
 .../default.nix                               |  4 +-
 .../sources.toml                              |  6 ++
 .../frser-sqlite-datasource/default.nix       |  4 +-
 .../frser-sqlite-datasource/sources.toml      |  6 ++
 .../grafadruid-druid-datasource/default.nix   |  4 +-
 .../grafadruid-druid-datasource/sources.toml  |  6 ++
 .../grafana-clickhouse-datasource/default.nix | 10 +--
 .../sources.toml                              | 30 +++++++
 .../plugins/grafana-clock-panel/default.nix   |  4 +-
 .../plugins/grafana-clock-panel/sources.toml  |  6 ++
 .../grafana-discourse-datasource/default.nix  |  4 +-
 .../grafana-discourse-datasource/sources.toml |  6 ++
 .../grafana-exploretraces-app/default.nix     |  4 +-
 .../grafana-exploretraces-app/sources.toml    |  6 ++
 .../grafana-github-datasource/default.nix     |  8 +-
 .../grafana-github-datasource/sources.toml    | 30 +++++++
 .../default.nix                               |  8 +-
 .../sources.toml                              | 30 +++++++
 .../grafana-lokiexplore-app/default.nix       |  4 +-
 .../grafana-lokiexplore-app/sources.toml      |  6 ++
 .../grafana-metricsdrilldown-app/default.nix  |  4 +-
 .../grafana-metricsdrilldown-app/sources.toml |  6 ++
 .../grafana-mqtt-datasource/default.nix       |  8 +-
 .../grafana-mqtt-datasource/sources.toml      | 30 +++++++
 .../plugins/grafana-oncall-app/default.nix    |  4 +-
 .../plugins/grafana-oncall-app/sources.toml   |  6 ++
 .../grafana-opensearch-datasource/default.nix |  8 +-
 .../sources.toml                              | 30 +++++++
 .../grafana-piechart-panel/default.nix        |  4 +-
 .../grafana-piechart-panel/sources.toml       |  6 ++
 .../grafana/plugins/grafana-plugin.nix        | 52 ++++++-----
 .../grafana-polystat-panel/default.nix        |  4 +-
 .../grafana-polystat-panel/sources.toml       |  6 ++
 .../plugins/grafana-pyroscope-app/default.nix |  4 +-
 .../grafana-pyroscope-app/sources.toml        |  6 ++
 .../grafana-sentry-datasource/default.nix     |  4 +-
 .../grafana-sentry-datasource/sources.toml    | 30 +++++++
 .../grafana-worldmap-panel/default.nix        |  4 +-
 .../grafana-worldmap-panel/sources.toml       |  6 ++
 .../grafana/plugins/influxdb/default.nix      |  4 +-
 .../grafana/plugins/influxdb/sources.toml     | 38 ++++++++
 .../grafana/plugins/jaeger/default.nix        |  4 +-
 .../grafana/plugins/jaeger/sources.toml       | 30 +++++++
 .../grafana/plugins/loki/default.nix          |  4 +-
 .../grafana/plugins/loki/sources.toml         | 30 +++++++
 .../marcusolsson-calendar-panel/default.nix   |  4 +-
 .../marcusolsson-calendar-panel/sources.toml  |  6 ++
 .../marcusolsson-csv-datasource/default.nix   |  8 +-
 .../marcusolsson-csv-datasource/sources.toml  | 30 +++++++
 .../default.nix                               |  4 +-
 .../sources.toml                              |  6 ++
 .../marcusolsson-json-datasource/default.nix  |  4 +-
 .../marcusolsson-json-datasource/sources.toml |  6 ++
 .../plugins/mesak-imagesave-panel/default.nix |  4 +-
 .../mesak-imagesave-panel/sources.toml        |  6 ++
 .../grafana/plugins/prometheus/default.nix    |  4 +-
 .../grafana/plugins/prometheus/sources.toml   | 38 ++++++++
 .../grafana/plugins/redis-app/default.nix     |  4 +-
 .../grafana/plugins/redis-app/sources.toml    |  6 ++
 .../plugins/redis-datasource/default.nix      |  4 +-
 .../plugins/redis-datasource/sources.toml     |  6 ++
 .../plugins/redis-explorer-app/default.nix    |  4 +-
 .../plugins/redis-explorer-app/sources.toml   |  6 ++
 .../grafana/plugins/tempo/default.nix         |  4 +-
 .../grafana/plugins/tempo/sources.toml        | 38 ++++++++
 .../grafana/plugins/update-grafana-plugin.sh  | 88 ++++++++++---------
 .../ventura-psychrometric-panel/default.nix   |  4 +-
 .../ventura-psychrometric-panel/sources.toml  |  6 ++
 .../default.nix                               |  4 +-
 .../sources.toml                              |  6 ++
 .../default.nix                               |  4 +-
 .../sources.toml                              |  6 ++
 .../volkovlabs-echarts-panel/default.nix      |  4 +-
 .../volkovlabs-echarts-panel/sources.toml     |  6 ++
 .../plugins/volkovlabs-form-panel/default.nix |  4 +-
 .../volkovlabs-form-panel/sources.toml        |  6 ++
 .../volkovlabs-rss-datasource/default.nix     |  4 +-
 .../volkovlabs-rss-datasource/sources.toml    |  6 ++
 .../volkovlabs-variable-panel/default.nix     |  4 +-
 .../volkovlabs-variable-panel/sources.toml    |  6 ++
 .../default.nix                               |  4 +-
 .../sources.toml                              | 30 +++++++
 86 files changed, 705 insertions(+), 217 deletions(-)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/influxdb/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/jaeger/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/loki/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/prometheus/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/redis-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/redis-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/tempo/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/sources.toml
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/sources.toml

diff --git a/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/default.nix
index 9ad5206750e6..3c6382ba7d36 100644
--- a/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "bsull-console-datasource";
-  version = "1.0.1";
-  zipHash = "sha256-V6D/VIdwwQvG21nVMXD/xF86Uy8WRecL2RjyDTZr1wQ=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Grafana data source which can connect to the Tokio console subscriber";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/sources.toml
new file mode 100644
index 000000000000..8f7670fb6f72
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.0.1"
+
+[packages."any"]
+hash = "sha256-V6D/VIdwwQvG21nVMXD/xF86Uy8WRecL2RjyDTZr1wQ="
+url = "https://grafana.com/api/plugins/bsull-console-datasource/versions/1.0.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/default.nix
index 9a57d94d4277..20b18fa673a0 100644
--- a/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "doitintl-bigquery-datasource";
-  version = "2.0.3";
-  zipHash = "sha256-QxUNRsO1ony+6tVdpwx3P/63XNIdAVIren6hUwChf9E=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "BigQuery DataSource for Grafana";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jwygoda ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/sources.toml
new file mode 100644
index 000000000000..9d89ad92fd15
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/doitintl-bigquery-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.0.3"
+
+[packages."any"]
+hash = "sha256-QxUNRsO1ony+6tVdpwx3P/63XNIdAVIren6hUwChf9E="
+url = "https://grafana.com/api/plugins/doitintl-bigquery-datasource/versions/2.0.3/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/default.nix
index 76a64be89857..cd397a895b45 100644
--- a/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "fetzerch-sunandmoon-datasource";
-  version = "0.3.3";
-  zipHash = "sha256-IJe1OiPt9MxqqPymuH0K27jToSb92M0P4XGZXvk0paE=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Calculates the position of Sun and Moon as well as the Moon illumination using SunCalc";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/sources.toml
new file mode 100644
index 000000000000..a0bc5b0951db
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/fetzerch-sunandmoon-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "0.3.3"
+
+[packages."any"]
+hash = "sha256-IJe1OiPt9MxqqPymuH0K27jToSb92M0P4XGZXvk0paE="
+url = "https://grafana.com/api/plugins/fetzerch-sunandmoon-datasource/versions/0.3.3/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/default.nix
index 85f5dfeed814..ba24a2b87121 100644
--- a/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "frser-sqlite-datasource";
-  version = "4.0.6";
-  zipHash = "sha256-5c4jVN0mupvqVrN/ntQFDMkXpGuFigoZHhyv2jgr8Yo=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Use a SQLite database as a data source in Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/sources.toml
new file mode 100644
index 000000000000..77b3816b2870
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/frser-sqlite-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "4.0.6"
+
+[packages."any"]
+hash = "sha256-5c4jVN0mupvqVrN/ntQFDMkXpGuFigoZHhyv2jgr8Yo="
+url = "https://grafana.com/api/plugins/frser-sqlite-datasource/versions/4.0.6/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
index dae817af6bb0..1942780acc29 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafadruid-druid-datasource";
-  version = "1.8.0";
-  zipHash = "sha256-iCd6OejO+AQtN3tzEJUDZUGa4Fg1X9k4DzUXN9U0Udc=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Connects Grafana to Druid";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nukaduka ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/sources.toml
new file mode 100644
index 000000000000..4989b890defe
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.8.0"
+
+[packages."any"]
+hash = "sha256-iCd6OejO+AQtN3tzEJUDZUGa4Fg1X9k4DzUXN9U0Udc="
+url = "https://grafana.com/api/plugins/grafadruid-druid-datasource/versions/1.8.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
index fee6729923a4..15321169ec24 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
@@ -1,18 +1,12 @@
 { grafanaPlugin, lib }:
 
-grafanaPlugin rec {
+grafanaPlugin {
   pname = "grafana-clickhouse-datasource";
-  version = "4.23.2";
-  zipHash = {
-    x86_64-linux = "sha256-anRvTUmp6wG/qXmGQHsu6ms8o8OOyyYqP/om/rwu5FA=";
-    aarch64-linux = "sha256-le0j/G8CMuJ1zw2wvKSUJ33ngzGSKoLkl1Gui7y88uc=";
-    aarch64-darwin = "sha256-XgnzgjNJyZLHXIFKYVOi8joC6SVErLRe5BUKlramy2Q=";
-  };
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Connects Grafana to ClickHouse";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ moody ];
-    platforms = lib.attrNames zipHash;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/sources.toml
new file mode 100644
index 000000000000..73590f7843c8
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "4.23.3"
+
+[packages."any"]
+hash = "sha256-e/Yeb4gG0tN5yWwqmDtl8P+viABosOKU1m5y0RBFTEU="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-xgQFsFT2Q5bXWdB338pLbzlxCt7zFQRZYs9iaAJnfT8="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-oLD3yZy2UpPybtSmC86t+5KldzLH5qZZX2MgrIzZlAg="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-PW2EpynsNraQvsEfJAdoSZlXPy4g/926AAisxpUSzQU="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-ZAnFuanBJYm95FWM1f+jjSbFx2W+1NffglSR8m2/FpU="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-/0N0Rayi0BDJxn3Ow9i6rkESirCxRAcfP2vUJecaDY0="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-HClKkpl9zp15LPD/fIOMKIX/ZyW7br/8HhXbgPAazpo="
+url = "https://grafana.com/api/plugins/grafana-clickhouse-datasource/versions/4.23.3/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix
index fcad86370008..02661fbb31eb 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-clock-panel";
-  version = "3.2.4";
-  zipHash = "sha256-styHDXMvOe30o3/SCtDg+p76NzDv/0aypbIyE+OwUH8=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Clock panel for Grafana";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukegb ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/sources.toml
new file mode 100644
index 000000000000..4ded882eb0db
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "3.2.4"
+
+[packages."any"]
+hash = "sha256-styHDXMvOe30o3/SCtDg+p76NzDv/0aypbIyE+OwUH8="
+url = "https://grafana.com/api/plugins/grafana-clock-panel/versions/3.2.4/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/default.nix
index 663605cf6cb4..d93a43d8f000 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-discourse-datasource";
-  version = "2.0.2";
-  zipHash = "sha256-0MTxPe7RJHMA0SwjOcFlbi4VkhlLUFP+5r2DsHAaffc=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Allows users to search and view topics, posts, users, tags, categories, and reports on a given Discourse forum through Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/sources.toml
new file mode 100644
index 000000000000..891290452c2d
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-discourse-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.0.2"
+
+[packages."any"]
+hash = "sha256-0MTxPe7RJHMA0SwjOcFlbi4VkhlLUFP+5r2DsHAaffc="
+url = "https://grafana.com/api/plugins/grafana-discourse-datasource/versions/2.0.2/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
index 764ec3d79661..52d0954573c3 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-exploretraces-app";
-  version = "2.2.1";
-  zipHash = "sha256-c+S5X3G7bXCEMFpgsCpce81B5qYf1igzGOh3NtvcnWg=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Opinionated traces app";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ lpostula ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/sources.toml
new file mode 100644
index 000000000000..a5c5440aad4f
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.2.1"
+
+[packages."any"]
+hash = "sha256-c+S5X3G7bXCEMFpgsCpce81B5qYf1igzGOh3NtvcnWg="
+url = "https://grafana.com/api/plugins/grafana-exploretraces-app/versions/2.2.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix
index 2642a4af164c..110b5c8edc2a 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix
@@ -2,16 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-github-datasource";
-  version = "2.9.3";
-  zipHash = {
-    x86_64-linux = "sha256-jnf2Z5r7s6TVqJlpLaZfYJBb7G21ChrYD3jJWiD/ahI=";
-    aarch64-linux = "sha256-M6d4LWL1sVAMFg6Q3zAb+YdTaBkcBPO3tp4QnD3SlcQ=";
-    aarch64-darwin = "sha256-X0jpE+R3HqZOkpZ5BMhuITc6UWv4rPepeMbxhiFO/2o=";
-  };
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Allows GitHub API data to be visually represented in Grafana dashboards";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/sources.toml
new file mode 100644
index 000000000000..0d249e12e5cb
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.9.3"
+
+[packages."any"]
+hash = "sha256-AgBA2OyOO2WuhdlA7YSdseRsPjc04rPMq9KPkpC4aUE="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-DkeYpT5h6ZYdvyUnN9GRvaGXJ5OhJHA/kpLKxt50qxw="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-X0jpE+R3HqZOkpZ5BMhuITc6UWv4rPepeMbxhiFO/2o="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-jnf2Z5r7s6TVqJlpLaZfYJBb7G21ChrYD3jJWiD/ahI="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-0CYvVvAKfNuKL3x+dKzlwaqKamc6gQ06PO1UNnJX24s="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-M6d4LWL1sVAMFg6Q3zAb+YdTaBkcBPO3tp4QnD3SlcQ="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-GowRa6SCzE0bqFhQ85afhavJM9fxq2cnV/wbs8SUAr0="
+url = "https://grafana.com/api/plugins/grafana-github-datasource/versions/2.9.3/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/default.nix
index c81b184068d0..893ed3e7ab34 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/default.nix
@@ -2,16 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-googlesheets-datasource";
-  version = "2.7.0";
-  zipHash = {
-    x86_64-linux = "sha256-HN3ybfgZ06TQxPD6bdEV383qiE+eF4NLaR5sZJKiqPQ=";
-    aarch64-linux = "sha256-BK2Pkx3a2s+TDWD6C5jfTx5S2ZiYsggQ7CHFukSgt3c=";
-    aarch64-darwin = "sha256-UjNigxryZtCNVusSw1P05LAsqD6Njw0q7JvZWnAhzAU=";
-  };
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Integrate JSON data into Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/sources.toml
new file mode 100644
index 000000000000..5e4368b10d1a
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.7.0"
+
+[packages."any"]
+hash = "sha256-Wot/8KqV13FW5FTx3WAXUX74BDAOFsPmkRPYWQcOtOE="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-1kOKX7MHEHAYi5V0hT4Dq+H9O/S0NJUMNkWGQ+lB+OU="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-UjNigxryZtCNVusSw1P05LAsqD6Njw0q7JvZWnAhzAU="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-HN3ybfgZ06TQxPD6bdEV383qiE+eF4NLaR5sZJKiqPQ="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-60pgNvZgY2LvRWxiqkVB4wkewkfp7EkGuHRJBmDtFbo="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-BK2Pkx3a2s+TDWD6C5jfTx5S2ZiYsggQ7CHFukSgt3c="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-2RHmtfXxBDongcCrt1hWack7OxyblhjQed6v0fYeENg="
+url = "https://grafana.com/api/plugins/grafana-googlesheets-datasource/versions/2.7.0/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix
index 7b3aa41da02c..d9c385a16474 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-lokiexplore-app";
-  version = "3.0.0";
-  zipHash = "sha256-2LuIUaJqjAdwgx6RCxtRfUyq0kjhpPgQ7he3bpQ3+cU=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Browse Loki logs without the need for writing complex queries";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ lpostula ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/sources.toml
new file mode 100644
index 000000000000..0334a5a9625e
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "3.0.0"
+
+[packages."any"]
+hash = "sha256-2LuIUaJqjAdwgx6RCxtRfUyq0kjhpPgQ7he3bpQ3+cU="
+url = "https://grafana.com/api/plugins/grafana-lokiexplore-app/versions/3.0.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
index 1c46ef29b743..17515d29c417 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-metricsdrilldown-app";
-  version = "2.5.1";
-  zipHash = "sha256-vsrDbQhRkAHZayBFCVM7zu9bMji+I7XO+AxZL6y0TaU=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Queryless experience for browsing Prometheus-compatible metrics. Quickly find related metrics without writing PromQL queries";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.marcel ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/sources.toml
new file mode 100644
index 000000000000..c867195dcaa7
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.5.1"
+
+[packages."any"]
+hash = "sha256-vsrDbQhRkAHZayBFCVM7zu9bMji+I7XO+AxZL6y0TaU="
+url = "https://grafana.com/api/plugins/grafana-metricsdrilldown-app/versions/2.5.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
index 3fe323b73926..d08c512d9666 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
@@ -2,16 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-mqtt-datasource";
-  version = "1.3.8";
-  zipHash = {
-    x86_64-linux = "sha256-4HJyHytpeoU6ru+ohlN5fhvpzNFNuJl9+LzD+bTlm7Q=";
-    aarch64-linux = "sha256-62hq0iMGweN4+NydY7N4vntwaq2XHyUNroo9AtDjXK4=";
-    aarch64-darwin = "sha256-9XHexZLirctyF4S07GuG4fhMlvn4y8sh8WPOsQ2SB14=";
-  };
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Visualize streaming MQTT data from within Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/sources.toml
new file mode 100644
index 000000000000..6ec79dd27c7a
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.3.8"
+
+[packages."any"]
+hash = "sha256-c5y9rT9Mrdbf25Rt7rih03qqg8Tm7YhB+yR9yr2o/Oo="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-imR70LyBisdY/FZmcLa5sHDYpN/FngaVuhqjq7VN/gs="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-9XHexZLirctyF4S07GuG4fhMlvn4y8sh8WPOsQ2SB14="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-4HJyHytpeoU6ru+ohlN5fhvpzNFNuJl9+LzD+bTlm7Q="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-2k24hUMzg2cs6DpvayfzNkd0LsqICM3UX6pNW0LGS5k="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-62hq0iMGweN4+NydY7N4vntwaq2XHyUNroo9AtDjXK4="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-jHFay3N7exc/cCV63YRU95YS6g2MGhMKD9OfQg+PpOQ="
+url = "https://grafana.com/api/plugins/grafana-mqtt-datasource/versions/1.3.8/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
index 59e00be0a137..eb3cce71aae7 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-oncall-app";
-  version = "1.16.11";
-  zipHash = "sha256-e0CwwSSH9aqx78d96xy1ntmqb2NpRSEGIGNbVRpwr5E=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Developer-friendly incident response for Grafana";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ lpostula ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/sources.toml
new file mode 100644
index 000000000000..6843a60d6234
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.16.11"
+
+[packages."any"]
+hash = "sha256-e0CwwSSH9aqx78d96xy1ntmqb2NpRSEGIGNbVRpwr5E="
+url = "https://grafana.com/api/plugins/grafana-oncall-app/versions/1.16.11/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
index ed337aa365eb..6e9233eec4d1 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
@@ -2,16 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-opensearch-datasource";
-  version = "2.34.6";
-  zipHash = {
-    x86_64-linux = "sha256-7F8C0wADZqLwkwgcaRI9WkcC0KKE8L1Dmotw2nMa5qo=";
-    aarch64-linux = "sha256-VeaulhIcp1f0BrOixhxVeI0awRYSTIhsHfgq7wgnK0M=";
-    aarch64-darwin = "sha256-Xif362JJ6i6VAaK7KP3qzIYvFUPFTNj02NKI3CzrnWY=";
-  };
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Empowers you to seamlessly integrate JSON data into Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/sources.toml
new file mode 100644
index 000000000000..a871327e2f77
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.34.6"
+
+[packages."any"]
+hash = "sha256-IYaekPk7jyJWMPZJ4bT4v3yW65Ds0JYy9i73NzNy1+o="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-TM8Fxh2QDHF6Wj7eEGWaiP5ThsS59htMKdXK5XMdQqk="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-Xif362JJ6i6VAaK7KP3qzIYvFUPFTNj02NKI3CzrnWY="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-7F8C0wADZqLwkwgcaRI9WkcC0KKE8L1Dmotw2nMa5qo="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-xMJmuRwt0bzgveqR5l1XfCslKFWwuxnrJkio49X31eY="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-VeaulhIcp1f0BrOixhxVeI0awRYSTIhsHfgq7wgnK0M="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-6ObkSlUqBydkWKtvIf8tCnTy6xga166czLUZTzsqASk="
+url = "https://grafana.com/api/plugins/grafana-opensearch-datasource/versions/2.34.6/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/default.nix
index d93fc148edbf..90a6f1091132 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-piechart-panel";
-  version = "1.6.4";
-  zipHash = "sha256-bdAl3OmZgSNB+IxxlCb81abR+4dykKkRY3MpQUQyLks=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Pie chart panel for Grafana";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukegb ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/sources.toml
new file mode 100644
index 000000000000..8f195e50c437
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-piechart-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.6.4"
+
+[packages."any"]
+hash = "sha256-bdAl3OmZgSNB+IxxlCb81abR+4dykKkRY3MpQUQyLks="
+url = "https://grafana.com/api/plugins/grafana-piechart-panel/versions/1.6.4/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
index 9aa4fc50d80f..398d01b1e3b9 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
@@ -4,43 +4,44 @@
   unzip,
   lib,
 }:
-
+let
+  platformKey =
+    platform: if platform.go.GOARCH == null then null else "${platform.go.GOOS}-${platform.go.GOARCH}";
+in
 {
   pname,
   versionPrefix ? "",
   version,
-  zipHash,
+  packages,
   meta ? { },
   passthru ? { },
   ...
 }@args:
 let
-  plat = stdenvNoCC.hostPlatform.system;
+  key = platformKey stdenvNoCC.hostPlatform;
+  package =
+    if key != null && builtins.hasAttr key packages then
+      key
+    else if packages ? any then
+      "any"
+    else
+      throw "Unsupported system for ${pname}: ${stdenvNoCC.hostPlatform.system}";
+  specificPlatforms = lib.filter (
+    system:
+    let
+      key = platformKey (lib.systems.elaborate system);
+    in
+    key != null && builtins.hasAttr key packages
+  ) lib.platforms.all;
 in
 stdenvNoCC.mkDerivation (
   {
     inherit pname versionPrefix version;
 
-    src =
-      if lib.isAttrs zipHash then
-        fetchurl {
-          name = "${pname}-${versionPrefix}${version}-${plat}.zip";
-          hash = zipHash.${plat} or (throw "Unsupported system: ${plat}");
-          url =
-            "https://grafana.com/api/plugins/${pname}/versions/${versionPrefix}${version}/download"
-            + {
-              x86_64-linux = "?os=linux&arch=amd64";
-              aarch64-linux = "?os=linux&arch=arm64";
-              aarch64-darwin = "?os=darwin&arch=arm64";
-            }
-            .${plat} or (throw "Unsupported system: ${plat}");
-        }
-      else
-        fetchurl {
-          name = "${pname}-${versionPrefix}${version}.zip";
-          hash = zipHash;
-          url = "https://grafana.com/api/plugins/${pname}/versions/${versionPrefix}${version}/download";
-        };
+    src = fetchurl {
+      name = "${pname}-${versionPrefix}${version}-${package}.zip";
+      inherit (packages.${package}) hash url;
+    };
 
     nativeBuildInputs = [ unzip ];
 
@@ -60,11 +61,14 @@ stdenvNoCC.mkDerivation (
 
     meta = {
       homepage = "https://grafana.com/grafana/plugins/${pname}";
+      # `any` may bundle native binaries rather than being platform-independent.
+      # Keep it available as a best-effort fallback on other Unix platforms.
+      platforms = lib.unique (specificPlatforms ++ lib.optionals (packages ? any) lib.platforms.unix);
     }
     // meta;
   }
   // (removeAttrs args [
-    "zipHash"
+    "packages"
     "pname"
     "versionPrefix"
     "version"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix
index 8b9b8438fa00..f2509186aca8 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-polystat-panel";
-  version = "2.1.16";
-  zipHash = "sha256-Lxug7dL33I5VDtwE5cZLa6LyCOMF244ETYY/ORvndTc=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Hexagonal multi-stat panel for Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ lukegb ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/sources.toml
new file mode 100644
index 000000000000..24a6e75195b1
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.1.16"
+
+[packages."any"]
+hash = "sha256-Lxug7dL33I5VDtwE5cZLa6LyCOMF244ETYY/ORvndTc="
+url = "https://grafana.com/api/plugins/grafana-polystat-panel/versions/2.1.16/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
index a6195169d14a..b66b34ae9203 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-pyroscope-app";
-  version = "3.1.0";
-  zipHash = "sha256-/ZOPQtDHr9kiHXuMCPVnsEyzC77Uf2ktxbKiHODuu1A=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Integrate seamlessly with Pyroscope, the open-source continuous profiling platform, providing a smooth, query-less experience for browsing and analyzing profiling data";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ lpostula ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/sources.toml
new file mode 100644
index 000000000000..104959824b89
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "3.1.0"
+
+[packages."any"]
+hash = "sha256-/ZOPQtDHr9kiHXuMCPVnsEyzC77Uf2ktxbKiHODuu1A="
+url = "https://grafana.com/api/plugins/grafana-pyroscope-app/versions/3.1.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
index 82f2062153be..6c7ba8faa24f 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-sentry-datasource";
-  version = "2.2.1";
-  zipHash = "sha256-VJ1RpVWT3d+BrZ9zUoAaNshrE3zBgEkimqUl+innBhg=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Integrate Sentry data into Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ arianvp ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/sources.toml
new file mode 100644
index 000000000000..e9af7b63ca6d
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.2.1"
+
+[packages."any"]
+hash = "sha256-VJ1RpVWT3d+BrZ9zUoAaNshrE3zBgEkimqUl+innBhg="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-yHgF+XmJXnJjfPwabs1dsrnWvssTmYpeZUXUl+gQxfM="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-ysLXSKG7q/u70NynYqKKRlYIl5rkYy0AMoza3sQSPNM="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-QQSMjQcxQ38NY1PGgPYbp1Dd/1S7LXQq+faTW177mPI="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-1hOCBCuKUxuO1WWFTC/oYAJclDrh4DZU2lTrSk5mb2k="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-2AAdR8LfSWjUj86LWrc+2uitY5osbDJVcIu4A9ughcg="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-gRrJYRUa6cyRquAfmbQvOcNHRqNQJ5Q672E0d92VlVQ="
+url = "https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/default.nix
index a3ea753592cf..9f75cc9da69b 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "grafana-worldmap-panel";
-  version = "1.0.6";
-  zipHash = "sha256-/lgsdBEL9HdJX1X1Qy0THBlYdUUI8SRtgF1Wig1Ktpk=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "World Map panel for Grafana";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukegb ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/sources.toml
new file mode 100644
index 000000000000..7c33ddebf1d5
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-worldmap-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.0.6"
+
+[packages."any"]
+hash = "sha256-/lgsdBEL9HdJX1X1Qy0THBlYdUUI8SRtgF1Wig1Ktpk="
+url = "https://grafana.com/api/plugins/grafana-worldmap-panel/versions/1.0.6/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix b/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix
index e7cda0dd8375..0cf28b9135f4 100644
--- a/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "influxdb";
-  version = "13.1.7";
-  zipHash = "sha256-66E6M2iGgjmXwM0je3LZSPJ5BEgmeBXIUp+p6RvODuQ=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Support for InfluxDB data sources";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ drupol ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/influxdb/sources.toml b/pkgs/servers/monitoring/grafana/plugins/influxdb/sources.toml
new file mode 100644
index 000000000000..73d5b18f3622
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/influxdb/sources.toml
@@ -0,0 +1,38 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "13.1.7"
+
+[packages."any"]
+hash = "sha256-66E6M2iGgjmXwM0je3LZSPJ5BEgmeBXIUp+p6RvODuQ="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-CmH2MV74GP1c2yKsE1O+bxElwvwDpqKUeWGaymX65Uc="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-wEHOmNGNmcB7JqVb9yCo+bELt6zxC3ociSzwuF44S48="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-ZAoZ+ElNQbLU8SsQZwNIUGaY/TsKWsnjLpYBy2W0CJc="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-bLzX+U0pwZq5jESrcPz+G8qZLkQWS0vmxPvgiWgLKVc="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-guK/dcBNnARiaHfKuHi/CeWjEV3RNoNiiB2zz5Dc6BM="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=linux&arch=arm64"
+
+[packages."linux-s390x"]
+hash = "sha256-UZqRM/P72YVnY/4FMPN9dHo1zfAh7UsvvqD9xswU/gU="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=linux&arch=s390x"
+
+[packages."windows-amd64"]
+hash = "sha256-7hS1LaLrV0PEjlLYbnCqowPeYfAcEKaiupyongnYzbI="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=windows&arch=amd64"
+
+[packages."windows-arm64"]
+hash = "sha256-xDDbdQepYgrSdkZ5uQZ7/TiHgvr3mKECnCREEd9tFiw="
+url = "https://grafana.com/api/plugins/influxdb/versions/13.1.7/download?os=windows&arch=arm64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix b/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix
index f4471a638774..b1d04d94a9d7 100644
--- a/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "jaeger";
-  version = "13.0.4";
-  zipHash = "sha256-tn+/Ea/EMz1pPuV7PQJWXNE9KaR5VJc8NPCjT5iVw9o=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Support for Jaeger traces";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ma27 ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/jaeger/sources.toml b/pkgs/servers/monitoring/grafana/plugins/jaeger/sources.toml
new file mode 100644
index 000000000000..af5ea2cf1996
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/jaeger/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "13.0.4"
+
+[packages."any"]
+hash = "sha256-tn+/Ea/EMz1pPuV7PQJWXNE9KaR5VJc8NPCjT5iVw9o="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-njwVqgNRgT/xCmbWf/0RhI5RWsqQTA77SNI4lg5Mge8="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-P7C9BEe4NALNC8yq1FMjwfc5jaXqFgV3ni9N4ltq6m0="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-KiRYpkbnNXFaR73cAqDbuGoMiEErx4UfP9feISsKfBQ="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-eUDWPZwWt7hc6ugJSexOHnw2KbxdU9umOhChRzq+le8="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-DWR2rujt5U7XoOxTPI6vl++4YKkMROpL2je4OF739cU="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-bbL046oY9z8wXYjs6lW+FqbQxLiiAxSkTVqJca1Yg6w="
+url = "https://grafana.com/api/plugins/jaeger/versions/13.0.4/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/loki/default.nix b/pkgs/servers/monitoring/grafana/plugins/loki/default.nix
index c3c98f7c8a01..3c8b33dc803c 100644
--- a/pkgs/servers/monitoring/grafana/plugins/loki/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/loki/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "loki";
-  version = "13.2.1";
-  zipHash = "sha256-aoqSr/6xuMld7XzR15ljNNa3LZSM6oASZc1G7XWkcFg=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Support for Loki data-source";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ma27 ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/loki/sources.toml b/pkgs/servers/monitoring/grafana/plugins/loki/sources.toml
new file mode 100644
index 000000000000..426e8a920574
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/loki/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "13.2.1"
+
+[packages."any"]
+hash = "sha256-aoqSr/6xuMld7XzR15ljNNa3LZSM6oASZc1G7XWkcFg="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-yenvUchmNgs4BjG8NPuGgqo8eL5VVnt0dvjF/FQfVG4="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-1P6ykEcd64IMkgLsMnf7EkbxFlMRRWguJUwCU9D0X9E="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-rWRDNwm0Pu6HRLSBfx4YO9CCZtrhKslD4De1ZnDUnFI="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-ggwn+UDaV2vdg8yl0MBl0qn5QvEbcdrAuTosIMx9FEI="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-AQcZCkh5DxBQTpZZTnIto2rq4h62NoA6BJdf/R1KlmM="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-r+Ob9cdrMPSbaUoV1+lAoGaQtYFkDJ1fQdBcQY0uEdA="
+url = "https://grafana.com/api/plugins/loki/versions/13.2.1/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix
index bbad91ef621a..a76808a11812 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "marcusolsson-calendar-panel";
-  version = "4.2.4";
-  zipHash = "sha256-pqPz/wFzx3ffyMYYCoo34bof5UQ/Qz67V/E9c4QSizg=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Calendar Panel is a Grafana plugin that displays events from various data sources";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/sources.toml
new file mode 100644
index 000000000000..8e485c39ad69
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "4.2.4"
+
+[packages."any"]
+hash = "sha256-pqPz/wFzx3ffyMYYCoo34bof5UQ/Qz67V/E9c4QSizg="
+url = "https://grafana.com/api/plugins/marcusolsson-calendar-panel/versions/4.2.4/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
index 8a1fefd14ef8..46d35a828248 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
@@ -2,16 +2,10 @@
 
 grafanaPlugin {
   pname = "marcusolsson-csv-datasource";
-  version = "1.0.4";
-  zipHash = {
-    x86_64-linux = "sha256-+KWTg9vwiQQnUiww/+NhB2/4kphRFsiQTc2422ixG74=";
-    aarch64-linux = "sha256-Xb7/BALWemvaY+wk8qAfE1RuXwFsKBl8Kj/0bOSPaWI=";
-    aarch64-darwin = "sha256-TNSeqT4Vu7CUZyKiK/Kc0THQNHozLQihn29alDBfcx8=";
-  };
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Load CSV data into Grafana, expanding your capabilities to visualize and analyze data stored in CSV (Comma-Separated Values) format";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/sources.toml
new file mode 100644
index 000000000000..8f2c70abd687
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.0.6"
+
+[packages."any"]
+hash = "sha256-gGDvwWXYi6Xg4rrm/OaY+zMTQR3KwPvI6UZI+4Mx6Ec="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-ixfagziS3qpiOA2u3dtCYySdwLa2k8vMVuLaNwrdesA="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-cElfZTa4fZ8pez5I4KoxaJa25UgXtSbyunBvOMYmSpI="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-rPAwCsB5o7rJo+2kyuZNe9qR4wF/hd6KqvIvb87FEoo="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-IclqWUP5VBbq1N3Xo5Cs+QkKuDPISTgYLByt5f1BJtg="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-o6VtVFemCyyowmV5jKtF9SpxC64g0dFDBdIgHxveuDc="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-qsgCG1adUPvsPtuFBJVqgLn1cMiYY0ycy2j6tXcRSB0="
+url = "https://grafana.com/api/plugins/marcusolsson-csv-datasource/versions/1.0.6/download?os=windows&arch=amd64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/default.nix
index 0af32211f723..c87093c969ce 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "marcusolsson-dynamictext-panel";
-  version = "6.3.0";
-  zipHash = "sha256-nobTHc/GucfwyDGMsxPpDim9txzfygi1UFjd6XR+nLc=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Dynamic, data-driven text panel for Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ herbetom ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/sources.toml
new file mode 100644
index 000000000000..dc15870b5e40
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-dynamictext-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "6.3.0"
+
+[packages."any"]
+hash = "sha256-nobTHc/GucfwyDGMsxPpDim9txzfygi1UFjd6XR+nLc="
+url = "https://grafana.com/api/plugins/marcusolsson-dynamictext-panel/versions/6.3.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/default.nix
index 80ef98e53ff6..e51a5bfbfdb4 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "marcusolsson-json-datasource";
-  version = "1.4.3";
-  zipHash = "sha256-zBDgv3oQg66yMBOgibUIBxwSaIyiqH1K4uBO4fPyAaw=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Grafana JSON Datasource plugin empowers you to seamlessly integrate JSON data into Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/sources.toml
new file mode 100644
index 000000000000..3a20deea8388
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-json-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.4.3"
+
+[packages."any"]
+hash = "sha256-zBDgv3oQg66yMBOgibUIBxwSaIyiqH1K4uBO4fPyAaw="
+url = "https://grafana.com/api/plugins/marcusolsson-json-datasource/versions/1.4.3/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/default.nix
index f3711db64783..b176f7052e32 100644
--- a/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "mesak-imagesave-panel";
-  version = "1.0.4";
-  zipHash = "sha256-WwGCcMhPhE8q2E/0uXYNMpd0HitPvVOCbazhpX/1q2U=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Plugin for Grafana that allows you to save image to grafana and display it in dashboard";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/sources.toml
new file mode 100644
index 000000000000..780222bbb3d8
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/mesak-imagesave-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "1.0.4"
+
+[packages."any"]
+hash = "sha256-WwGCcMhPhE8q2E/0uXYNMpd0HitPvVOCbazhpX/1q2U="
+url = "https://grafana.com/api/plugins/mesak-imagesave-panel/versions/1.0.4/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix b/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix
index 132ebaee69c5..eb793a22ba76 100644
--- a/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "prometheus";
-  version = "13.2.2";
-  zipHash = "sha256-AzAVjFIwtAC85ZXrcXtwE03y2zfz8ilE/J1H49swrNo=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Support for prometheus data-source";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ma27 ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/prometheus/sources.toml b/pkgs/servers/monitoring/grafana/plugins/prometheus/sources.toml
new file mode 100644
index 000000000000..ed74e5733bd2
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/prometheus/sources.toml
@@ -0,0 +1,38 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "13.2.2"
+
+[packages."any"]
+hash = "sha256-AzAVjFIwtAC85ZXrcXtwE03y2zfz8ilE/J1H49swrNo="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-BF21Sxr67FxFZHvf3kespDtD1QcENyBppZwTKetbWz0="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-c2Gq3kkWmM6ERG8/pWJLVPzcF2AqTHgyTfgyEZ31nrM="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-F4fy2sgaITiRSG6k5Bet7jbvZ/ejJLyNhANzWpbftJo="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-GzDjIgUugbJbfpTgQLCdGYH4bIBAb2UAkv4H1Tmp91c="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-SWM1t/HyqeizUpvzgOhwJwM0ZoDhJeyzhgv4DlyEMak="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=linux&arch=arm64"
+
+[packages."linux-s390x"]
+hash = "sha256-NLqg1P5radqyuX7ZIxHAp7ReZvGq3Q9hGCeXLWcvBhM="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=linux&arch=s390x"
+
+[packages."windows-amd64"]
+hash = "sha256-kiDhWqAv0H9wTWyD56l4tGzCYUxOnuZKahhKDDiWdH0="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=windows&arch=amd64"
+
+[packages."windows-arm64"]
+hash = "sha256-eL8gtL4ZGQmB3LekmjM+ttvGA2hhFaQg0ZZBoQnlZ/w="
+url = "https://grafana.com/api/plugins/prometheus/versions/13.2.2/download?os=windows&arch=arm64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
index 29f5f5f0ff26..1b7af5e5e4a4 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "redis-app";
-  version = "2.3.2";
-  zipHash = "sha256-HncZBj0FCku7DRTCDigY2aH2oBScDg7d9XL7ixm7DOM=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Redis Application plugin for Grafana";
     license = lib.licenses.asl20;
     maintainers = [ ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/redis-app/sources.toml
new file mode 100644
index 000000000000..46767714cbd6
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.3.2"
+
+[packages."any"]
+hash = "sha256-HncZBj0FCku7DRTCDigY2aH2oBScDg7d9XL7ixm7DOM="
+url = "https://grafana.com/api/plugins/redis-app/versions/2.3.2/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix
index 306c047c93eb..bc1a572de38c 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "redis-datasource";
-  version = "2.2.0";
-  zipHash = "sha256-a4at8o185XSOyNxZZKfb0/j1CVoKQ9JZx0ofoPUBqKs=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Redis Data Source for Grafana";
     license = lib.licenses.asl20;
     maintainers = [ ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/redis-datasource/sources.toml
new file mode 100644
index 000000000000..9346b1ebafa9
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.2.0"
+
+[packages."any"]
+hash = "sha256-a4at8o185XSOyNxZZKfb0/j1CVoKQ9JZx0ofoPUBqKs="
+url = "https://grafana.com/api/plugins/redis-datasource/versions/2.2.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
index d0ad156f4e66..46dd75b128de 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "redis-explorer-app";
-  version = "2.1.1";
-  zipHash = "sha256-t5L9XURNcswDbZWSmehs/JYU7NoEwhX1If7ghbi509g=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Redis Explorer plugin for Grafana";
     license = lib.licenses.asl20;
     maintainers = [ ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/sources.toml b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/sources.toml
new file mode 100644
index 000000000000..cd8cf1f9bff8
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "2.1.1"
+
+[packages."any"]
+hash = "sha256-t5L9XURNcswDbZWSmehs/JYU7NoEwhX1If7ghbi509g="
+url = "https://grafana.com/api/plugins/redis-explorer-app/versions/2.1.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix b/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix
index 9e86b8c0f250..286486d5c007 100644
--- a/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "tempo";
-  version = "13.2.2";
-  zipHash = "sha256-Wa6ngZuxVAglTK6vvyYR/IxOz85Vno9fapJyiUoCYMI=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Support for tempo data-source";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ma27 ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/tempo/sources.toml b/pkgs/servers/monitoring/grafana/plugins/tempo/sources.toml
new file mode 100644
index 000000000000..368a26dbe16e
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/tempo/sources.toml
@@ -0,0 +1,38 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "13.2.2"
+
+[packages."any"]
+hash = "sha256-Wa6ngZuxVAglTK6vvyYR/IxOz85Vno9fapJyiUoCYMI="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-nLYMU2qeFmLgnjP2QuXYYJe+V9bbY0QvKcbFArpvOvI="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-XOKFQfNkXE5CjnPtG7wVKTKpQPa+f0xLKUC2yWJ1dWQ="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-NtU/3H0JALOPiePm2gurt9qZojUcqtbRm3Nu3abe7ow="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-rS3S/FxfnOBPgYmfMIOp64yqyeQI7+BYRq6E9H/DmqU="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-4XTn8Lsf/0pynOx0KQqvhIYorHrC0nwvpWkwkt72nss="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=linux&arch=arm64"
+
+[packages."linux-s390x"]
+hash = "sha256-VPxeRnekmXTtDZv9Qpau7G0nkwjAnComL3DUZEJ/Sl0="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=linux&arch=s390x"
+
+[packages."windows-amd64"]
+hash = "sha256-8B+AYLwzCss4gbIVUrk3Fx/aMs3PGPsfBgk/1kdkNvM="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=windows&arch=amd64"
+
+[packages."windows-arm64"]
+hash = "sha256-5ADolpnN2Mm8va4bAu2C5tumGsbDJTRgSiz/Ztj+2Eg="
+url = "https://grafana.com/api/plugins/tempo/versions/13.2.2/download?os=windows&arch=arm64"
diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
index 1e28cab67df2..914372e6a170 100755
--- a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
+++ b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
@@ -1,45 +1,49 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix curl jq common-updater-scripts
-
-set -eu -o pipefail
-
-cd "${0%/*}"/../../../../../
-
-
-readonly plugin_name="$1"
-readonly api_response="$(curl --silent "https://grafana.com/api/plugins/${plugin_name}")"
-readonly latest_version="$(echo "$api_response" | jq -r .version)"
-
-update() {
-    local system="${2:+--system=$2}"
-    local pkg="$(echo "$api_response" | jq -e .packages.\""$1"\")"
-    if echo "$pkg" | jq -er .sha256 > /dev/null; then
-        local hash="$(echo "$pkg" | jq -er .sha256)"
-    else
-        # Some packages only have an md5 hash. Download the file for hash computation.
-        local urlPath="$(echo "$pkg" | jq -er .downloadUrl)"
-        local hash="$(nix-prefetch-url --type sha256 --name "$plugin_name" "https://grafana.com$urlPath")"
-    fi
-    hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")"
-    # Set version number to a random number first to force update to happen.
-    #
-    # `update-source-version` will exit early if it considers the version number to be the same.
-    # However we have already downloaded the file and computed the hash, so it makes sense to set
-    # the newly computed information unconditionally.
-    #
-    # As an example of a workflow that was made more complicated than strictly necessary is my own
-    # attempts to improve this script where I spent multiple hours investigating why the update
-    # script would refuse to update a hash that I intentionally malformed (in hopes to test the
-    # operation of this script.)
-    update-source-version $system "grafanaPlugins.${plugin_name}" $RANDOM "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
-    update-source-version $system "grafanaPlugins.${plugin_name}" "$latest_version" "$hash"
+#!nix-shell -i bash --packages nix curl jq
+
+set -o errexit -o nounset -o pipefail
+
+cd "$(dirname "$0")"
+
+readonly plugin_name="${1:?Usage: update-grafana-plugin.sh <plugin-name>}"
+readonly sources="$plugin_name/sources.toml"
+
+api_response="$(curl --fail --silent --show-error "https://grafana.com/api/plugins/${plugin_name}")"
+readonly api_response
+version="$(jq --compact-output --exit-status '.version | select(type == "string" and length > 0)' <<<"$api_response")"
+readonly version
+packages="$(jq --compact-output --exit-status '.packages | select(type == "object" and length > 0)' <<<"$api_response")"
+readonly packages
+
+build_package() {
+  local package="$1" pkg hash url
+  pkg="$(jq --compact-output --exit-status --argjson package "$package" '.[$package]' <<<"$packages")" || return
+  url="$(jq --raw-output --exit-status '.downloadUrl | select(type == "string" and length > 0)' <<<"$pkg")" || return
+  if [[ "$url" == /* ]]; then
+    url="https://grafana.com$url"
+  fi
+  if ! hash="$(jq --raw-output --exit-status '.sha256 // empty' <<<"$pkg")"; then
+    # Some packages only have an MD5 hash. Download them to compute SHA-256.
+    hash="$(nix-prefetch-url --type sha256 --name "$plugin_name" "$url")" || return
+  fi
+  hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")" || return
+  url="$(jq --compact-output --null-input --arg url "$url" '$url')" || return
+  printf '\n[packages.%s]\nhash = "%s"\nurl = %s\n' "$package" "$hash" "$url"
+}
+
+build_packages() {
+  local keys package
+  keys="$(jq --compact-output 'keys[]' <<<"$packages")" || return
+  while IFS= read -r package; do
+    build_package "$package" || return
+  done <<<"$keys"
 }
 
-if echo "$api_response" | jq -e '.packages | select(length == 1) | .any' > /dev/null; then
-    # the package only contains an "any" package, so there should be only one zipHash.
-    update "any"
-else
-    update "linux-amd64" "x86_64-linux"
-    update "linux-arm64" "aarch64-linux"
-    update "darwin-arm64" "aarch64-darwin"
-fi
+package_records="$(build_packages)"
+readonly package_records
+readonly contents="# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = $version
+$package_records"
+
+mkdir --parents -- "$plugin_name"
+echo "$contents" >"$sources"
diff --git a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
index 64e14ed29873..80615d7105c2 100644
--- a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "ventura-psychrometric-panel";
-  version = "5.2.0";
-  zipHash = "sha256-qhx7ySUsl7a3Vnq2C5jtU2+aTPlVO1U/xHZDmZn+Ii8=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Grafana plugin to display air conditions on a psychrometric chart";
     license = lib.licenses.bsd3Lbnl;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/sources.toml
new file mode 100644
index 000000000000..023623a4117f
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "5.2.0"
+
+[packages."any"]
+hash = "sha256-qhx7ySUsl7a3Vnq2C5jtU2+aTPlVO1U/xHZDmZn+Ii8="
+url = "https://grafana.com/api/plugins/ventura-psychrometric-panel/versions/5.2.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
index 9843adb34525..95957425117b 100644
--- a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
@@ -2,8 +2,7 @@
 
 grafanaPlugin {
   pname = "victoriametrics-logs-datasource";
-  version = "0.33.1";
-  zipHash = "sha256-c+fON5rpqc5v25eOXW1D9nAptMPk2XDxyo9/RhfzMcU=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Grafana datasource for VictoriaLogs";
     license = lib.licenses.asl20;
@@ -11,6 +10,5 @@ grafanaPlugin {
       samw
       shawn8901
     ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/sources.toml
new file mode 100644
index 000000000000..f82e587b929a
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "0.33.1"
+
+[packages."any"]
+hash = "sha256-c+fON5rpqc5v25eOXW1D9nAptMPk2XDxyo9/RhfzMcU="
+url = "https://grafana.com/api/plugins/victoriametrics-logs-datasource/versions/0.33.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
index dc5c66288230..b8e95f09f629 100644
--- a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "victoriametrics-metrics-datasource";
-  version = "0.26.1";
-  zipHash = "sha256-ePx95Wz5sTLBYu8b+TMhIrpKbRHaDZgudtvgyyUXTGs=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "VictoriaMetrics metrics datasource for Grafana";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.shawn8901 ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/sources.toml
new file mode 100644
index 000000000000..46c5eca76dcf
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "0.26.1"
+
+[packages."any"]
+hash = "sha256-ePx95Wz5sTLBYu8b+TMhIrpKbRHaDZgudtvgyyUXTGs="
+url = "https://grafana.com/api/plugins/victoriametrics-metrics-datasource/versions/0.26.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix
index 4beded4f79c8..f111940e1c05 100644
--- a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "volkovlabs-echarts-panel";
-  version = "7.2.5";
-  zipHash = "sha256-5J9SDu+S85HRHHepT1UDtUBFHp51XamsXLNVOo5ds7U=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Visualization panel for Grafana that allows you to incorporate the popular Apache ECharts library into your Grafana dashboard";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/sources.toml
new file mode 100644
index 000000000000..6c66c9daebf8
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "7.2.5"
+
+[packages."any"]
+hash = "sha256-5J9SDu+S85HRHHepT1UDtUBFHp51XamsXLNVOo5ds7U="
+url = "https://grafana.com/api/plugins/volkovlabs-echarts-panel/versions/7.2.5/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/default.nix
index 4a01e7a37eb3..3ed15e41c86f 100644
--- a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "volkovlabs-form-panel";
-  version = "6.3.5";
-  zipHash = "sha256-bMqxVx0RiMWKMJ9XM2uQpZr1Fz8EOaCs9WW9hZ3AiFs=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Plugin that allows inserting and updating application data, as well as modifying configuration directly from your Grafana dashboard";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/sources.toml
new file mode 100644
index 000000000000..40d96ff482f8
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-form-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "6.3.5"
+
+[packages."any"]
+hash = "sha256-bMqxVx0RiMWKMJ9XM2uQpZr1Fz8EOaCs9WW9hZ3AiFs="
+url = "https://grafana.com/api/plugins/volkovlabs-form-panel/versions/6.3.5/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/default.nix
index 3cc607729bda..f1ce7355aaec 100644
--- a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "volkovlabs-rss-datasource";
-  version = "4.4.1";
-  zipHash = "sha256-SaSzrtAiB97IM2se1RLBkkpZeFjMmvS9o5Si2aGOv+c=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Plugin for Grafana that retrieves RSS/Atom feeds and allows visualizing them using Dynamic Text and other panels";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/sources.toml
new file mode 100644
index 000000000000..d0e230e71010
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-rss-datasource/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "4.4.1"
+
+[packages."any"]
+hash = "sha256-SaSzrtAiB97IM2se1RLBkkpZeFjMmvS9o5Si2aGOv+c="
+url = "https://grafana.com/api/plugins/volkovlabs-rss-datasource/versions/4.4.1/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix
index da5e64159391..b75a44fb7ab9 100644
--- a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "volkovlabs-variable-panel";
-  version = "5.2.0";
-  zipHash = "sha256-MzxKOJhDc0qogIPCnhf5bG/GcSzT6RbwYxU81Qj/NO8=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Variable panel allows you to have dashboard filters in a separate panel which you can place anywhere on the dashboard";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/sources.toml b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/sources.toml
new file mode 100644
index 000000000000..7c7124353f74
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/sources.toml
@@ -0,0 +1,6 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "5.2.0"
+
+[packages."any"]
+hash = "sha256-MzxKOJhDc0qogIPCnhf5bG/GcSzT6RbwYxU81Qj/NO8="
+url = "https://grafana.com/api/plugins/volkovlabs-variable-panel/versions/5.2.0/download"
diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
index 2c836f7d1932..fd5f20c3d0e2 100644
--- a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
@@ -2,12 +2,10 @@
 
 grafanaPlugin {
   pname = "yesoreyeram-infinity-datasource";
-  version = "4.1.0";
-  zipHash = "sha256-E3CBS3xVqdBJq4ylHaFmX75INZjI0fk6RX4yYNL1IhI=";
+  inherit (lib.importTOML ./sources.toml) version packages;
   meta = {
     description = "Visualize data from JSON, CSV, XML, GraphQL and HTML endpoints in Grafana";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nagisa ];
-    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/sources.toml b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/sources.toml
new file mode 100644
index 000000000000..b99fd9568f05
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/sources.toml
@@ -0,0 +1,30 @@
+# Generated by update-grafana-plugin.sh. Do not manually edit.
+version = "4.1.0"
+
+[packages."any"]
+hash = "sha256-E3CBS3xVqdBJq4ylHaFmX75INZjI0fk6RX4yYNL1IhI="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download"
+
+[packages."darwin-amd64"]
+hash = "sha256-JHcMnoB97FQrsNsSEB2o3SHnh8OsgbgJEESFmdrjADw="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download?os=darwin&arch=amd64"
+
+[packages."darwin-arm64"]
+hash = "sha256-9f7hCpR15fi1Az1VT1sK/HNqk8kB77O88etZnnh8pq0="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download?os=darwin&arch=arm64"
+
+[packages."linux-amd64"]
+hash = "sha256-pzgHZ2abzFzyKvBIQOTzlirus+AUTE0/VfP2zYnL06I="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download?os=linux&arch=amd64"
+
+[packages."linux-arm"]
+hash = "sha256-Yq9+j5QyjHrMKxEUJBWYrBQojUjqPURQ0Qs0XTp6GKw="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download?os=linux&arch=arm"
+
+[packages."linux-arm64"]
+hash = "sha256-1fZ7v7mkleROOessTSbLB6wQH2HLMbhJdVGiqaaC/pg="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download?os=linux&arch=arm64"
+
+[packages."windows-amd64"]
+hash = "sha256-q6xliKWfMN4B7rx69F7zQfu0XsnEpc0PkohSTxnqelw="
+url = "https://grafana.com/api/plugins/yesoreyeram-infinity-datasource/versions/4.1.0/download?os=windows&arch=amd64"
