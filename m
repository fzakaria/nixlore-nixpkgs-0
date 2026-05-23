From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vector: fix tests recursion, drop broken quickwit test
Date: Sat, 23 May 2026 14:50:54 +0000
Message-ID: <523389.patch.81bc187c988a@nixpkgs.nixlore.dev>
In-Reply-To: <523389@nixpkgs.nixlore.dev>
References: <523389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523389/commits/81bc187c988a0ede9d228e00c204045c17228088
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vector/default.nix         |   1 -
 nixos/tests/vector/syslog-quickwit.nix | 160 -------------------------
 pkgs/by-name/ve/vector/package.nix     |   4 +-
 3 files changed, 1 insertion(+), 164 deletions(-)
 delete mode 100644 nixos/tests/vector/syslog-quickwit.nix

diff --git a/nixos/tests/vector/default.nix b/nixos/tests/vector/default.nix
index 360fbd9a716f..03d4b0db2b30 100644
--- a/nixos/tests/vector/default.nix
+++ b/nixos/tests/vector/default.nix
@@ -7,5 +7,4 @@
   dnstap = runTest ./dnstap.nix;
   journald-clickhouse = runTest ./journald-clickhouse.nix;
   nginx-clickhouse = runTest ./nginx-clickhouse.nix;
-  syslog-quickwit = runTest ./syslog-quickwit.nix;
 }
diff --git a/nixos/tests/vector/syslog-quickwit.nix b/nixos/tests/vector/syslog-quickwit.nix
deleted file mode 100644
index affae5f86b3d..000000000000
--- a/nixos/tests/vector/syslog-quickwit.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-{ lib, pkgs, ... }:
-
-# Based on https://quickwit.io/docs/log-management/send-logs/using-vector
-
-{
-  name = "vector-syslog-quickwit";
-  meta.maintainers = [ pkgs.lib.maintainers.happysalada ];
-
-  nodes = {
-    quickwit =
-      { config, pkgs, ... }:
-      {
-        environment.systemPackages = [ pkgs.jq ];
-
-        networking.firewall.allowedTCPPorts = [ 7280 ];
-
-        services.quickwit = {
-          enable = true;
-          settings = {
-            listen_address = "::";
-          };
-        };
-      };
-
-    syslog =
-      { config, pkgs, ... }:
-      {
-        services.vector = {
-          enable = true;
-
-          settings = {
-            sources = {
-              generate_syslog = {
-                type = "demo_logs";
-                format = "syslog";
-                interval = 0.5;
-              };
-            };
-
-            transforms = {
-              remap_syslog = {
-                inputs = [ "generate_syslog" ];
-                type = "remap";
-                source = ''
-                  structured = parse_syslog!(.message)
-                  .timestamp_nanos = to_unix_timestamp!(structured.timestamp, unit: "nanoseconds")
-                  .body = structured
-                  .service_name = structured.appname
-                  .resource_attributes.source_type = .source_type
-                  .resource_attributes.host.hostname = structured.hostname
-                  .resource_attributes.service.name = structured.appname
-                  .attributes.syslog.procid = structured.procid
-                  .attributes.syslog.facility = structured.facility
-                  .attributes.syslog.version = structured.version
-                  .severity_text = if includes(["emerg", "err", "crit", "alert"], structured.severity) {
-                    "ERROR"
-                  } else if structured.severity == "warning" {
-                    "WARN"
-                  } else if structured.severity == "debug" {
-                    "DEBUG"
-                  } else if includes(["info", "notice"], structured.severity) {
-                    "INFO"
-                  } else {
-                   structured.severity
-                  }
-                  .scope_name = structured.msgid
-                  del(.message)
-                  del(.host)
-                  del(.timestamp)
-                  del(.service)
-                  del(.source_type)
-                '';
-              };
-            };
-
-            sinks = {
-              #emit_syslog = {
-              #  inputs = ["remap_syslog"];
-              #  type = "console";
-              #  encoding.codec = "json";
-              #};
-              quickwit_logs = {
-                type = "http";
-                method = "post";
-                inputs = [ "remap_syslog" ];
-                encoding.codec = "json";
-                framing.method = "newline_delimited";
-                uri = "http://quickwit:7280/api/v1/otel-logs-v0_7/ingest";
-              };
-            };
-          };
-        };
-      };
-  };
-
-  testScript =
-    let
-      aggregationQuery = pkgs.writeText "aggregation-query.json" ''
-        {
-          "query": "*",
-          "max_hits": 0,
-          "aggs": {
-            "count_per_minute": {
-              "histogram": {
-                  "field": "timestamp_nanos",
-                  "interval": 60000000
-              },
-              "aggs": {
-                "severity_text_count": {
-                  "terms": {
-                    "field": "severity_text"
-                  }
-                }
-              }
-            }
-          }
-        }
-      '';
-    in
-    ''
-      quickwit.wait_for_unit("quickwit")
-      quickwit.wait_for_open_port(7280)
-      quickwit.wait_for_open_port(7281)
-
-      quickwit.wait_until_succeeds(
-        "journalctl -o cat -u quickwit.service | grep 'transitioned to ready state'"
-      )
-
-      syslog.wait_for_unit("vector")
-      syslog.wait_until_succeeds(
-        "journalctl -o cat -u vector.service | grep 'Vector has started'"
-      )
-
-      quickwit.wait_until_succeeds(
-        "journalctl -o cat -u quickwit.service | grep 'publish-new-splits'"
-      )
-
-      # Wait for logs to be generated
-      # Test below aggregates by the minute
-      syslog.sleep(60 * 2)
-
-      quickwit.wait_until_succeeds(
-        "curl -sSf -XGET http://127.0.0.1:7280/api/v1/otel-logs-v0_7/search?query=severity_text:ERROR |"
-        + " jq '.num_hits' | grep -v '0'"
-      )
-
-      quickwit.wait_until_succeeds(
-        "journalctl -o cat -u quickwit.service | grep 'SearchRequest'"
-      )
-
-      quickwit.wait_until_succeeds(
-        "curl -sSf -XPOST -H 'Content-Type: application/json' http://127.0.0.1:7280/api/v1/otel-logs-v0_7/search --data @${aggregationQuery} |"
-        + " jq '.num_hits' | grep -v '0'"
-      )
-
-      quickwit.wait_until_succeeds(
-        "journalctl -o cat -u quickwit.service | grep 'count_per_minute'"
-      )
-    '';
-}
diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 47d0d6fd626e..2e0ab974c2f3 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -158,9 +158,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    tests = {
-      inherit (nixosTests) vector;
-    };
+    tests = nixosTests.vector;
     updateScript = nix-update-script { };
   };
 
