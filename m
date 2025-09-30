From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] prometheus-mysqld-exporter: move to pkgs/by-name
Date: Tue, 30 Sep 2025 21:31:23 +0000
Message-ID: <447586.patch.ae968b82ac31@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/ae968b82ac31020b4b8fd1e4dd609facf96f0a7b
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-mysqld-exporter/package.nix | 50 +++++++++++++++++++
 .../monitoring/prometheus/mysqld-exporter.nix | 50 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 50 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/mysqld-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
new file mode 100644
index 000000000000..9c89d8ac0842
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "mysqld_exporter";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "mysqld_exporter";
+    tag = "v${version}";
+    hash = "sha256-uHr9hVjnQx1DIr7ByaqgmR4YOvCYo49+b+Ikh+Vlh+o=";
+  };
+
+  vendorHash = "sha256-fM3CqyOEKYJOFkEwBE7/yIQEKUUIbBIbmHQp12/psas=";
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=${src.rev}"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+    ];
+
+  # skips tests with external dependencies, e.g. on mysqld
+  checkFlags = [
+    "-short"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/prometheus/mysqld_exporter/blob/${src.tag}/CHANGELOG.md";
+    description = "Prometheus exporter for MySQL server metrics";
+    mainProgram = "mysqld_exporter";
+    homepage = "https://github.com/prometheus/mysqld_exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      benley
+      globin
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix b/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
deleted file mode 100644
index 9c89d8ac0842..000000000000
--- a/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "mysqld_exporter";
-  version = "0.18.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "mysqld_exporter";
-    tag = "v${version}";
-    hash = "sha256-uHr9hVjnQx1DIr7ByaqgmR4YOvCYo49+b+Ikh+Vlh+o=";
-  };
-
-  vendorHash = "sha256-fM3CqyOEKYJOFkEwBE7/yIQEKUUIbBIbmHQp12/psas=";
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Revision=${src.rev}"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-    ];
-
-  # skips tests with external dependencies, e.g. on mysqld
-  checkFlags = [
-    "-short"
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/prometheus/mysqld_exporter/blob/${src.tag}/CHANGELOG.md";
-    description = "Prometheus exporter for MySQL server metrics";
-    mainProgram = "mysqld_exporter";
-    homepage = "https://github.com/prometheus/mysqld_exporter";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      benley
-      globin
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fccc581481eb..9eea1d0a8d90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9919,7 +9919,6 @@ with pkgs;
     callPackage ../servers/monitoring/prometheus/modemmanager-exporter.nix
       { };
   prometheus-mongodb-exporter = callPackage ../servers/monitoring/prometheus/mongodb-exporter.nix { };
-  prometheus-mysqld-exporter = callPackage ../servers/monitoring/prometheus/mysqld-exporter.nix { };
   prometheus-nats-exporter = callPackage ../servers/monitoring/prometheus/nats-exporter.nix { };
   prometheus-nextcloud-exporter =
     callPackage ../servers/monitoring/prometheus/nextcloud-exporter.nix
