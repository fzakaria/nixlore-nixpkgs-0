From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/68] prometheus-mongodb-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:18 +0000
Message-ID: <491874.patch.3531ed71b749@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/3531ed71b7495988572e3e90d3588b2968e8c311
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-mongodb-exporter/package.nix   | 42 +++++++++++++++++++
 .../prometheus/mongodb-exporter.nix           | 42 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 42 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/mongodb-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix b/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
new file mode 100644
index 000000000000..cba3771fb620
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "mongodb_exporter";
+  version = "0.48.0";
+
+  src = fetchFromGitHub {
+    owner = "percona";
+    repo = "mongodb_exporter";
+    rev = "v${version}";
+    hash = "sha256-vGpynqs1v8FovoUfgOtNa0TxmcnNgNpMtsKlm43jrZY=";
+  };
+
+  vendorHash = "sha256-yRO30Zcan7e2WbePXT0SpyongsnwelFYB0h+8W5EyB0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${src.rev}"
+    "-X main.Branch=unknown"
+    "-X main.buildDate=unknown"
+  ];
+
+  subPackages = [ "." ];
+
+  # those check depends on docker;
+  # nixpkgs doesn't have mongodb application available;
+  doCheck = false;
+
+  meta = {
+    description = "Prometheus exporter for MongoDB including sharding, replication and storage engines";
+    homepage = "https://github.com/percona/mongodb_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ undefined-moe ];
+    mainProgram = "mongodb_exporter";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/mongodb-exporter.nix b/pkgs/servers/monitoring/prometheus/mongodb-exporter.nix
deleted file mode 100644
index cba3771fb620..000000000000
--- a/pkgs/servers/monitoring/prometheus/mongodb-exporter.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "mongodb_exporter";
-  version = "0.48.0";
-
-  src = fetchFromGitHub {
-    owner = "percona";
-    repo = "mongodb_exporter";
-    rev = "v${version}";
-    hash = "sha256-vGpynqs1v8FovoUfgOtNa0TxmcnNgNpMtsKlm43jrZY=";
-  };
-
-  vendorHash = "sha256-yRO30Zcan7e2WbePXT0SpyongsnwelFYB0h+8W5EyB0=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.commit=${src.rev}"
-    "-X main.Branch=unknown"
-    "-X main.buildDate=unknown"
-  ];
-
-  subPackages = [ "." ];
-
-  # those check depends on docker;
-  # nixpkgs doesn't have mongodb application available;
-  doCheck = false;
-
-  meta = {
-    description = "Prometheus exporter for MongoDB including sharding, replication and storage engines";
-    homepage = "https://github.com/percona/mongodb_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ undefined-moe ];
-    mainProgram = "mongodb_exporter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 574ce9ec8572..fe54f68da989 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-mongodb-exporter = callPackage ../servers/monitoring/prometheus/mongodb-exporter.nix { };
   prometheus-nats-exporter = callPackage ../servers/monitoring/prometheus/nats-exporter.nix { };
   prometheus-nextcloud-exporter =
     callPackage ../servers/monitoring/prometheus/nextcloud-exporter.nix
