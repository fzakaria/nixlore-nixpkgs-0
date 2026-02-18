From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/68] prometheus-sql-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:42 +0000
Message-ID: <491874.patch.da0bdfe53fe7@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/da0bdfe53fe74b553a0af6f2d071fde60fe4cbce
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-sql-exporter/package.nix    | 48 +++++++++++++++++++
 .../monitoring/prometheus/sql-exporter.nix    | 48 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 48 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-sql-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/sql-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-sql-exporter/package.nix b/pkgs/by-name/pr/prometheus-sql-exporter/package.nix
new file mode 100644
index 000000000000..8f3f73cf8c2a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-sql-exporter/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  go,
+  prometheus-sql-exporter,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "sql_exporter";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "justwatchcom";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-fbPjUMSDNqF8TPnhRaTgIRsuTcHhaRkTND9KdCwaCUI=";
+  };
+
+  vendorHash = null;
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=${src.rev}"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+      "-X ${t}.GoVersion=${lib.getVersion go}"
+    ];
+
+  passthru.tests.version = testers.testVersion {
+    package = prometheus-sql-exporter;
+    command = "sql_exporter -version";
+  };
+
+  meta = {
+    description = "Flexible SQL exporter for Prometheus";
+    mainProgram = "sql_exporter";
+    homepage = "https://github.com/justwatchcom/sql_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ justinas ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/sql-exporter.nix b/pkgs/servers/monitoring/prometheus/sql-exporter.nix
deleted file mode 100644
index 8f3f73cf8c2a..000000000000
--- a/pkgs/servers/monitoring/prometheus/sql-exporter.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  go,
-  prometheus-sql-exporter,
-  testers,
-}:
-
-buildGoModule rec {
-  pname = "sql_exporter";
-  version = "0.9";
-
-  src = fetchFromGitHub {
-    owner = "justwatchcom";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-fbPjUMSDNqF8TPnhRaTgIRsuTcHhaRkTND9KdCwaCUI=";
-  };
-
-  vendorHash = null;
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Revision=${src.rev}"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-      "-X ${t}.GoVersion=${lib.getVersion go}"
-    ];
-
-  passthru.tests.version = testers.testVersion {
-    package = prometheus-sql-exporter;
-    command = "sql_exporter -version";
-  };
-
-  meta = {
-    description = "Flexible SQL exporter for Prometheus";
-    mainProgram = "sql_exporter";
-    homepage = "https://github.com/justwatchcom/sql_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ justinas ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06e6d4ceed62..6d6273c39fd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-sql-exporter = callPackage ../servers/monitoring/prometheus/sql-exporter.nix { };
   prometheus-systemd-exporter = callPackage ../servers/monitoring/prometheus/systemd-exporter.nix { };
   prometheus-unbound-exporter = callPackage ../servers/monitoring/prometheus/unbound-exporter.nix { };
   prometheus-v2ray-exporter = callPackage ../servers/monitoring/prometheus/v2ray-exporter.nix { };
