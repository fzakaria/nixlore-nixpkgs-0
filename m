From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opensearch-dashboards: init module
Date: Sat, 19 Sep 2026 17:48:58 +0000
Message-ID: <564996.patch.461c139ed4c7@nixpkgs.nixlore.dev>
In-Reply-To: <564996@nixpkgs.nixlore.dev>
References: <564996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564996/commits/461c139ed4c7f5c89e2196124a42ff4d419e2c10
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional changes:

- nixos/tests: init opensearch-dashboards test
- nixos/doc: Add release note for OpenSearch Dashboards module

Co-authored-by: makefu <github@syntax-fehler.de>
Co-authored-by: Dom Rodriguez <shymega@shymega.org.uk>
(cherry picked from commit 805b3b4e03ddc006906d4bf160f0d54ba4d046a4)
---
 .../manual/release-notes/rl-2611.section.md   |  28 +++++
 nixos/modules/module-list.nix                 |   1 +
 .../services/search/opensearch-dashboards.nix | 108 ++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/opensearch-dashboards.nix         | 117 ++++++++++++++++++
 5 files changed, 255 insertions(+)
 create mode 100644 nixos/modules/services/search/opensearch-dashboards.nix
 create mode 100644 nixos/tests/opensearch-dashboards.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0c67d5a7b76e..efb8ee26e264 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -26,6 +26,34 @@
 
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
 
+- [Aurral](https://aurral.org), a Lidarr companion for self-hosted music discovery. Available as [services.aurral](#opt-services.aurral.enable).
+
+- [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
+
+- [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
+
+- [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
+
+- [SSTorytime](https://github.com/markburgess/SSTorytime), graph knowledge base on PostgreSQL with an N4L CLI and a small HTTP UI. Available as [services.sstorytime](#opt-services.sstorytime.enable).
+
+- [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
+
+- [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), a proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces from OAuth-based AI CLI subscriptions. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
+
+- [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
+
+- [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
+
+- [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
+
+- [Zapret2](https://github.com/bol-van/zapret2), an extensible DPI bypass program. Available as [services.zapret2](#opt-services.zapret2.enable).
+
+- [Solaar](https://github.com/pwr-Solaar/Solaar), a program to control logitech devices.
+
+- [Kener](https://kener.ing), a modern, open-source status page application built with Node.js. Available as [services.kener](#opt-services.kener.enable).
+
+- [OpenSearch Dashboards](https://opensearch.org/platform/opensearch-dashboards/), a powerful, open-source visualization tool that you can use to explore, analyze, and understand your data in real time. Available as [services.opensearch-dashboards](#opt-services.opensearch-dashboards.enable).
+
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 74632b5bf1c5..296b5ba6a38e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1496,6 +1496,7 @@
   ./services/search/manticore.nix
   ./services/search/meilisearch.nix
   ./services/search/nominatim.nix
+  ./services/search/opensearch-dashboards.nix
   ./services/search/opensearch.nix
   ./services/search/qdrant.nix
   ./services/search/quickwit.nix
diff --git a/nixos/modules/services/search/opensearch-dashboards.nix b/nixos/modules/services/search/opensearch-dashboards.nix
new file mode 100644
index 000000000000..b5d207399e71
--- /dev/null
+++ b/nixos/modules/services/search/opensearch-dashboards.nix
@@ -0,0 +1,108 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.services.opensearch-dashboards;
+  yaml = pkgs.formats.yaml { };
+  stateDir = "/var/lib/opensearch-dashboards";
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    makefu
+    shymega
+  ];
+
+  options.services.opensearch-dashboards = {
+    enable = lib.mkEnableOption "OpenSearch Dashboards";
+
+    package = lib.mkPackageOption pkgs "OpenSearch Dashboards" {
+      default = [ "opensearch-dashboards" ];
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "opensearch-dashboards";
+      description = ''
+        The user to run OpenSearch Dashboards under.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = yaml.type;
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          opensearch = {
+            username = "foo";
+            password._secret = "/run/keys/opensearch_password";
+          };
+
+          server = {
+            name = "your-hostname";
+            port = 5601;
+            maxPayloadbytes = 104857;
+          };
+        };
+      '';
+      description = ''
+        OpenSearch Dashboards settings.
+
+        Available settings can be found by looking at the
+        [opensearch_dashboards.yml](https://github.com/opensearch-project/OpenSearch-Dashboards/blob/main/config/opensearch_dashboards.yml)
+        from the Opensearch Dashboards repo.
+
+        {file}`config/nixos_site_settings.json` file,
+        attribute set containing the attribute
+        `_secret` - a string pointing to a file
+        containing the value the option should be set to. See the
+        example to get a better picture of this: in the resulting
+        {file}`opensearch_dashboards.yml` file,
+        the `opensearch.password` key will
+        be set to the contents of the
+        {file}`/run/keys/opensearch_password`
+        file.
+      '';
+    };
+  };
+
+  config = mkIf (cfg.enable) {
+    systemd.services.opensearch-dashboards = {
+      description = "OpenSearch Dashboards Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        BABEL_CACHE_PATH = "${stateDir}/.babelcache.json";
+      };
+      serviceConfig =
+        let
+          configPath = stateDir + "/opensearch_dashboards.yml";
+        in
+        {
+          ExecStartPre = pkgs.writeShellScript "dashboards-exec-pre" ''
+            set -euo pipefail
+            umask 077
+            ${utils.genJqSecretsReplacementSnippet cfg.settings configPath}
+            chown ${cfg.user} ${configPath}
+          '';
+          ExecStart = "${cfg.package}/bin/opensearch-dashboards --config ${configPath} --path.data ${stateDir}";
+          StateDirectory = "opensearch-dashboards";
+          User = cfg.user;
+          DynamicUser = true;
+        };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 83fc4b0c55aa..0035eb4c073c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1258,6 +1258,7 @@ in
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
+  opensearch-dashboards = handleTest ./opensearch-dashboards.nix { };
   opensmtpd = handleTest ./opensmtpd.nix { };
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix { };
   opensnitch = runTest ./opensnitch.nix;
diff --git a/nixos/tests/opensearch-dashboards.nix b/nixos/tests/opensearch-dashboards.nix
new file mode 100644
index 000000000000..1f500298e91f
--- /dev/null
+++ b/nixos/tests/opensearch-dashboards.nix
@@ -0,0 +1,117 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  {
+    name = "opensearch-dashboards";
+    meta.maintainers = [ ];
+
+    nodes.machine = {
+      virtualisation.memorySize = 4096;
+
+      services.opensearch = {
+        enable = true;
+        # security is disabled by default
+      };
+
+      services.opensearch-dashboards = {
+        enable = true;
+        package = pkgs.opensearch-dashboards.override {
+          disableSecurity = true;
+        };
+        settings = {
+          server.host = "0.0.0.0";
+          server.port = 5601;
+          opensearch.hosts = [ "http://localhost:9200" ];
+        };
+      };
+    };
+
+    testScript = ''
+      import json
+      import shlex
+
+      machine.start()
+
+      with subtest("opensearch starts and is reachable"):
+          machine.wait_for_unit("opensearch.service")
+          machine.wait_for_open_port(9200)
+          machine.succeed("curl --fail http://localhost:9200/")
+
+      with subtest("opensearch-dashboards starts and is reachable"):
+          machine.wait_for_unit("opensearch-dashboards.service")
+          machine.wait_for_open_port(5601)
+          # Dashboards takes a while to fully initialize
+          machine.wait_until_succeeds(
+              "curl --fail -s http://localhost:5601/api/status"
+              " | grep -q '\"state\":\"green\"'",
+              timeout=120,
+          )
+
+      with subtest("inject logs into opensearch"):
+          # Create an index with timestamped log entries
+          for i in range(5):
+              doc = json.dumps({
+                  "@timestamp": f"2026-04-14T10:00:0{i}Z",
+                  "message": f"test log entry {i}",
+                  "level": "info",
+                  "service": "vmtest",
+              })
+              machine.succeed(
+                  "curl --fail -s -X POST http://localhost:9200/test-logs/_doc"
+                  f" -H 'Content-Type: application/json' -d {shlex.quote(doc)}"
+              )
+
+          # Refresh the index so documents are searchable
+          machine.succeed(
+              "curl --fail -s -X POST http://localhost:9200/test-logs/_refresh"
+          )
+
+          # Verify documents are in opensearch
+          result = machine.succeed(
+              "curl --fail -s http://localhost:9200/test-logs/_count"
+          )
+          count = json.loads(result)["count"]
+          assert count == 5, f"Expected 5 documents, got {count}"
+
+      with subtest("create index pattern in dashboards"):
+          payload = json.dumps({
+              "attributes": {
+                  "title": "test-logs*",
+                  "timeFieldName": "@timestamp",
+              }
+          })
+          machine.succeed(
+              "curl --fail -s -X POST"
+              " http://localhost:5601/api/saved_objects/index-pattern/test-logs"
+              " -H 'osd-xsrf: true'"
+              f" -H 'Content-Type: application/json' -d {shlex.quote(payload)}"
+          )
+
+      with subtest("query logs through dashboards discover search"):
+          # Use the internal search API that the Discover view uses
+          query = json.dumps({
+              "params": {
+                  "index": "test-logs*",
+                  "body": {
+                      "query": {"match_all": {}},
+                      "size": 10,
+                  },
+              }
+          })
+          result = machine.succeed(
+              "curl --fail -s -X POST"
+              " http://localhost:5601/internal/search/opensearch"
+              " -H 'osd-xsrf: true'"
+              f" -H 'Content-Type: application/json' -d {shlex.quote(query)}"
+          )
+          data = json.loads(result)
+          hits = data["rawResponse"]["hits"]["hits"]
+          assert len(hits) == 5, f"Expected 5 hits from dashboards, got {len(hits)}"
+
+          # Verify the log messages are present
+          messages = sorted([h["_source"]["message"] for h in hits])
+          for i in range(5):
+              expected = f"test log entry {i}"
+              assert expected in messages, f"Missing log entry: {expected}"
+    '';
+  }
+)
