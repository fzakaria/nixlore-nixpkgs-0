From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oxidized-exporter: init at 1.1.0
Date: Fri, 27 Nov 2026 22:26:09 +0000
Message-ID: <594362.patch.fc58f00244ed@nixpkgs.nixlore.dev>
In-Reply-To: <594362@nixpkgs.nixlore.dev>
References: <594362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594362/commits/fc58f00244edbecda0b197e17edae4add7f19dfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4184f1672fe323e0b4ace95970b277413dd24938)
---
 .../ox/oxidized-exporter/listen-flag.patch    | 34 +++++++++++++++++
 pkgs/by-name/ox/oxidized-exporter/package.nix | 37 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxidized-exporter/listen-flag.patch
 create mode 100644 pkgs/by-name/ox/oxidized-exporter/package.nix

diff --git a/pkgs/by-name/ox/oxidized-exporter/listen-flag.patch b/pkgs/by-name/ox/oxidized-exporter/listen-flag.patch
new file mode 100644
index 000000000000..2a3030441bd1
--- /dev/null
+++ b/pkgs/by-name/ox/oxidized-exporter/listen-flag.patch
@@ -0,0 +1,34 @@
+diff --git a/cmd/root.go b/cmd/root.go
+index 7498671..8ebdae2 100644
+--- a/cmd/root.go
++++ b/cmd/root.go
+@@ -4,7 +4,6 @@ import (
+ 	"log/slog"
+ 	"net/http"
+ 	"os"
+-	"strconv"
+ 
+ 	"github.com/akquinet/oxidized-exporter/oxidized"
+ 	"github.com/prometheus/client_golang/prometheus"
+@@ -35,9 +34,9 @@ var rootCmd = &cobra.Command{
+ 		collector := oxidized.NewOxidizedCollector(oxidizedClient)
+ 		prometheus.MustRegister(collector)
+ 
+-		slog.Info("Listening", "port", strconv.Itoa(viper.GetInt("port")), "path", viper.GetString("path"))
++		slog.Info("Listening", "address", viper.GetString("listen"), "path", viper.GetString("path"))
+ 		http.Handle(viper.GetString("path"), promhttp.Handler())
+-		if err := http.ListenAndServe(":"+strconv.Itoa(viper.GetInt("port")), nil); err != nil {
++		if err := http.ListenAndServe(viper.GetString("listen"), nil); err != nil {
+ 			slog.Warn("Prometheus webserver ended not normally", "error", err)
+ 		}
+ 
+@@ -55,8 +54,8 @@ func Execute() {
+ }
+ 
+ func init() {
++	rootCmd.Flags().String("listen", ":8080", "TCP address and port to listen on")
+ 	rootCmd.Flags().String("path", "/metrics", "Path to expose metrics on")
+-	rootCmd.Flags().Int("port", 8080, "Port to listen on")
+ 	rootCmd.Flags().StringP("url", "U", "http://localhost:8888", "URL of oxidized API")
+ 	rootCmd.Flags().StringP("user", "u", "", "Username for oxidized API")
+ 	rootCmd.Flags().StringP("pass", "p", "", "Password for oxidized API")
diff --git a/pkgs/by-name/ox/oxidized-exporter/package.nix b/pkgs/by-name/ox/oxidized-exporter/package.nix
new file mode 100644
index 000000000000..fc5052836f11
--- /dev/null
+++ b/pkgs/by-name/ox/oxidized-exporter/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oxidized-exporter";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "akquinet";
+    repo = "oxidized-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZtmPr9WrOWBtcO+D4zC28J7zeLByYMsIL+4MnqRHFXU=";
+  };
+
+  vendorHash = "sha256-cjWVpyrHbCgMc0k8sDy1+Scy12ZZnI4v0kRqTbl+xXo=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Oxidized prometheus exporter to expose device backup metrics";
+    homepage = "https://github.com/akquinet/oxidized-exporter";
+    changelog = "https://github.com/akquinet/oxidized-exporter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "oxidized-exporter";
+  };
+})
