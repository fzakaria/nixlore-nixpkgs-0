From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/68] prometheus-rabbitmq-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:33 +0000
Message-ID: <491874.patch.6e407295d117@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/6e407295d117e5dc2fde3dc706c78e877d247a68
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-rabbitmq-exporter/package.nix  | 37 +++++++++++++++++++
 .../prometheus/rabbitmq-exporter.nix          | 37 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 37 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-rabbitmq-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/rabbitmq-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-rabbitmq-exporter/package.nix b/pkgs/by-name/pr/prometheus-rabbitmq-exporter/package.nix
new file mode 100644
index 000000000000..e0a02611f5eb
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-rabbitmq-exporter/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "rabbitmq_exporter";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "kbudde";
+    repo = "rabbitmq_exporter";
+    tag = "v${version}";
+    hash = "sha256-A6pBhfH+BK+0QQUl7H1y7TLd5hSaSyGCvR4Br/3DaN4=";
+  };
+
+  vendorHash = "sha256-O/3y3FwFp4gUFN8OmVeoHU6yJZYng7rU9VeDcCwWayI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  checkFlags = [
+    # Disable flaky tests on Darwin
+    "-skip=TestWholeApp|TestExporter"
+  ];
+
+  meta = {
+    description = "Prometheus exporter for RabbitMQ";
+    mainProgram = "rabbitmq_exporter";
+    homepage = "https://github.com/kbudde/rabbitmq_exporter";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/rabbitmq-exporter.nix b/pkgs/servers/monitoring/prometheus/rabbitmq-exporter.nix
deleted file mode 100644
index e0a02611f5eb..000000000000
--- a/pkgs/servers/monitoring/prometheus/rabbitmq-exporter.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "rabbitmq_exporter";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "kbudde";
-    repo = "rabbitmq_exporter";
-    tag = "v${version}";
-    hash = "sha256-A6pBhfH+BK+0QQUl7H1y7TLd5hSaSyGCvR4Br/3DaN4=";
-  };
-
-  vendorHash = "sha256-O/3y3FwFp4gUFN8OmVeoHU6yJZYng7rU9VeDcCwWayI=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  checkFlags = [
-    # Disable flaky tests on Darwin
-    "-skip=TestWholeApp|TestExporter"
-  ];
-
-  meta = {
-    description = "Prometheus exporter for RabbitMQ";
-    mainProgram = "rabbitmq_exporter";
-    homepage = "https://github.com/kbudde/rabbitmq_exporter";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3d568fbcfec..99bb5b6a08c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-rabbitmq-exporter =
-    callPackage ../servers/monitoring/prometheus/rabbitmq-exporter.nix
-      { };
   prometheus-rtl_433-exporter = callPackage ../servers/monitoring/prometheus/rtl_433-exporter.nix { };
   prometheus-sabnzbd-exporter = callPackage ../servers/monitoring/prometheus/sabnzbd-exporter.nix { };
   prometheus-sachet = callPackage ../servers/monitoring/prometheus/sachet.nix { };
