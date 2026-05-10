From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elk: 7.x -> 9.4.0 (elasticsearch, logstash, beats); drop journalbeat
Date: Sun, 10 May 2026 19:51:12 +0000
Message-ID: <518825.patch.d33d3f6d42b8@nixpkgs.nixlore.dev>
In-Reply-To: <518825@nixpkgs.nixlore.dev>
References: <518825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518825/commits/d33d3f6d42b8eecfddc874cd226220b013516474
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-sonnet-4-7

Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/modules/services/logging/filebeat.nix   |   4 +-
 nixos/modules/services/logging/heartbeat.nix  |   2 +-
 .../modules/services/logging/journalbeat.nix  |  93 +------
 .../services/monitoring/metricbeat.nix        |   2 +-
 .../modules/services/search/elasticsearch.nix |   8 +-
 nixos/tests/elk.nix                           | 243 +++++++-----------
 pkgs/by-name/el/elasticsearch9/package.nix    | 112 ++++++++
 pkgs/by-name/lo/logstash9/package.nix         |  89 +++++++
 pkgs/misc/logging/beats/7.x.nix               |  85 ------
 pkgs/misc/logging/beats/9.x.nix               |  90 +++++++
 pkgs/servers/search/elasticsearch/plugins.nix | 112 ++------
 pkgs/tools/misc/logstash/7.x.nix              |  90 -------
 pkgs/top-level/aliases.nix                    |   9 +
 pkgs/top-level/all-packages.nix               |  43 +---
 14 files changed, 448 insertions(+), 534 deletions(-)
 create mode 100644 pkgs/by-name/el/elasticsearch9/package.nix
 create mode 100644 pkgs/by-name/lo/logstash9/package.nix
 delete mode 100644 pkgs/misc/logging/beats/7.x.nix
 create mode 100644 pkgs/misc/logging/beats/9.x.nix
 delete mode 100644 pkgs/tools/misc/logstash/7.x.nix

diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
index 53a00be860d7..d05abd93000f 100644
--- a/nixos/modules/services/logging/filebeat.nix
+++ b/nixos/modules/services/logging/filebeat.nix
@@ -29,7 +29,7 @@ in
       enable = mkEnableOption "filebeat";
 
       package = mkPackageOption pkgs "filebeat" {
-        example = "filebeat7";
+        example = "filebeat9";
       };
 
       inputs = mkOption {
@@ -72,7 +72,7 @@ in
         );
         example = literalExpression ''
           {
-            journald.id = "everything";  # Only for filebeat7
+            journald.id = "everything";
             log = {
               enabled = true;
               paths = [
diff --git a/nixos/modules/services/logging/heartbeat.nix b/nixos/modules/services/logging/heartbeat.nix
index 8cc99e84c9bf..d53742984a56 100644
--- a/nixos/modules/services/logging/heartbeat.nix
+++ b/nixos/modules/services/logging/heartbeat.nix
@@ -23,7 +23,7 @@ in
       enable = lib.mkEnableOption "heartbeat, uptime monitoring";
 
       package = lib.mkPackageOption pkgs "heartbeat" {
-        example = "heartbeat7";
+        example = "heartbeat9";
       };
 
       name = lib.mkOption {
diff --git a/nixos/modules/services/logging/journalbeat.nix b/nixos/modules/services/logging/journalbeat.nix
index acd178234ab7..daf12bbba8b7 100644
--- a/nixos/modules/services/logging/journalbeat.nix
+++ b/nixos/modules/services/logging/journalbeat.nix
@@ -1,89 +1,8 @@
+{ lib, ... }:
 {
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.journalbeat;
-
-  journalbeatYml = pkgs.writeText "journalbeat.yml" ''
-    name: ${cfg.name}
-    tags: ${builtins.toJSON cfg.tags}
-
-    ${cfg.extraConfig}
-  '';
-
-in
-{
-  options = {
-
-    services.journalbeat = {
-
-      enable = lib.mkEnableOption "journalbeat";
-
-      package = lib.mkPackageOption pkgs "journalbeat" { };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "journalbeat";
-        description = "Name of the beat";
-      };
-
-      tags = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        default = [ ];
-        description = "Tags to place on the shipped log messages";
-      };
-
-      stateDir = lib.mkOption {
-        type = lib.types.str;
-        default = "journalbeat";
-        description = ''
-          Directory below `/var/lib/` to store journalbeat's
-          own logs and other data. This directory will be created automatically
-          using systemd's StateDirectory mechanism.
-        '';
-      };
-
-      extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = "Any other configuration options you want to add";
-      };
-
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion = !lib.hasPrefix "/" cfg.stateDir;
-        message =
-          "The option services.journalbeat.stateDir shouldn't be an absolute directory."
-          + " It should be a directory relative to /var/lib/.";
-      }
-    ];
-
-    systemd.services.journalbeat = {
-      description = "Journalbeat log shipper";
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "elasticsearch.service" ];
-      after = [ "elasticsearch.service" ];
-      serviceConfig = {
-        StateDirectory = cfg.stateDir;
-        ExecStartPre = [
-          "${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.stateDir}/data"
-          "${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.stateDir}/logs"
-        ];
-        ExecStart = ''
-          ${cfg.package}/bin/journalbeat \
-            -c ${journalbeatYml} \
-            -path.data /var/lib/${cfg.stateDir}/data \
-            -path.logs /var/lib/${cfg.stateDir}/logs'';
-        Restart = "always";
-      };
-    };
-  };
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "journalbeat" "enable" ]
+      "'services.journalbeat' has been removed; journalbeat was deprecated upstream in 7.15. Use 'services.filebeat' with the journald input instead."
+    )
+  ];
 }
diff --git a/nixos/modules/services/monitoring/metricbeat.nix b/nixos/modules/services/monitoring/metricbeat.nix
index b3ff2ce85910..0775b216138a 100644
--- a/nixos/modules/services/monitoring/metricbeat.nix
+++ b/nixos/modules/services/monitoring/metricbeat.nix
@@ -27,7 +27,7 @@ in
       enable = mkEnableOption "metricbeat";
 
       package = mkPackageOption pkgs "metricbeat" {
-        example = "metricbeat7";
+        example = "metricbeat9";
       };
 
       modules = mkOption {
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 7813f154ecd6..169b695fe16a 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -10,17 +10,19 @@ with lib;
 let
   cfg = config.services.elasticsearch;
 
-  es7 = builtins.compareVersions cfg.package.version "7" >= 0;
-
   esConfig = ''
     network.host: ${cfg.listenAddress}
     cluster.name: ${cfg.cluster_name}
     ${lib.optionalString cfg.single_node "discovery.type: single-node"}
-    ${lib.optionalString (cfg.single_node && es7) "gateway.auto_import_dangling_indices: true"}
 
     http.port: ${toString cfg.port}
     transport.port: ${toString cfg.tcp_port}
 
+    xpack.security.enabled: false
+    xpack.security.enrollment.enabled: false
+    xpack.security.http.ssl.enabled: false
+    xpack.security.transport.ssl.enabled: false
+
     ${cfg.extraConf}
   '';
 
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index d10eb1192c89..bf10ac98f22a 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -1,6 +1,4 @@
-# To run the test on the unfree ELK use the following command:
-# cd path/to/nixpkgs
-# NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.elk.unfree.ELK-7
+# NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.elk.ELK-9
 
 {
   system ? builtins.currentSystem,
@@ -24,7 +22,7 @@ let
       };
       nodes = {
         one =
-          { pkgs, lib, ... }:
+          { pkgs, ... }:
           {
             # Not giving the machine at least 2060MB results in elasticsearch failing with the following error:
             #
@@ -45,22 +43,6 @@ let
 
             services = {
 
-              journalbeat = {
-                enable = elk ? journalbeat;
-                package = elk.journalbeat;
-                extraConfig = pkgs.lib.mkOptionDefault ''
-                  logging:
-                    to_syslog: true
-                    level: warning
-                    metrics.enabled: false
-                  output.elasticsearch:
-                    hosts: [ "127.0.0.1:9200" ]
-                  journalbeat.inputs:
-                  - paths: []
-                    seek: cursor
-                '';
-              };
-
               filebeat = {
                 enable = elk ? filebeat;
                 package = elk.filebeat;
@@ -168,131 +150,106 @@ let
       };
 
       passthru.elkPackages = elk;
-      testScript =
-        let
-          valueObject = lib.optionalString (lib.versionAtLeast elk.elasticsearch.version "7") ".value";
-        in
-        ''
-          import json
-
-
-          def expect_hits(message):
-              dictionary = {"query": {"match": {"message": message}}}
-              return (
-                  "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
-                  + "-H 'Content-Type: application/json' "
-                  + "-d '{}' ".format(json.dumps(dictionary))
-                  + " | tee /dev/console"
-                  + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
-              )
-
-
-          def expect_no_hits(message):
-              dictionary = {"query": {"match": {"message": message}}}
-              return (
-                  "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
-                  + "-H 'Content-Type: application/json' "
-                  + "-d '{}' ".format(json.dumps(dictionary))
-                  + " | tee /dev/console"
-                  + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} == 0 end'"
-              )
-
-
-          def has_metricbeat():
-              dictionary = {"query": {"match": {"event.dataset": {"query": "system.cpu"}}}}
-              return (
-                  "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
-                  + "-H 'Content-Type: application/json' "
-                  + "-d '{}' ".format(json.dumps(dictionary))
-                  + " | tee /dev/console"
-                  + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
-              )
-
-
-          start_all()
-
-          one.wait_for_unit("elasticsearch.service")
-          one.wait_for_open_port(9200)
-
-          # Continue as long as the status is not "red". The status is probably
-          # "yellow" instead of "green" because we are using a single elasticsearch
-          # node which elasticsearch considers risky.
-          #
-          # TODO: extend this test with multiple elasticsearch nodes
-          #       and see if the status turns "green".
-          one.wait_until_succeeds(
-              "curl --silent --show-error --fail-with-body '${esUrl}/_cluster/health'"
-              + " | jq -es 'if . == [] then null else .[] | .status != \"red\" end'"
-          )
-
-          with subtest("Perform some simple logstash tests"):
-              one.wait_for_unit("logstash.service")
-              one.wait_until_succeeds("cat /tmp/logstash.out | grep flowers")
-              one.wait_until_succeeds("cat /tmp/logstash.out | grep -v dragons")
-
-          with subtest("Metricbeat is running"):
-              one.wait_for_unit("metricbeat.service")
-
-          with subtest("Metricbeat metrics arrive in elasticsearch"):
-              one.wait_until_succeeds(has_metricbeat())
-
-          with subtest("Logstash messages arive in elasticsearch"):
-              one.wait_until_succeeds(expect_hits("flowers"))
-              one.wait_until_succeeds(expect_no_hits("dragons"))
-
-        ''
-        + lib.optionalString (elk ? journalbeat) ''
-          with subtest(
-              "A message logged to the journal is ingested by elasticsearch via journalbeat"
-          ):
-              one.wait_for_unit("journalbeat.service")
-              one.execute("echo 'Supercalifragilisticexpialidocious' | systemd-cat")
-              one.wait_until_succeeds(
-                  expect_hits("Supercalifragilisticexpialidocious")
-              )
-        ''
-        + lib.optionalString (elk ? filebeat) ''
-          with subtest(
-              "A message logged to the journal is ingested by elasticsearch via filebeat"
-          ):
-              one.wait_for_unit("filebeat.service")
-              one.execute("echo 'Superdupercalifragilisticexpialidocious' | systemd-cat")
-              one.wait_until_succeeds(
-                  expect_hits("Superdupercalifragilisticexpialidocious")
-              )
-              one.execute(
-                  "echo 'SuperdupercalifragilisticexpialidociousIndeed' >> /var/lib/filebeat/test"
-              )
-              one.wait_until_succeeds(
-                  expect_hits("SuperdupercalifragilisticexpialidociousIndeed")
-              )
-        ''
-        + lib.optionalString (elk ? elasticsearch-curator) ''
-          with subtest("Elasticsearch-curator works"):
-              one.systemctl("stop logstash")
-              one.systemctl("start elasticsearch-curator")
-              one.wait_until_succeeds(
-                  '! curl --silent --show-error --fail-with-body "${esUrl}/_cat/indices" | grep logstash | grep ^'
-              )
-        '';
+      testScript = ''
+        import json
+
+
+        def expect_hits(message):
+            dictionary = {"query": {"match": {"message": message}}}
+            return (
+                "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
+                + "-H 'Content-Type: application/json' "
+                + "-d '{}' ".format(json.dumps(dictionary))
+                + " | tee /dev/console"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
+            )
+
+
+        def expect_no_hits(message):
+            dictionary = {"query": {"match": {"message": message}}}
+            return (
+                "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
+                + "-H 'Content-Type: application/json' "
+                + "-d '{}' ".format(json.dumps(dictionary))
+                + " | tee /dev/console"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value == 0 end'"
+            )
+
+
+        def has_metricbeat():
+            dictionary = {"query": {"match": {"event.dataset": {"query": "system.cpu"}}}}
+            return (
+                "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
+                + "-H 'Content-Type: application/json' "
+                + "-d '{}' ".format(json.dumps(dictionary))
+                + " | tee /dev/console"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
+            )
+
+
+        start_all()
+
+        one.wait_for_unit("elasticsearch.service")
+        one.wait_for_open_port(9200)
+
+        # Continue as long as the status is not "red". The status is probably
+        # "yellow" instead of "green" because we are using a single elasticsearch
+        # node which elasticsearch considers risky.
+        #
+        # TODO: extend this test with multiple elasticsearch nodes
+        #       and see if the status turns "green".
+        one.wait_until_succeeds(
+            "curl --silent --show-error --fail-with-body '${esUrl}/_cluster/health'"
+            + " | jq -es 'if . == [] then null else .[] | .status != \"red\" end'"
+        )
+
+        with subtest("Perform some simple logstash tests"):
+            one.wait_for_unit("logstash.service")
+            one.wait_until_succeeds("cat /tmp/logstash.out | grep flowers")
+            one.wait_until_succeeds("cat /tmp/logstash.out | grep -v dragons")
+
+        with subtest("Metricbeat is running"):
+            one.wait_for_unit("metricbeat.service")
+
+        with subtest("Metricbeat metrics arrive in elasticsearch"):
+            one.wait_until_succeeds(has_metricbeat())
+
+        with subtest("Logstash messages arive in elasticsearch"):
+            one.wait_until_succeeds(expect_hits("flowers"))
+            one.wait_until_succeeds(expect_no_hits("dragons"))
+
+      ''
+      + lib.optionalString (elk ? filebeat) ''
+        with subtest(
+            "A message logged to the journal is ingested by elasticsearch via filebeat"
+        ):
+            one.wait_for_unit("filebeat.service")
+            one.execute("echo 'Superdupercalifragilisticexpialidocious' | systemd-cat")
+            one.wait_until_succeeds(
+                expect_hits("Superdupercalifragilisticexpialidocious")
+            )
+            one.execute(
+                "echo 'SuperdupercalifragilisticexpialidociousIndeed' >> /var/lib/filebeat/test"
+            )
+            one.wait_until_succeeds(
+                expect_hits("SuperdupercalifragilisticexpialidociousIndeed")
+            )
+      ''
+      + lib.optionalString (elk ? elasticsearch-curator) ''
+        with subtest("Elasticsearch-curator works"):
+            one.systemctl("stop logstash")
+            one.systemctl("start elasticsearch-curator")
+            one.wait_until_succeeds(
+                '! curl --silent --show-error --fail-with-body "${esUrl}/_cat/indices" | grep logstash | grep ^'
+            )
+      '';
     } { inherit pkgs system; };
 in
 {
-  # We currently only package upstream binaries.
-  # Feel free to package an SSPL licensed source-based package!
-  # ELK-7 = mkElkTest "elk-7-oss" {
-  #   name = "elk-7";
-  #   elasticsearch = pkgs.elasticsearch7-oss;
-  #   logstash      = pkgs.logstash7-oss;
-  #   filebeat      = pkgs.filebeat7;
-  #   metricbeat    = pkgs.metricbeat7;
-  # };
-  unfree = lib.dontRecurseIntoAttrs {
-    ELK-7 = mkElkTest "elk-7" {
-      elasticsearch = pkgs.elasticsearch7;
-      logstash = pkgs.logstash7;
-      filebeat = pkgs.filebeat7;
-      metricbeat = pkgs.metricbeat7;
-    };
+  ELK-9 = mkElkTest "elk-9" {
+    elasticsearch = pkgs.elasticsearch;
+    logstash = pkgs.logstash;
+    filebeat = pkgs.filebeat;
+    metricbeat = pkgs.metricbeat;
   };
 }
diff --git a/pkgs/by-name/el/elasticsearch9/package.nix b/pkgs/by-name/el/elasticsearch9/package.nix
new file mode 100644
index 000000000000..21b19145ef6b
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch9/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  bash,
+  jre_headless,
+  util-linuxMinimal,
+  gnugrep,
+  coreutils,
+  autoPatchelfHook,
+  zlib,
+}:
+
+let
+  info = lib.splitString "-" stdenv.hostPlatform.system;
+  arch = lib.elemAt info 0;
+  plat = lib.elemAt info 1;
+  hashes = {
+    x86_64-linux = "sha512-zK+WIkE01CNyBc2kFe2cBvhuhMvKeRCAFU+ieHl7jSQj+OWDkvRmGx0s9hTvMBMbjZFYQB0Gn9zrlLwTfBdNww==";
+    aarch64-linux = "sha512-SefL+xmrhdTTsb+b5tm68WCk0LCDoPqq7HC/F6KHKfDyTRNVChc5F1tThCOxt0TDgy21w4J5iH04SzDM/Thx1w==";
+    x86_64-darwin = "sha512-ZJu+vwAy9qKsPjaMtRHrcV16SagD0eIp/6voZpGGVaqPV8Mur/SxW0m4zLh6HaVEXppb48KOmKSVqQoxrASd3w==";
+    aarch64-darwin = "sha512-o88Np9UKwLHYe6w86lPDkdB9CHB2yeR5axWiIQflScF29aEKavq7Zu8hyQB/cnlpOGWp4o9lISAhwMo6yRmrmg==";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "elasticsearch";
+  version = "9.4.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/elasticsearch/${finalAttrs.pname}-${finalAttrs.version}-${plat}-${arch}.tar.gz";
+    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    bash
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
+
+  buildInputs = [
+    jre_headless
+    util-linuxMinimal
+    zlib
+  ];
+
+  runtimeDependencies = [ zlib ];
+
+  installPhase = ''
+            mkdir -p $out
+            cp -R bin config lib modules plugins $out
+
+            chmod +x $out/bin/*
+            find $out/bin -maxdepth 1 -type f -exec sed -i "1s|#!/bin/bash|#!${bash}/bin/bash|" {} +
+
+            substituteInPlace $out/bin/elasticsearch \
+              --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
+
+            substituteInPlace $out/bin/elasticsearch-env \
+              --replace 'ES_HOME=`dirname "$SCRIPT"`' \
+              'if [ -z "$ES_HOME" ]; then
+        ES_HOME=`dirname "$SCRIPT"`' \
+              --replace 'ES_HOME=`dirname "$ES_HOME"`
+
+    ' \
+              'ES_HOME=`dirname "$ES_HOME"`
+        fi
+    '
+
+            # All tool scripts source elasticsearch-env, which resolves the JDK.
+            # Inject the Nix JDK there so every script gets it without wrapProgram.
+            # Users can still override by setting ES_JAVA_HOME before invocation.
+            substituteInPlace $out/bin/elasticsearch-env \
+              --replace '# now set the path to java' \
+              'if [ -z "$ES_JAVA_HOME" ]; then ES_JAVA_HOME="${jre_headless}"; fi
+        # now set the path to java'
+
+            # Only the main launcher is exec'd directly and safe to wrap.
+            wrapProgram $out/bin/elasticsearch \
+              --prefix PATH : "${
+                lib.makeBinPath [
+                  util-linuxMinimal
+                  coreutils
+                  gnugrep
+                ]
+              }" \
+              --set ES_JAVA_HOME "${jre_headless}"
+  '';
+
+  meta = {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license =
+      with lib.licenses;
+      OR [
+        agpl3Only
+        elastic20
+        sspl
+      ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      kiara
+      basvandijk
+    ];
+  };
+})
diff --git a/pkgs/by-name/lo/logstash9/package.nix b/pkgs/by-name/lo/logstash9/package.nix
new file mode 100644
index 000000000000..1a03e0434a4b
--- /dev/null
+++ b/pkgs/by-name/lo/logstash9/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  bash,
+  nixosTests,
+  jre_headless,
+}:
+
+let
+  info = lib.splitString "-" stdenv.hostPlatform.system;
+  arch = lib.elemAt info 0;
+  plat = lib.elemAt info 1;
+  hashes = {
+    x86_64-linux = "sha512-8UquZIbgIjQjmZ5QWBpYGqZz1dUIIhF7g7JeU+1YYwP5w2ELEIxbOFoBtHFCcGvrH/85avUFOasRHXTuUbZXuw==";
+    aarch64-linux = "sha512-XjGPGiyQjmN9l1MCxSC21t7dlwIjb5tc7C0nsI3g6febwfl1JX3beKOm7y3SjGFawsNL5Ik2l/28jO2L+LjLbA==";
+    x86_64-darwin = "sha512-INPSNwXSL8r0BP8hh2fj3ReysAWdOSH3Hmk3Q40ZaONLykY2lv+qnHS21PCNdffJMcDyIrlTkNSJCdF3Chx4sw==";
+    aarch64-darwin = "sha512-OqEKV4vQR5qXqKMM3pOlkOTEisAt9KidH7pJlN+TIKZ1Qhb/pqACGMCEbQ1164v6UMHNkyRRtAnrAc6rMfrSVw==";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "9.4.0";
+  pname = "logstash";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/logstash/${finalAttrs.pname}-${finalAttrs.version}-${plat}-${arch}.tar.gz";
+    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
+  };
+
+  dontBuild = true;
+  dontPatchELF = true;
+  dontStrip = true;
+  dontPatchShebangs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    bash
+  ];
+
+  buildInputs = [
+    jre_headless
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r {vendor,lib,bin,config,logstash-core,logstash-core-plugin-api,x-pack} $out
+
+    sed -i "1s|#!/bin/bash|#!${bash}/bin/bash|" $out/bin/logstash $out/bin/logstash-plugin
+
+    wrapProgram $out/bin/logstash \
+       --set LS_JAVA_HOME "${jre_headless}"
+
+    wrapProgram $out/bin/logstash-plugin \
+       --set LS_JAVA_HOME "${jre_headless}"
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = {
+      elk = nixosTests.elk.ELK-9;
+    };
+  };
+
+  meta = {
+    description = "Data pipeline that helps you process logs and other event data from a variety of systems";
+    homepage = "https://www.elastic.co/products/logstash";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # source bundles dependencies as jars
+      binaryNativeCode # bundled jruby includes native code
+    ];
+    license =
+      with lib.licenses;
+      OR [
+        agpl3Only
+        elastic20
+        sspl
+      ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      basvandijk
+    ];
+  };
+})
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
deleted file mode 100644
index dcfc51edb400..000000000000
--- a/pkgs/misc/logging/beats/7.x.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  elk7Version,
-  buildGoModule,
-  libpcap,
-  nixosTests,
-  systemd,
-  config,
-}:
-
-let
-  beat =
-    package: extraArgs:
-    buildGoModule (
-      finalAttrs:
-      {
-        pname = package;
-        version = elk7Version;
-
-        src = fetchFromGitHub {
-          owner = "elastic";
-          repo = "beats";
-          tag = "v${finalAttrs.version}";
-          hash = "sha256-TzcKB1hIHe1LNZ59GcvR527yvYqPKNXPIhpWH2vyMTY=";
-        };
-
-        vendorHash = "sha256-JOCcceYYutC5MI+/lXBqcqiET+mcrG1e3kWySo3+NIk=";
-
-        subPackages = [ package ];
-
-        meta = {
-          homepage = "https://www.elastic.co/products/beats";
-          license = lib.licenses.asl20;
-          maintainers = with lib.maintainers; [
-            basvandijk
-            dfithian
-          ];
-          platforms = lib.platforms.linux;
-        }
-        // (extraArgs.meta or { });
-      }
-      // removeAttrs extraArgs [
-        "meta"
-      ]
-    );
-in
-rec {
-  auditbeat7 = beat "auditbeat" {
-    meta.description = "Lightweight shipper for audit data";
-  };
-  filebeat7 = beat "filebeat" {
-    meta.description = "Lightweight shipper for logfiles";
-    buildInputs = [ systemd ];
-    tags = [ "withjournald" ];
-    postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemd) ]} "$out/bin/filebeat"
-    '';
-  };
-  heartbeat7 = beat "heartbeat" {
-    meta.description = "Lightweight shipper for uptime monitoring";
-  };
-  metricbeat7 = beat "metricbeat" {
-    meta.description = "Lightweight shipper for metrics";
-    passthru.tests = lib.optionalAttrs config.allowUnfree (
-      assert metricbeat7.drvPath == nixosTests.elk.unfree.ELK-7.elkPackages.metricbeat.drvPath;
-      {
-        elk = nixosTests.elk.unfree.ELK-7;
-      }
-    );
-  };
-  packetbeat7 = beat "packetbeat" {
-    buildInputs = [ libpcap ];
-    meta.description = "Network packet analyzer that ships data to Elasticsearch";
-    meta.longDescription = ''
-      Packetbeat is an open source network packet analyzer that ships the
-      data to Elasticsearch.
-
-      Think of it like a distributed real-time Wireshark with a lot more
-      analytics features. The Packetbeat shippers sniff the traffic between
-      your application processes, parse on the fly protocols like HTTP, MySQL,
-      PostgreSQL, Redis or Thrift and correlate the messages into transactions.
-    '';
-  };
-}
diff --git a/pkgs/misc/logging/beats/9.x.nix b/pkgs/misc/logging/beats/9.x.nix
new file mode 100644
index 000000000000..439a16eb7e3c
--- /dev/null
+++ b/pkgs/misc/logging/beats/9.x.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  libpcap,
+  nixosTests,
+  systemd,
+}:
+
+let
+  beat =
+    package: extraArgs:
+    buildGoModule (
+      finalAttrs:
+      {
+        pname = package;
+        version = "9.4.0";
+
+        __structuredAttrs = true;
+
+        src = fetchFromGitHub {
+          owner = "elastic";
+          repo = "beats";
+          tag = "v${finalAttrs.version}";
+          hash = "sha256-LsIxM141blDowUwN6THmu/uZ+vlpgqWb26HnnPeQXCM=";
+        };
+
+        vendorHash = "sha256-alLKZFW+eFaU2jOMU97oL+GKr2puM/gzgzQ73eGYiFM=";
+
+        subPackages = [ package ];
+
+        meta = {
+          homepage = "https://www.elastic.co/products/beats";
+          license =
+            with lib.licenses;
+            OR [
+              agpl3Only
+              elastic20
+              sspl
+            ];
+          maintainers = with lib.maintainers; [
+            basvandijk
+            dfithian
+          ];
+          platforms = lib.platforms.linux;
+        }
+        // (extraArgs.meta or { });
+      }
+      // removeAttrs extraArgs [
+        "meta"
+      ]
+    );
+in
+{
+  auditbeat9 = beat "auditbeat" {
+    meta.description = "Lightweight shipper for audit data";
+  };
+  filebeat9 = beat "filebeat" {
+    meta.description = "Lightweight shipper for logfiles";
+    buildInputs = [ systemd ];
+    tags = [ "withjournald" ];
+    postFixup = ''
+      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemd) ]} "$out/bin/filebeat"
+    '';
+  };
+  heartbeat9 = beat "heartbeat" {
+    meta.description = "Lightweight shipper for uptime monitoring";
+  };
+  metricbeat9 = beat "metricbeat" {
+    meta.description = "Lightweight shipper for metrics";
+    passthru = {
+      tests = {
+        elk = nixosTests.elk.ELK-9;
+      };
+    };
+  };
+  packetbeat9 = beat "packetbeat" {
+    buildInputs = [ libpcap ];
+    meta.description = "Network packet analyzer that ships data to Elasticsearch";
+    meta.longDescription = ''
+      Packetbeat is an open source network packet analyzer that ships the
+      data to Elasticsearch.
+
+      Think of it like a distributed real-time Wireshark with a lot more
+      analytics features. The Packetbeat shippers sniff the traffic between
+      your application processes, parse on the fly protocols like HTTP, MySQL,
+      PostgreSQL, Redis or Thrift and correlate the messages into transactions.
+    '';
+  };
+}
diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index e432fc366296..7c5ee325d3f9 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -4,6 +4,7 @@
   stdenv,
   fetchurl,
   unzip,
+  bash,
   elasticsearch,
 }:
 
@@ -17,7 +18,7 @@ let
         mkdir -p $out/config
         mkdir -p $out/plugins
         ln -s ${elasticsearch}/lib ${elasticsearch}/modules $out
-        ES_HOME=$out ${elasticsearch}/bin/elasticsearch-plugin install --batch -v file://$src
+        ES_HOME=$out ${bash}/bin/bash ${elasticsearch}/bin/elasticsearch-plugin install --batch -v file://$src
         rm $out/lib $out/modules
       '',
       ...
@@ -31,7 +32,10 @@ let
         # Work around the "unpacker appears to have produced no directories"
         # case that happens when the archive doesn't have a subdirectory.
         sourceRoot = ".";
-        nativeBuildInputs = [ unzip ];
+        nativeBuildInputs = [
+          unzip
+          bash
+        ];
         meta = a.meta // {
           platforms = elasticsearch.meta.platforms;
           maintainers = a.meta.maintainers or [ ];
@@ -48,8 +52,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-HGHhcWj+6IWZ9kQCGJD7HmmvwqYV1zjN0tCsEpN4IAA="
+        if version == "9.4.0" then
+          "sha256-EdZPrnPAfSCMSLKNX1vnxRyCLtnOf6ckHQuQfSaWcAM="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -66,8 +70,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-j0WXuGmE3bRNBnDx/uWxfWrIUrdatDt52ASj8m3mrVg="
+        if version == "9.4.0" then
+          "sha256-4P9/QX6nSgKOLA3i5+co1/7TfuRrdCULYGZWm18tRy0="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -84,8 +88,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-X8b8z9LznJQ24aF9GugRuDz1c9buqT7QGS3jhuDbYBM="
+        if version == "9.4.0" then
+          "sha256-X/CtIbveQG8OHqbYEaPz3rGjNRQKE9/kzyZ49qedQDM="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -102,8 +106,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-0hHHkywdpjKqzZ9vFqQ9B2aLCky17AYzFcSiaz/zGSw="
+        if version == "9.4.0" then
+          "sha256-DPBIGoA75+QBXEW7Q5m5yrNF3uDdx5f3xK3+Aj+hx0s="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -120,8 +124,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-44p0Pn0mYKR5hWtC8jdaUbh9mbUGiHN9PK98ZT1jQFY="
+        if version == "9.4.0" then
+          "sha256-2N7joWUchvv14g1LIUPl/FYy9bCyYQ9S0IJwXzXBIrQ="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -132,87 +136,11 @@ in
     };
   };
 
-  ingest-attachment = esPlugin rec {
-    pluginName = "ingest-attachment";
-    version = esVersion;
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
-      hash =
-        if version == "7.17.27" then
-          "sha256-i+fGO7Ic2Wm/COfPGeRhiJ99Os+rLRYgs/pSepQr68g="
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-    };
-    meta = {
-      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/ingest-attachment";
-      description = "Ingest processor that uses Apache Tika to extract contents";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  repository-s3 = esPlugin rec {
-    pluginName = "repository-s3";
-    version = esVersion;
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${esVersion}.zip";
-      hash =
-        if version == "7.17.27" then
-          "sha256-o2T0Dd2RqVh99wDPJMEvpnEpFFjz0lQrN9yAVJfiSGY="
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-    };
-    meta = {
-      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/repository-s3";
-      description = "S3 repository plugin adds support for using AWS S3 as a repository for Snapshot/Restore";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  repository-gcs = esPlugin rec {
-    pluginName = "repository-gcs";
-    version = esVersion;
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${esVersion}.zip";
-      hash =
-        if version == "7.17.27" then
-          "sha256-CWyQuzf2fP9BSIUWL/jxkxrXwdvHyujEINDNhY3FKNI="
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-    };
-    meta = {
-      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/repository-gcs";
-      description = "GCS repository plugin adds support for using Google Cloud Storage as a repository for Snapshot/Restore";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  search-guard =
-    let
-      majorVersion = lib.head (builtins.splitVersion esVersion);
-    in
-    esPlugin rec {
-      pluginName = "search-guard";
-      version =
-        # https://docs.search-guard.com/latest/search-guard-versions
-        if esVersion == "7.17.27" then
-          "${esVersion}-53.10.0"
-        else
-          throw "unsupported version ${esVersion} for plugin ${pluginName}";
-      src =
-        if esVersion == "7.17.27" then
-          fetchurl {
-            url = "https://maven.search-guard.com/search-guard-suite-release/com/floragunn/search-guard-suite-plugin/${version}/search-guard-suite-plugin-${version}.zip";
-            hash = "sha256-M1yJ8OD+mDq2uEiK6pvsMxUQMrg6o5A4xEPX8nDt1Rs=";
-          }
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-      meta = {
-        homepage = "https://search-guard.com";
-        description = "Elasticsearch plugin that offers encryption, authentication, and authorisation";
-        license = lib.licenses.asl20;
-      };
-    };
 }
 // lib.optionalAttrs config.allowAliases {
   analysis-lemmagen = throw "elasticsearchPlugins.analysis-lemmagen has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+  ingest-attachment = throw "elasticsearchPlugins.ingest-attachment was merged into Elasticsearch core in 8.0 and no longer ships separately."; # Added 2026-05-09
+  repository-gcs = throw "elasticsearchPlugins.repository-gcs was merged into Elasticsearch core in 8.0 and no longer ships separately."; # Added 2026-05-09
+  repository-s3 = throw "elasticsearchPlugins.repository-s3 was merged into Elasticsearch core in 8.0 and no longer ships separately."; # Added 2026-05-09
+  search-guard = throw "elasticsearchPlugins.search-guard does not yet have a release compatible with Elasticsearch ${esVersion}; latest Search Guard FLX supports up to 9.3.x."; # Added 2026-05-12
 }
diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
deleted file mode 100644
index c61f8d86ac5a..000000000000
--- a/pkgs/tools/misc/logstash/7.x.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  config,
-  elk7Version,
-  enableUnfree ? true,
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  nixosTests,
-  jre,
-}:
-
-let
-  info = lib.splitString "-" stdenv.hostPlatform.system;
-  arch = lib.elemAt info 0;
-  plat = lib.elemAt info 1;
-  hashes =
-    if enableUnfree then
-      {
-        x86_64-linux = "sha512-9JzopnY43Osoy4/0G9gxJYlbCl1a9Qy2pL4GL1uyjJ3uSNoOskEBhhsqLp9BhtJXOaquuRDgbJnXhbBrlE0rKg==";
-        x86_64-darwin = "sha512-ZcdKWFrIQUmGtxoWbLc2F7g85quXfRqy62DyVPR/9zBtMTgFH0eG4Cj40ELpW7nYXZqglmAUTF/0mZZYUg2Ciw==";
-        aarch64-linux = "sha512-V2Nt/lup4ofgoMqpAH3OHF8Fp0PvC1M8nl6sCKmTf+ZXQYHNjAJkJwGJwHeQQ0L/348JHyCkeWL43dS7Jr6ZJQ==";
-      }
-    else
-      {
-        x86_64-linux = "sha512-L11ZUdXC8VDiSEVDBMous2OaMlAFgvkQ+eDbmbA9r/sDIXY8W7dx3jgPNXoorDtatTemwy8aXw1XJGaVmj4T3Q==";
-        x86_64-darwin = "sha512-az5ujFtwcuNNGuITDeGRu1FB2bb8/hIUmGMvm0Xcfvs0GZPnCZVY6ScsiHZYjT8X+qBYkn/httT3MYozrPOy4Q==";
-        aarch64-linux = "sha512-iVft0kZYhvFJ1NKCfdePhRxDljPTwV+3G7wV94iykYISgLTVoehzDTMdxUyfK/mmQhu3hmmHbVpw1jXjTrS7ng==";
-      };
-  this = stdenv.mkDerivation rec {
-    version = elk7Version;
-    pname = "logstash${lib.optionalString (!enableUnfree) "-oss"}";
-
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/logstash/${pname}-${version}-${plat}-${arch}.tar.gz";
-      hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
-    };
-
-    dontBuild = true;
-    dontPatchELF = true;
-    dontStrip = true;
-    dontPatchShebangs = true;
-
-    nativeBuildInputs = [
-      makeWrapper
-    ];
-
-    buildInputs = [
-      jre
-    ];
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r {Gemfile*,modules,vendor,lib,bin,config,data,logstash-core,logstash-core-plugin-api} $out
-
-      patchShebangs $out/bin/logstash
-      patchShebangs $out/bin/logstash-plugin
-
-      wrapProgram $out/bin/logstash \
-         --set JAVA_HOME "${jre}"
-
-      wrapProgram $out/bin/logstash-plugin \
-         --set JAVA_HOME "${jre}"
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "Logstash is a data pipeline that helps you process logs and other event data from a variety of systems";
-      homepage = "https://www.elastic.co/products/logstash";
-      sourceProvenance = with lib.sourceTypes; [
-        fromSource
-        binaryBytecode # source bundles dependencies as jars
-        binaryNativeCode # bundled jruby includes native code
-      ];
-      license = if enableUnfree then lib.licenses.elastic20 else lib.licenses.asl20;
-      platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [
-        basvandijk
-      ];
-    };
-    passthru.tests = lib.optionalAttrs (config.allowUnfree && enableUnfree) (
-      assert this.drvPath == nixosTests.elk.unfree.ELK-7.elkPackages.logstash.drvPath;
-      {
-        elk = nixosTests.elk.unfree.ELK-7;
-      }
-    );
-  };
-in
-this
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403b2b4aa6ed..055ca91589d8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -248,6 +248,7 @@ mapAliases {
 
   # Various to preserve
   autoReconfHook = throw "You meant 'autoreconfHook', with a lowercase 'r'."; # preserve, reason: common typo
+  elasticsearch7 = throw "'elasticsearch7' has been removed; nixpkgs now ships only elasticsearch 9.x. See release notes."; # Added 2026-05-09
   elasticsearch7Plugins = elasticsearchPlugins; # preserve, reason: until v8
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve, reason: common typo
   fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
@@ -335,6 +336,7 @@ mapAliases {
   atlassian-cli = appfire-cli; # Added 2025-09-29
   ats = throw "'ats' has been removed as it is unmaintained for 10 years and broken"; # Added 2025-05-17
   audio-recorder = throw "'audio-recorder' has been removed, as it is unmaintained upstream and broken. Consider using 'gnome-sound-recorder' or 'reco' instead"; # Added 2026-01-02
+  auditbeat7 = throw "'auditbeat7' has been removed; nixpkgs now ships only beats 9.x. See release notes."; # Added 2026-05-09
   august = throw "'august' has been removed, as it has been unmaintained since august 2023"; # Added 2025-12-25
   AusweisApp2 = throw "'AusweisApp2' has been renamed to/replaced by 'ausweisapp'"; # Converted to throw 2025-10-27
   autobase = throw "'autobase' is a Node library, use buildNpmPackage for that"; # Added 2025-09-26
@@ -710,6 +712,7 @@ mapAliases {
   fennel = throw "'fennel' has been renamed to/replaced by 'luaPackages.fennel'"; # Converted to throw 2025-10-27
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   FIL-plugins = throw "'FIL-plugins' has been renamed to/replaced by 'fil-plugins'"; # Converted to throw 2025-10-27
+  filebeat7 = throw "'filebeat7' has been removed; nixpkgs now ships only beats 9.x. See release notes."; # Added 2026-05-09
   filesender = throw "'filesender' has been removed because of its simplesamlphp dependency"; # Added 2025-10-17
   finger_bsd = throw "'finger_bsd' has been renamed to/replaced by 'bsd-finger'"; # Converted to throw 2025-10-27
   fingerd_bsd = throw "'fingerd_bsd' has been renamed to/replaced by 'bsd-fingerd'"; # Converted to throw 2025-10-27
@@ -930,6 +933,7 @@ mapAliases {
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
   haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
+  heartbeat7 = throw "'heartbeat7' has been removed; nixpkgs now ships only beats 9.x. See release notes."; # Added 2026-05-09
   helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
   helvum = throw "'helvum' has been removed as it was unmaintained upstream and relied on a vulnerable dependency. Consider using 'crosspipe' instead."; # Added 2026-03-04
   HentaiAtHome = throw "'HentaiAtHome' has been renamed to/replaced by 'hentai-at-home'"; # Converted to throw 2025-10-27
@@ -1002,6 +1006,7 @@ mapAliases {
   jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   jing = jing-trang; # Added 2025-09-18
   joplin = joplin-cli; # Added 2025-11-03
+  journalbeat = throw "'journalbeat' has been removed; it was deprecated upstream in 7.15 and replaced by filebeat's journald input."; # Added 2026-05-09
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   jsduck = throw "jsduck has been removed, as it was broken and and unmaintained upstream."; # Added 2025-12-02
   julia_19 = throw "Julia 1.9 has reached its end of life and 'julia_19' has been removed. Please use a supported version."; # Added 2025-10-29
@@ -1313,6 +1318,8 @@ mapAliases {
   log4j-vuln-scanner = throw "'log4j-vuln-scanner' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
   log4jcheck = throw "'log4jcheck' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
   log4shell-detector = throw "'log4shell-detector' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
+  logstash7 = throw "'logstash7' has been removed; nixpkgs now ships only logstash 9.x. See release notes."; # Added 2026-05-09
+  logstash7-oss = throw "'logstash7-oss' has been removed; nixpkgs now ships only logstash 9.x (unfree). See release notes."; # Added 2026-05-09
   lowPrio = warnAlias "'lowPrio' has been removed from pkgs, use `lib.lowPrio` instead" lib.lowPrio; # Added 2025-10-30
   LPCNet = throw "'LPCNet' has been renamed to/replaced by 'lpcnet'"; # Converted to throw 2025-10-27
   luci-go = throw "luci-go has been removed since it was unused and failing to build for 5 months"; # Added 2025-08-27
@@ -1394,6 +1401,7 @@ mapAliases {
   metaBuildEnv = throw "'metaBuildEnv' has been removed, due to it being ancient unmaintained software"; # Added 2026-02-11
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   metersLv2 = warnAlias "'metersLv2' has been renamed to 'meters-lv2'" meters-lv2; # Added 2026-02-08
+  metricbeat7 = throw "'metricbeat7' has been removed; nixpkgs now ships only beats 9.x. See release notes."; # Added 2026-05-09
   microcodeAmd = throw "'microcodeAmd' has been renamed to/replaced by 'microcode-amd'"; # Converted to throw 2025-10-27
   microcodeIntel = throw "'microcodeIntel' has been renamed to/replaced by 'microcode-intel'"; # Converted to throw 2025-10-27
   microsoft_gsl = throw "'microsoft_gsl' has been renamed to/replaced by 'microsoft-gsl'"; # Converted to throw 2025-10-27
@@ -1616,6 +1624,7 @@ mapAliases {
   ossec-server = throw "'ossec-server' has been removed due to lack of maintenance"; # Added 2025-11-08
   overrideLibcxx = throw "overrideLibcxx has been removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = throw "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
+  packetbeat7 = throw "'packetbeat7' has been removed; nixpkgs now ships only beats 9.x. See release notes."; # Added 2026-05-09
   pactorio = throw "'pactorio' has been removed, as it has been unmaintained upstream since February 2024"; # Added 2026-01-01
   pacup = throw "'pacup' has been renamed to/replaced by 'perlPackages.pacup'"; # Converted to throw 2025-10-27
   PageEdit = throw "'PageEdit' has been renamed to/replaced by 'pageedit'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a92df04ddae7..f4907f34504d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1575,19 +1575,19 @@ with pkgs;
 
   beautysh = with python3.pkgs; toPythonApplication beautysh;
 
-  inherit (callPackages ../misc/logging/beats/7.x.nix { })
-    auditbeat7
-    filebeat7
-    heartbeat7
-    metricbeat7
-    packetbeat7
+  inherit (callPackages ../misc/logging/beats/9.x.nix { })
+    auditbeat9
+    filebeat9
+    heartbeat9
+    metricbeat9
+    packetbeat9
     ;
 
-  auditbeat = auditbeat7;
-  filebeat = filebeat7;
-  heartbeat = heartbeat7;
-  metricbeat = metricbeat7;
-  packetbeat = packetbeat7;
+  auditbeat = auditbeat9;
+  filebeat = filebeat9;
+  heartbeat = heartbeat9;
+  metricbeat = metricbeat9;
+  packetbeat = packetbeat9;
 
   biliass = with python3.pkgs; toPythonApplication biliass;
 
@@ -2232,15 +2232,7 @@ with pkgs;
     mkDerivation = buildEmscriptenPackage;
   };
 
-  # The latest version used by elasticsearch, logstash, kibana and the the beats from elastic.
-  # When updating make sure to update all plugins or they will break!
-  elk7Version = "7.17.27";
-
-  elasticsearch7 = callPackage ../servers/search/elasticsearch/7.x.nix {
-    util-linux = util-linuxMinimal;
-    jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-  elasticsearch = elasticsearch7;
+  elasticsearch = elasticsearch9;
 
   elasticsearchPlugins = recurseIntoAttrs (
     callPackage ../servers/search/elasticsearch/plugins.nix { }
@@ -2637,16 +2629,7 @@ with pkgs;
 
   loganalyzer = libsForQt5.callPackage ../development/tools/loganalyzer { };
 
-  logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
-    # https://www.elastic.co/support/matrix#logstash-and-jvm
-    jre = jdk11_headless;
-  };
-  logstash7-oss = callPackage ../tools/misc/logstash/7.x.nix {
-    enableUnfree = false;
-    # https://www.elastic.co/support/matrix#logstash-and-jvm
-    jre = jdk11_headless;
-  };
-  logstash = logstash7;
+  logstash = logstash9;
 
   logstash-contrib = callPackage ../tools/misc/logstash/contrib.nix { };
 
