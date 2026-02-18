From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/68] prometheus-atlas-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:46 +0000
Message-ID: <491874.patch.0d1a929b8793@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/0d1a929b879328ecab306e58bace5f41f32dfc71
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-atlas-exporter/package.nix  | 27 +++++++++++++++++++
 .../monitoring/prometheus/atlas-exporter.nix  | 27 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/atlas-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix b/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
new file mode 100644
index 000000000000..1ec66d08a9cb
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "atlas-exporter";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "czerwonk";
+    repo = "atlas_exporter";
+    rev = version;
+    sha256 = "sha256-vhUhWO7fQpUHT5nyxbT8AylgUqDNZRSb+EGRNGZJ14E=";
+  };
+
+  vendorHash = "sha256-tR+OHxj/97AixuAp0Kx9xQsKPAxpvF6hDha5BgMBha0=";
+
+  meta = {
+    description = "Prometheus exporter for RIPE Atlas measurement results";
+    mainProgram = "atlas_exporter";
+    homepage = "https://github.com/czerwonk/atlas_exporter";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ clerie ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/atlas-exporter.nix b/pkgs/servers/monitoring/prometheus/atlas-exporter.nix
deleted file mode 100644
index 1ec66d08a9cb..000000000000
--- a/pkgs/servers/monitoring/prometheus/atlas-exporter.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "atlas-exporter";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "czerwonk";
-    repo = "atlas_exporter";
-    rev = version;
-    sha256 = "sha256-vhUhWO7fQpUHT5nyxbT8AylgUqDNZRSb+EGRNGZJ14E=";
-  };
-
-  vendorHash = "sha256-tR+OHxj/97AixuAp0Kx9xQsKPAxpvF6hDha5BgMBha0=";
-
-  meta = {
-    description = "Prometheus exporter for RIPE Atlas measurement results";
-    mainProgram = "atlas_exporter";
-    homepage = "https://github.com/czerwonk/atlas_exporter";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ clerie ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e345e04782ee..ca061863626a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-atlas-exporter = callPackage ../servers/monitoring/prometheus/atlas-exporter.nix { };
   prometheus-aws-s3-exporter = callPackage ../servers/monitoring/prometheus/aws-s3-exporter.nix { };
   prometheus-bind-exporter = callPackage ../servers/monitoring/prometheus/bind-exporter.nix { };
   prometheus-bird-exporter = callPackage ../servers/monitoring/prometheus/bird-exporter.nix { };
