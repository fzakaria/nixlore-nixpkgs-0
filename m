From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafanaPlugins: prefer per-platform hashes to 'any'
Date: Wed, 11 Mar 2026 10:21:49 +0000
Message-ID: <498795.patch.4fdedf5f0810@nixpkgs.nixlore.dev>
In-Reply-To: <498795@nixpkgs.nixlore.dev>
References: <498795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498795/commits/4fdedf5f0810efc4dd28f4586c2f7e972e60acc5
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages have both per-platform _and_ an 'any' packages (e.g.
grafana-clickhouse-datasource) and the update script fails for those
cases. Prefer the per-platform packages if available.
---
 .../monitoring/grafana/plugins/update-grafana-plugin.sh       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
index db1463c7333c..34638be8d264 100755
--- a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
+++ b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
@@ -35,8 +35,8 @@ update() {
     update-source-version $system "grafanaPlugins.${plugin_name}" "$latest_version" "$hash"
 }
 
-if echo "$api_response" | jq -e .packages.any > /dev/null; then
-    # the package contains an "any" package, so there should be only one zipHash.
+if echo "$api_response" | jq -e '.packages | select(length == 1) | .any' > /dev/null; then
+    # the package only contains an "any" package, so there should be only one zipHash.
     update "any"
 else
     update "linux-amd64" "x86_64-linux"
