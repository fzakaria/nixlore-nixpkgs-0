From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/parsedmarc: Switch from Elasticsearch to OpenSearch
Date: Wed, 23 Sep 2026 18:14:33 +0000
Message-ID: <566282.patch.fe89cded6fa0@nixpkgs.nixlore.dev>
In-Reply-To: <566282@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282/commits/fe89cded6fa0d57fdeeab5dfca9a29bda62b17e7
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to OpenSearch, an open source and compatible fork of
Elasticsearch, as the default locally deployed search engine. This
means it's once again possible to run parsedmarc without unfree
packages and the tests should therefore run in CI.
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../modules/services/monitoring/parsedmarc.md |  8 +-
 .../services/monitoring/parsedmarc.nix        | 73 +++++++++----------
 nixos/tests/parsedmarc/default.nix            | 26 +++----
 .../python-modules/parsedmarc/default.nix     | 19 +++--
 5 files changed, 63 insertions(+), 65 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 42ae0a200831..0522c70e6df8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -251,6 +251,8 @@
 
 - The Mullvad VPN service now has a separate toggle to enable the Mullvad VPN graphical user interface. If you have previously used Mullvad on a desktop by setting `services.mullvad-vpn.package` to `pkgs.mullvad-vpn`, you should now **unset that option**, and enable `services.mullvad-vpn.gui.enable`. The VPN will not work if `services.mullvad-vpn.package` is set to `pkgs.mullvad-vpn`, as `pkgs.mullvad-vpn` no longer contains the Mullvad Daemon; please ensure that `services.mullvad-vpn.package` is set to `pkgs.mullvad`, regardless if you plan to enable the graphical user interface or not.
 
+- The [`parsedmarc`](#module-services-parsedmarc) module has switched its default search engine from Elasticsearch to OpenSearch. The `services.parsedmarc.provision.elasticsearch` option has been replaced by [`services.parsedmarc.provision.opensearch`](#opt-services.parsedmarc.provision.opensearch).
+
 - TUI command of `tracexec` now allocates a pseudo terminal by default. Use `--no-tty` to run without one and redirect the tracee's stdin, stdout, and
   stderr to `/dev/null`. eBPF system-wide tracing continues to run without a pseudo terminal automatically. The old `-t/--tty` parameter is removed.
 
diff --git a/nixos/modules/services/monitoring/parsedmarc.md b/nixos/modules/services/monitoring/parsedmarc.md
index 077988ff6278..be4109d6603b 100644
--- a/nixos/modules/services/monitoring/parsedmarc.md
+++ b/nixos/modules/services/monitoring/parsedmarc.md
@@ -2,12 +2,12 @@
 [parsedmarc](https://domainaware.github.io/parsedmarc/) is a service
 which parses incoming [DMARC](https://dmarc.org/) reports and stores
 or sends them to a downstream service for further analysis. In
-combination with Elasticsearch, Grafana and the included Grafana
+combination with OpenSearch, Grafana and the included Grafana
 dashboard, it provides a handy overview of DMARC reports over time.
 
 ## Basic usage {#module-services-parsedmarc-basic-usage}
 A very minimal setup which reads incoming reports from an external
-email address and saves them to a local Elasticsearch instance looks
+email address and saves them to a local OpenSearch instance looks
 like this:
 
 ```nix
@@ -57,7 +57,7 @@ configured in the domain's dmarc policy is
 The reports can be visualized and summarized with parsedmarc's
 official Grafana dashboard. For all views to work, and for the data to
 be complete, GeoIP databases are also required. The following example
-shows a basic deployment where the provisioned Elasticsearch instance
+shows a basic deployment where the provisioned OpenSearch instance
 is automatically added as a Grafana datasource, and the dashboard is
 added to Grafana as well.
 
@@ -104,7 +104,7 @@ added to Grafana as well.
     recommendedOptimisation = true;
     recommendedGzipSettings = true;
     recommendedProxySettings = true;
-    upstreams.grafana.servers."unix:/${config.services.grafana.socket}" = { };
+    upstreams.grafana.servers."unix:/${config.services.grafana.settings.server.socket}" = { };
     virtualHosts.${url} = {
       root = config.services.grafana.staticRootPath;
       enableACME = true;
diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index ea3bb4ea2b52..2479a7cb70b4 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -38,6 +38,12 @@ let
     ;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "parsedmarc" "provision" "elasticsearch" ]
+      "Provisioning Elasticsearch is no longer supported. Use `services.parsedmarc.provision.opensearch' instead or manage Elasticsearch manually."
+    )
+  ];
+
   options.services.parsedmarc = {
 
     enable = lib.mkEnableOption ''
@@ -99,27 +105,27 @@ in
         '';
       };
 
-      elasticsearch = lib.mkOption {
+      opensearch = lib.mkOption {
         type = lib.types.bool;
         default = true;
         description = ''
-          Whether to set up and use a local instance of Elasticsearch.
+          Whether to set up and use a local instance of OpenSearch.
         '';
       };
 
       grafana = {
         datasource = lib.mkOption {
           type = lib.types.bool;
-          default = cfg.provision.elasticsearch && config.services.grafana.enable;
+          default = cfg.provision.opensearch && config.services.grafana.enable;
           defaultText = lib.literalExpression ''
-            config.${opt.provision.elasticsearch} && config.${options.services.grafana.enable}
+            config.${opt.provision.opensearch} && config.${options.services.grafana.enable}
           '';
-          apply = x: x && cfg.provision.elasticsearch;
+          apply = x: x && cfg.provision.opensearch;
           description = ''
-            Whether the automatically provisioned Elasticsearch
+            Whether the automatically provisioned OpenSearch
             instance should be added as a grafana datasource. Has no
             effect unless
-            [](#opt-services.parsedmarc.provision.elasticsearch)
+            [](#opt-services.parsedmarc.provision.opensearch)
             is also enabled.
           '';
         };
@@ -180,7 +186,7 @@ in
               type = lib.types.bool;
               default = true;
               description = ''
-                Save aggregate report data to Elasticsearch and/or Splunk.
+                Save aggregate report data to OpenSearch and/or Splunk.
               '';
             };
 
@@ -188,7 +194,7 @@ in
               type = lib.types.bool;
               default = true;
               description = ''
-                Save forensic report data to Elasticsearch and/or Splunk.
+                Save forensic report data to OpenSearch and/or Splunk.
               '';
             };
           };
@@ -325,14 +331,13 @@ in
             };
           };
 
-          elasticsearch = {
+          opensearch = {
             hosts = lib.mkOption {
               default = [ ];
               type = with lib.types; listOf str;
               apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
               description = ''
-                A list of Elasticsearch hosts to push parsed reports
-                to.
+                A list of OpenSearch hosts to push parsed reports to.
               '';
             };
 
@@ -340,8 +345,7 @@ in
               type = with lib.types; nullOr str;
               default = null;
               description = ''
-                Username to use when connecting to Elasticsearch, if
-                required.
+                Username to use when connecting to OpenSearch, if required.
               '';
             };
 
@@ -349,8 +353,7 @@ in
               type = with lib.types; nullOr (either path (attrsOf path));
               default = null;
               description = ''
-                The password to use when connecting to Elasticsearch,
-                if required.
+                The password to use when connecting to OpenSearch, if required.
 
                 Always handled as a secret whether the value is
                 wrapped in a `{ _secret = ...; }`
@@ -405,7 +408,7 @@ in
       in
       map deprecationWarning (builtins.filter hasImapOpt movedOptions);
 
-    services.elasticsearch.enable = lib.mkDefault cfg.provision.elasticsearch;
+    services.opensearch.enable = lib.mkDefault cfg.provision.opensearch;
 
     services.geoipupdate = lib.mkIf cfg.provision.geoIp {
       enable = true;
@@ -437,6 +440,7 @@ in
       declarativePlugins =
         with pkgs.grafanaPlugins;
         lib.mkIf cfg.provision.grafana.dashboard [
+          grafana-opensearch-datasource
           grafana-worldmap-panel
           grafana-piechart-panel
         ];
@@ -445,42 +449,33 @@ in
         enable = cfg.provision.grafana.datasource || cfg.provision.grafana.dashboard;
         datasources.settings.datasources =
           let
-            esVersion = lib.getVersion config.services.elasticsearch.package;
-          in
-          lib.mkIf cfg.provision.grafana.datasource [
-            {
-              name = "dmarc-ag";
-              type = "elasticsearch";
+            mkSource = name: {
+              inherit name;
+              type = "grafana-opensearch-datasource";
               access = "proxy";
               url = "http://localhost:9200";
               jsonData = {
+                inherit (config.services.opensearch.package) version;
                 timeField = "date_range";
-                inherit esVersion;
               };
-            }
-            {
-              name = "dmarc-fo";
-              type = "elasticsearch";
-              access = "proxy";
-              url = "http://localhost:9200";
-              jsonData = {
-                timeField = "date_range";
-                inherit esVersion;
-              };
-            }
+            };
+          in
+          lib.mkIf cfg.provision.grafana.datasource [
+            (mkSource "dmarc-ag")
+            (mkSource "dmarc-fo")
           ];
         dashboards.settings.providers = lib.mkIf cfg.provision.grafana.dashboard [
           {
             name = "parsedmarc";
-            options.path = "${pkgs.parsedmarc.dashboard}";
+            options.path = "${pkgs.python3Packages.parsedmarc.dashboard}";
           }
         ];
       };
     };
 
     services.parsedmarc.settings = lib.mkMerge [
-      (lib.mkIf cfg.provision.elasticsearch {
-        elasticsearch = {
+      (lib.mkIf cfg.provision.opensearch {
+        opensearch = {
           hosts = [ "http://localhost:9200" ];
           ssl = false;
         };
@@ -535,7 +530,7 @@ in
         after = [
           "postfix.service"
           "dovecot2.service"
-          "elasticsearch.service"
+          "opensearch.service"
         ];
         path = with pkgs; [
           replace-secret
diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
index 162d8b315a8b..7b67dac0afba 100644
--- a/nixos/tests/parsedmarc/default.nix
+++ b/nixos/tests/parsedmarc/default.nix
@@ -93,8 +93,7 @@ in
     testScript =
       { nodes, ... }:
       let
-        esPort = toString nodes.parsedmarc.services.elasticsearch.port;
-        valueObject = lib.optionalString (lib.versionAtLeast nodes.parsedmarc.services.elasticsearch.package.version "7") ".value";
+        osPort = toString nodes.parsedmarc.services.opensearch.settings."http.port";
       in
       ''
         parsedmarc.start()
@@ -102,19 +101,19 @@ in
         parsedmarc.wait_for_unit("dovecot2.service")
         parsedmarc.wait_for_unit("parsedmarc.service")
         parsedmarc.wait_until_succeeds(
-            "curl -sS -f http://localhost:${esPort}"
+            "curl -sS -f http://localhost:${osPort}"
         )
 
         parsedmarc.fail(
-            "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+            "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
             + " | tee /dev/console"
-            + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+            + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
         )
         parsedmarc.succeed("send-email")
         parsedmarc.wait_until_succeeds(
-            "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+            "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
             + " | tee /dev/console"
-            + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+            + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
         )
       '';
   };
@@ -204,8 +203,7 @@ in
       testScript =
         { nodes, ... }:
         let
-          esPort = toString nodes.parsedmarc.services.elasticsearch.port;
-          valueObject = lib.optionalString (lib.versionAtLeast nodes.parsedmarc.services.elasticsearch.package.version "7") ".value";
+          osPort = toString nodes.parsedmarc.services.opensearch.settings."http.port";
         in
         ''
           mail.start()
@@ -215,19 +213,19 @@ in
           parsedmarc.start()
           parsedmarc.wait_for_unit("parsedmarc.service")
           parsedmarc.wait_until_succeeds(
-              "curl -sS -f http://localhost:${esPort}"
+              "curl -sS -f http://localhost:${osPort}"
           )
 
           parsedmarc.fail(
-              "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+              "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
               + " | tee /dev/console"
-              + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+              + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
           )
           mail.succeed("send-email")
           parsedmarc.wait_until_succeeds(
-              "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+              "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
               + " | tee /dev/console"
-              + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+              + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
           )
         '';
     };
diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 976ea957ef8c..5829322adeec 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchurl,
 
   # build-system
   hatchling,
@@ -37,17 +36,16 @@
   pytestCheckHook,
 }:
 
-let
-  dashboard = fetchurl {
-    url = "https://raw.githubusercontent.com/domainaware/parsedmarc/77331b55c54cb3269205295bd57d0ab680638964/grafana/Grafana-DMARC_Reports.json";
-    sha256 = "0wbihyqbb4ndjg79qs8088zgrcg88km8khjhv2474y7nzjzkf43i";
-  };
-in
 buildPythonPackage (finalAttrs: {
   pname = "parsedmarc";
   version = "11.0.2";
   pyproject = true;
 
+  outputs = [
+    "out"
+    "dashboard"
+  ];
+
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "parsedmarc";
@@ -58,6 +56,12 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'requires_python = ">=3.10,<3.15"' ""
+
+    substituteInPlace dashboards/grafana/Grafana-DMARC_Reports.json \
+      --replace-fail elasticsearch grafana-opensearch-datasource \
+      --replace-fail Elasticsearch OpenSearch
+
+    install -D dashboards/grafana/Grafana-DMARC_Reports.json $dashboard/DMARC_Reports.json
   '';
 
   build-system = [
@@ -114,7 +118,6 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "parsedmarc" ];
 
   passthru = {
-    inherit dashboard;
     tests = nixosTests.parsedmarc;
   };
 
