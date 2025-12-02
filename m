From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_grafanaPlugins.grafana-clickhouse-datasource:_4.8.2?= =?utf-8?q?_=E2=86=92_4.11.2?=
Date: Tue, 02 Dec 2025 00:13:58 +0000
Message-ID: <466982.patch.119dc3db6003@nixpkgs.nixlore.dev>
In-Reply-To: <466982@nixpkgs.nixlore.dev>
References: <466982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466982/commits/119dc3db600330fd4fb2ce8974142695418e9bb8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana-clickhouse-datasource/default.nix       | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
index 0dd94721b924..fa75e5e12b43 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
@@ -1,19 +1,14 @@
 { grafanaPlugin, lib }:
 
-grafanaPlugin rec {
+grafanaPlugin {
   pname = "grafana-clickhouse-datasource";
-  version = "4.8.2";
-  zipHash = {
-    x86_64-linux = "sha256-gegkpks7KIHKUG3nmNzEulbhH18eOsx8Afr0tprHFkk=";
-    aarch64-linux = "sha256-wvde2c+goezC1xFPZZ9MnHEk287E2ScyExKNXDTbcT8=";
-    x86_64-darwin = "sha256-zS9LfvSOWCKQIv5GsRS48taM31ZN4i2REY+IIQbqisk=";
-    aarch64-darwin = "sha256-0QfTdgOkfs27EW1VB+AgHPwF1GRcFBxMPBZ9nRyovrs=";
-  };
+  version = "4.11.2";
+  zipHash = "sha256-VW/d9tcLGbqkTL4rbZnnLGOaSfsyqqy9nBKnaf/FW7U=";
   meta = with lib; {
     description = "Connects Grafana to ClickHouse";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ moody ];
-    platforms = attrNames zipHash;
+    platforms = platforms.unix;
   };
 }
