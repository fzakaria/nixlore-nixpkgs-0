From: "xiaodong.jia" <xiaodong.jia@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-xray-exporter: switch to fork with user metrics working
Date: Thu, 11 Jun 2026 11:05:09 +0000
Message-ID: <530701.patch.7e4a18608d54@nixpkgs.nixlore.dev>
In-Reply-To: <530701@nixpkgs.nixlore.dev>
References: <530701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530701/commits/7e4a18608d5400842a05cf48aac0b24f9c316f70
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/xray.nix    | 9 +++++++++
 pkgs/by-name/pr/prometheus-xray-exporter/package.nix     | 8 ++++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/xray.nix b/nixos/modules/services/monitoring/prometheus/exporters/xray.nix
index b497c41f7ba3..ee7b01334b83 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/xray.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/xray.nix
@@ -58,6 +58,14 @@ in
         Time window in minutes for user metrics.
       '';
     };
+
+    withUserMetrics = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Collect user metrics from the Xray access log.
+      '';
+    };
   };
 
   serviceOpts = {
@@ -70,6 +78,7 @@ in
           --scrape-timeout ${toString cfg.scrapeTimeout} \
           ${optionalString (cfg.logPath != "") "--log-path ${cfg.logPath}"} \
           --log-time-window ${toString cfg.logTimeWindow} \
+          ${optionalString cfg.withUserMetrics "--with-user-metrics"} \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
     };
diff --git a/pkgs/by-name/pr/prometheus-xray-exporter/package.nix b/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
index 7bf489f2ef12..6187ab79f22c 100644
--- a/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
@@ -7,13 +7,13 @@
 buildGoModule (finalAttrs: {
   __structuredAttrs = true;
   pname = "prometheus-xray-exporter";
-  version = "0.2.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
-    owner = "compassvpn";
+    owner = "podocarp";
     repo = "xray-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GP0CFphMgSS8ezSuRoHQJMuehCND4glrXE9fye0PhTE=";
+    hash = "sha256-Ocex/D1OYOlQ2BZ835qrlXaEuMdXaglIPpVzfo0OZ5g=";
   };
 
   vendorHash = "sha256-yRxy44SnEFa7yOJyiOgFTk+Z4s5HOJ4cMjcf8VTTfQk=";
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Prometheus exporter for Xray-core metrics";
     mainProgram = "xray-exporter";
-    homepage = "https://github.com/compassvpn/xray-exporter";
+    homepage = "https://github.com/podocarp/xray-exporter";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ podocarp ];
   };
