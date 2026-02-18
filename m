From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/68] prometheus-collectd-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:53 +0000
Message-ID: <491874.patch.c2bf5cef7cc0@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/c2bf5cef7cc0144ba5c2e336df8b77fdb1b16f47
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-collectd-exporter/package.nix  | 35 +++++++++++++++++++
 .../prometheus/collectd-exporter.nix          | 35 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 35 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-collectd-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/collectd-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix b/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix
new file mode 100644
index 000000000000..8b8f5723344f
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-collectd-exporter/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "collectd-exporter";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "collectd_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-MxgHJ9+e94ReY/8ISPfGEX9Z9ZHDyNsV0AqlPfsjXvc=";
+  };
+
+  vendorHash = "sha256-kr8mHprIfXc/Yj/w2UKBkqIYZHmWtBLjqYDvKSXlozQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) collectd; };
+
+  meta = {
+    description = "Relay server for exporting metrics from collectd to Prometheus";
+    mainProgram = "collectd_exporter";
+    homepage = "https://github.com/prometheus/collectd_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/collectd-exporter.nix b/pkgs/servers/monitoring/prometheus/collectd-exporter.nix
deleted file mode 100644
index 8b8f5723344f..000000000000
--- a/pkgs/servers/monitoring/prometheus/collectd-exporter.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "collectd-exporter";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "collectd_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-MxgHJ9+e94ReY/8ISPfGEX9Z9ZHDyNsV0AqlPfsjXvc=";
-  };
-
-  vendorHash = "sha256-kr8mHprIfXc/Yj/w2UKBkqIYZHmWtBLjqYDvKSXlozQ=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) collectd; };
-
-  meta = {
-    description = "Relay server for exporting metrics from collectd to Prometheus";
-    mainProgram = "collectd_exporter";
-    homepage = "https://github.com/prometheus/collectd_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 245df4fa4a49..f8249234929b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-collectd-exporter =
-    callPackage ../servers/monitoring/prometheus/collectd-exporter.nix
-      { };
   prometheus-consul-exporter = callPackage ../servers/monitoring/prometheus/consul-exporter.nix { };
   prometheus-dnsmasq-exporter = callPackage ../servers/monitoring/prometheus/dnsmasq-exporter.nix { };
   prometheus-domain-exporter = callPackage ../servers/monitoring/prometheus/domain-exporter.nix { };
