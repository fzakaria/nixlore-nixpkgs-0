From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/68] prometheus-consul-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:54 +0000
Message-ID: <491874.patch.ee8f63fb408b@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/ee8f63fb408b66b3cb273822c887fe51de40364d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-consul-exporter/package.nix | 33 +++++++++++++++++++
 .../monitoring/prometheus/consul-exporter.nix | 33 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 33 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-consul-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/consul-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-consul-exporter/package.nix b/pkgs/by-name/pr/prometheus-consul-exporter/package.nix
new file mode 100644
index 000000000000..53752e77eace
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-consul-exporter/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "consul_exporter";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "consul_exporter";
+    tag = "v${version}";
+    hash = "sha256-2X1nJIUwp7kqqz/D3x4bq6vHg1N8zC9AWCn02qsAyAQ=";
+  };
+
+  vendorHash = "sha256-z9+WrJDgjQYf4G90sdqY+SOGJa/r5Ie9GFVrihbaGGU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Prometheus exporter for Consul metrics";
+    mainProgram = "consul_exporter";
+    homepage = "https://github.com/prometheus/consul_exporter";
+    changelog = "https://github.com/prometheus/consul_exporter/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hectorj ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/consul-exporter.nix b/pkgs/servers/monitoring/prometheus/consul-exporter.nix
deleted file mode 100644
index 53752e77eace..000000000000
--- a/pkgs/servers/monitoring/prometheus/consul-exporter.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "consul_exporter";
-  version = "0.13.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "consul_exporter";
-    tag = "v${version}";
-    hash = "sha256-2X1nJIUwp7kqqz/D3x4bq6vHg1N8zC9AWCn02qsAyAQ=";
-  };
-
-  vendorHash = "sha256-z9+WrJDgjQYf4G90sdqY+SOGJa/r5Ie9GFVrihbaGGU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Prometheus exporter for Consul metrics";
-    mainProgram = "consul_exporter";
-    homepage = "https://github.com/prometheus/consul_exporter";
-    changelog = "https://github.com/prometheus/consul_exporter/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hectorj ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8249234929b..5d5b7e6a8138 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-consul-exporter = callPackage ../servers/monitoring/prometheus/consul-exporter.nix { };
   prometheus-dnsmasq-exporter = callPackage ../servers/monitoring/prometheus/dnsmasq-exporter.nix { };
   prometheus-domain-exporter = callPackage ../servers/monitoring/prometheus/domain-exporter.nix { };
   prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
