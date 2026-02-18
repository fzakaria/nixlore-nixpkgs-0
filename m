From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/68] prometheus-nginxlog-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:22 +0000
Message-ID: <491874.patch.cfa443e68b81@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/cfa443e68b81edff437565de8a891fab9f5e6ef6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-nginxlog-exporter/package.nix  | 32 +++++++++++++++++++
 .../prometheus/nginxlog-exporter.nix          | 32 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 32 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-nginxlog-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/nginxlog-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-nginxlog-exporter/package.nix b/pkgs/by-name/pr/prometheus-nginxlog-exporter/package.nix
new file mode 100644
index 000000000000..4bae006319c4
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nginxlog-exporter/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "nginxlog_exporter";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "martin-helmich";
+    repo = "prometheus-nginxlog-exporter";
+    rev = "v${version}";
+    sha256 = "sha256-UkXrVHHHZ9mEgsMUcHu+wI6NZFw4h3X4atDBjpBcz8E=";
+  };
+
+  vendorHash = "sha256-RzqfmP1d3zqageiGSr+CxSJQxAXmOKRCwj/7KO2f3EE=";
+
+  subPackages = [ "." ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) nginxlog; };
+
+  meta = {
+    description = "Export metrics from Nginx access log files to Prometheus";
+    mainProgram = "prometheus-nginxlog-exporter";
+    homepage = "https://github.com/martin-helmich/prometheus-nginxlog-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mmahut ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/nginxlog-exporter.nix b/pkgs/servers/monitoring/prometheus/nginxlog-exporter.nix
deleted file mode 100644
index 4bae006319c4..000000000000
--- a/pkgs/servers/monitoring/prometheus/nginxlog-exporter.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "nginxlog_exporter";
-  version = "1.11.0";
-
-  src = fetchFromGitHub {
-    owner = "martin-helmich";
-    repo = "prometheus-nginxlog-exporter";
-    rev = "v${version}";
-    sha256 = "sha256-UkXrVHHHZ9mEgsMUcHu+wI6NZFw4h3X4atDBjpBcz8E=";
-  };
-
-  vendorHash = "sha256-RzqfmP1d3zqageiGSr+CxSJQxAXmOKRCwj/7KO2f3EE=";
-
-  subPackages = [ "." ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) nginxlog; };
-
-  meta = {
-    description = "Export metrics from Nginx access log files to Prometheus";
-    mainProgram = "prometheus-nginxlog-exporter";
-    homepage = "https://github.com/martin-helmich/prometheus-nginxlog-exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mmahut ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cd08a5a3b70..5ea31a8b1727 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-nginxlog-exporter =
-    callPackage ../servers/monitoring/prometheus/nginxlog-exporter.nix
-      { };
   prometheus-nut-exporter = callPackage ../servers/monitoring/prometheus/nut-exporter.nix { };
   prometheus-pgbouncer-exporter =
     callPackage ../servers/monitoring/prometheus/pgbouncer-exporter.nix
