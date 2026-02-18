From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/68] prometheus-pgbouncer-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:24 +0000
Message-ID: <491874.patch.487f88245049@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/487f88245049c75f37168e99578ba29ac11654c1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-pgbouncer-exporter/package.nix | 28 +++++++++++++++++++
 .../prometheus/pgbouncer-exporter.nix         | 28 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 28 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-pgbouncer-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/pgbouncer-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-pgbouncer-exporter/package.nix b/pkgs/by-name/pr/prometheus-pgbouncer-exporter/package.nix
new file mode 100644
index 000000000000..6a37c00aea93
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-pgbouncer-exporter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "pgbouncer-exporter";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "prometheus-community";
+    repo = "pgbouncer_exporter";
+    rev = "v${version}";
+    hash = "sha256-cLCoEREGZ81a6CBcSyuQ4x4lDMusHoP7BB0MyPaTVJ8=";
+  };
+
+  vendorHash = "sha256-qAsmPMANBiswF2/+rCZnqFETD0snnPHQGUaVOXErLfc=";
+
+  meta = {
+    description = "Prometheus exporter for PgBouncer";
+    mainProgram = "pgbouncer_exporter";
+    homepage = "https://github.com/prometheus-community/pgbouncer_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _1000101 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/pgbouncer-exporter.nix b/pkgs/servers/monitoring/prometheus/pgbouncer-exporter.nix
deleted file mode 100644
index 6a37c00aea93..000000000000
--- a/pkgs/servers/monitoring/prometheus/pgbouncer-exporter.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "pgbouncer-exporter";
-  version = "0.11.1";
-
-  src = fetchFromGitHub {
-    owner = "prometheus-community";
-    repo = "pgbouncer_exporter";
-    rev = "v${version}";
-    hash = "sha256-cLCoEREGZ81a6CBcSyuQ4x4lDMusHoP7BB0MyPaTVJ8=";
-  };
-
-  vendorHash = "sha256-qAsmPMANBiswF2/+rCZnqFETD0snnPHQGUaVOXErLfc=";
-
-  meta = {
-    description = "Prometheus exporter for PgBouncer";
-    mainProgram = "pgbouncer_exporter";
-    homepage = "https://github.com/prometheus-community/pgbouncer_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ _1000101 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f96a92dfa64e..4eb47ef3d4ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-pgbouncer-exporter =
-    callPackage ../servers/monitoring/prometheus/pgbouncer-exporter.nix
-      { };
   prometheus-php-fpm-exporter = callPackage ../servers/monitoring/prometheus/php-fpm-exporter.nix { };
   prometheus-pihole-exporter = callPackage ../servers/monitoring/prometheus/pihole-exporter.nix { };
   prometheus-ping-exporter = callPackage ../servers/monitoring/prometheus/ping-exporter.nix { };
