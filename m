From: "Jonathan Gopel" <jgopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.yesoreyeram-infinity-datasource: fix hash
Date: Mon, 12 Oct 2026 14:49:07 +0000
Message-ID: <573224.patch.90ac98aa86bd@nixpkgs.nixlore.dev>
In-Reply-To: <573224@nixpkgs.nixlore.dev>
References: <573224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573224/commits/90ac98aa86bdebadb8777f4fdb055a134c53c536
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zipHash for yesoreyeram-infinity-datasource 4.1.0 is incorrect. It
belongs to the darwin-arm64 archive, but the package downloads the any
archive. This causes a mismatch when fetching.

Assisted-by: Amp (Claude Opus 5.5 high, GPT-6 Astra xhigh, GPT-5.6 Sol, GLM-5.3)
---
 .../grafana/plugins/yesoreyeram-infinity-datasource/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
index 5e415889bcc8..2c836f7d1932 100644
--- a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
@@ -3,7 +3,7 @@
 grafanaPlugin {
   pname = "yesoreyeram-infinity-datasource";
   version = "4.1.0";
-  zipHash = "sha256-9f7hCpR15fi1Az1VT1sK/HNqk8kB77O88etZnnh8pq0=";
+  zipHash = "sha256-E3CBS3xVqdBJq4ylHaFmX75INZjI0fk6RX4yYNL1IhI=";
   meta = {
     description = "Visualize data from JSON, CSV, XML, GraphQL and HTML endpoints in Grafana";
     license = lib.licenses.asl20;
