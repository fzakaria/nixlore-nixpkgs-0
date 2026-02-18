From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/68] prometheus-nut-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:23 +0000
Message-ID: <491874.patch.28c598132639@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/28c598132639b64170ea6cd69b5bd9a443fa4fa8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-nut-exporter/package.nix    | 27 +++++++++++++++++++
 .../monitoring/prometheus/nut-exporter.nix    | 27 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-nut-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/nut-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
new file mode 100644
index 000000000000..e045d6e24d59
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "nut-exporter";
+  version = "3.2.3";
+
+  src = fetchFromGitHub {
+    owner = "DRuggeri";
+    repo = "nut_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-tgYxkVen2aegX+py9goQIQtw1eNZJ7K8CqgaKOsDgxA=";
+  };
+
+  vendorHash = "sha256-cMZ4GSal03LIZi7ESr/sQx8zLHNepOTZGEEsdvsNhec=";
+
+  meta = {
+    description = "Prometheus exporter for Network UPS Tools";
+    mainProgram = "nut_exporter";
+    homepage = "https://github.com/DRuggeri/nut_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jhh ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/nut-exporter.nix b/pkgs/servers/monitoring/prometheus/nut-exporter.nix
deleted file mode 100644
index e045d6e24d59..000000000000
--- a/pkgs/servers/monitoring/prometheus/nut-exporter.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "nut-exporter";
-  version = "3.2.3";
-
-  src = fetchFromGitHub {
-    owner = "DRuggeri";
-    repo = "nut_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-tgYxkVen2aegX+py9goQIQtw1eNZJ7K8CqgaKOsDgxA=";
-  };
-
-  vendorHash = "sha256-cMZ4GSal03LIZi7ESr/sQx8zLHNepOTZGEEsdvsNhec=";
-
-  meta = {
-    description = "Prometheus exporter for Network UPS Tools";
-    mainProgram = "nut_exporter";
-    homepage = "https://github.com/DRuggeri/nut_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jhh ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ea31a8b1727..f96a92dfa64e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-nut-exporter = callPackage ../servers/monitoring/prometheus/nut-exporter.nix { };
   prometheus-pgbouncer-exporter =
     callPackage ../servers/monitoring/prometheus/pgbouncer-exporter.nix
       { };
