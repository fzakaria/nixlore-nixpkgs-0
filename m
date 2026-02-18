From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/68] prometheus-postgres-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:29 +0000
Message-ID: <491874.patch.01f3381950f3@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/01f3381950f3abc70f9b1c9d5edb18b139d87b72
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-postgres-exporter/package.nix  | 50 +++++++++++++++++++
 .../prometheus/postgres-exporter.nix          | 50 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 50 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/postgres-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix b/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
new file mode 100644
index 000000000000..36ec48db3571
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "postgres_exporter";
+  version = "0.19.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus-community";
+    repo = "postgres_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-0CoK1CVIq7wXFy7TdCsEEncZTTuRoIItRf2d2xU8IRE=";
+  };
+
+  vendorHash = "sha256-2WJsNSKhyxObrNWDFUh5zcJwNQeEZl9rY30yspE2NQ8=";
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=unknown"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+    ];
+
+  doCheck = true;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) postgres; };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Prometheus exporter for PostgreSQL";
+    mainProgram = "postgres_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      fpletz
+      globin
+      ma27
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/postgres-exporter.nix b/pkgs/servers/monitoring/prometheus/postgres-exporter.nix
deleted file mode 100644
index 36ec48db3571..000000000000
--- a/pkgs/servers/monitoring/prometheus/postgres-exporter.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "postgres_exporter";
-  version = "0.19.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus-community";
-    repo = "postgres_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-0CoK1CVIq7wXFy7TdCsEEncZTTuRoIItRf2d2xU8IRE=";
-  };
-
-  vendorHash = "sha256-2WJsNSKhyxObrNWDFUh5zcJwNQeEZl9rY30yspE2NQ8=";
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Revision=unknown"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-    ];
-
-  doCheck = true;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) postgres; };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Prometheus exporter for PostgreSQL";
-    mainProgram = "postgres_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      fpletz
-      globin
-      ma27
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 342e5f74e167..b4f8ce95dffe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-postgres-exporter =
-    callPackage ../servers/monitoring/prometheus/postgres-exporter.nix
-      { };
   prometheus-process-exporter = callPackage ../servers/monitoring/prometheus/process-exporter.nix { };
   prometheus-pve-exporter = callPackage ../servers/monitoring/prometheus/pve-exporter.nix { };
   prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
