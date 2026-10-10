From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/lasuite-docs: expose /metrics
Date: Sat, 10 Oct 2026 22:07:23 +0000
Message-ID: <572618.patch.d14063c6f484@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618/commits/d14063c6f4846093aaef25d7ae1ec792bc1ab8fe
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing uses a Bearer-token, so exposing is actually OK.
Also, we do UDS for guvicorn and so far and scraping UDS endpoints isn't
really common in the Prometheus ecosystem.
---
 nixos/modules/services/web-apps/lasuite-docs.nix | 5 +++++
 nixos/tests/web-apps/lasuite-docs.nix            | 9 +++++++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 513f1f3c5319..5cd6997138ab 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -774,6 +774,11 @@ in
           recommendedProxySettings = true;
         };
 
+        locations."/metrics" = {
+          proxyPass = "http://${cfg.bind}";
+          recommendedProxySettings = true;
+        };
+
         locations."/static/" = {
           alias = "${cfg.backendPackage}/share/static/";
         };
diff --git a/nixos/tests/web-apps/lasuite-docs.nix b/nixos/tests/web-apps/lasuite-docs.nix
index f9d7b9ed323d..58572a61919c 100644
--- a/nixos/tests/web-apps/lasuite-docs.nix
+++ b/nixos/tests/web-apps/lasuite-docs.nix
@@ -65,6 +65,10 @@ in
           DJANGO_CSRF_COOKIE_SECURE = false;
           DJANGO_SESSION_COOKIE_SECURE = false;
           DJANGO_CSRF_TRUSTED_ORIGINS = "http://*";
+
+          PROMETHEUS_METRICS_ENABLED = true;
+          PROMETHEUS_DB_METRICS_ENABLED = true;
+          PROMETHEUS_API_KEY = "hunter2";
         };
       };
 
@@ -172,5 +176,10 @@ in
       document_id = machine.succeed(f"curl -fs -c cjar -b cjar 'http://${domain}/api/v1.0/documents/' -X POST -H 'X-CSRFToken: {csrf_token}' -H 'Referer: http://${domain}' | jq .id -r").strip()
 
       print(f"Created document with id {document_id}")
+
+    with subtest("Prometheus metrics"):
+      metric = machine.succeed("curl -Lvi --fail 'http://${domain}/metrics' -H 'Authorization: Bearer hunter2' | grep -E '^django_db_execute_total'").splitlines()[0]
+      value = float(metric.split(' ')[-1])
+      t.assertGreaterEqual(value, 0)
   '';
 }
