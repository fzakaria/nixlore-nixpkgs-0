From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/oxidized: test prometheus exporter
Date: Fri, 27 Nov 2026 22:26:11 +0000
Message-ID: <594362.patch.7b02cb0acaa5@nixpkgs.nixlore.dev>
In-Reply-To: <594362@nixpkgs.nixlore.dev>
References: <594362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594362/commits/7b02cb0acaa5c1fd8c1291ecfc2434d4899fe9ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 920b83c4da8955dfb0231ecb648a9eb110c3f2d7)
---
 nixos/tests/oxidized.nix                      |  4 +++
 .../ox/oxidized-exporter/listen-flag.patch    | 34 -------------------
 pkgs/by-name/ox/oxidized-exporter/package.nix |  8 ++++-
 3 files changed, 11 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/ox/oxidized-exporter/listen-flag.patch

diff --git a/nixos/tests/oxidized.nix b/nixos/tests/oxidized.nix
index e1f8bcbd8955..886874f382f6 100644
--- a/nixos/tests/oxidized.nix
+++ b/nixos/tests/oxidized.nix
@@ -78,6 +78,7 @@ makeTest {
           };
         };
       };
+      services.prometheus.exporters.oxidized.enable = true;
       systemd.services.oxidized = {
         stopIfChanged = false;
         environment.HOME = "/var/lib/oxidized";
@@ -107,5 +108,8 @@ makeTest {
         server.wait_until_succeeds(("curl --silent --fail --resolve oxidized:8888:127.0.0.1 --location http://oxidized:8888/ | grep '${nodes.server.services.oxidized.package.version}' >&2"))
       with subtest("Check if oxidized can connect to linuxgeneric model"):
         server.wait_until_succeeds("journalctl -b --grep 'Oxidized::Worker -- Configuration updated for /localhost' -t oxidized")
+      with subtest("Check if the Prometheus exporter provides metrics"):
+        server.wait_for_unit("prometheus-oxidized-exporter.service")
+        server.succeed("curl --fail http://localhost:${toString nodes.server.services.prometheus.exporters.oxidized.port}/metrics | grep -qE '^oxidized_device_status\\{.*\\} 2$'")
     '';
 }
diff --git a/pkgs/by-name/ox/oxidized-exporter/listen-flag.patch b/pkgs/by-name/ox/oxidized-exporter/listen-flag.patch
deleted file mode 100644
index 2a3030441bd1..000000000000
--- a/pkgs/by-name/ox/oxidized-exporter/listen-flag.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/cmd/root.go b/cmd/root.go
-index 7498671..8ebdae2 100644
---- a/cmd/root.go
-+++ b/cmd/root.go
-@@ -4,7 +4,6 @@ import (
- 	"log/slog"
- 	"net/http"
- 	"os"
--	"strconv"
- 
- 	"github.com/akquinet/oxidized-exporter/oxidized"
- 	"github.com/prometheus/client_golang/prometheus"
-@@ -35,9 +34,9 @@ var rootCmd = &cobra.Command{
- 		collector := oxidized.NewOxidizedCollector(oxidizedClient)
- 		prometheus.MustRegister(collector)
- 
--		slog.Info("Listening", "port", strconv.Itoa(viper.GetInt("port")), "path", viper.GetString("path"))
-+		slog.Info("Listening", "address", viper.GetString("listen"), "path", viper.GetString("path"))
- 		http.Handle(viper.GetString("path"), promhttp.Handler())
--		if err := http.ListenAndServe(":"+strconv.Itoa(viper.GetInt("port")), nil); err != nil {
-+		if err := http.ListenAndServe(viper.GetString("listen"), nil); err != nil {
- 			slog.Warn("Prometheus webserver ended not normally", "error", err)
- 		}
- 
-@@ -55,8 +54,8 @@ func Execute() {
- }
- 
- func init() {
-+	rootCmd.Flags().String("listen", ":8080", "TCP address and port to listen on")
- 	rootCmd.Flags().String("path", "/metrics", "Path to expose metrics on")
--	rootCmd.Flags().Int("port", 8080, "Port to listen on")
- 	rootCmd.Flags().StringP("url", "U", "http://localhost:8888", "URL of oxidized API")
- 	rootCmd.Flags().StringP("user", "u", "", "Username for oxidized API")
- 	rootCmd.Flags().StringP("pass", "p", "", "Password for oxidized API")
diff --git a/pkgs/by-name/ox/oxidized-exporter/package.nix b/pkgs/by-name/ox/oxidized-exporter/package.nix
index fc5052836f11..b0fd0b223333 100644
--- a/pkgs/by-name/ox/oxidized-exporter/package.nix
+++ b/pkgs/by-name/ox/oxidized-exporter/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -22,7 +23,12 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) oxidized;
+    };
+  };
 
   __structuredAttrs = true;
 
