From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/68] prometheus-haproxy-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:02 +0000
Message-ID: <491874.patch.d7083ba346e6@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/d7083ba346e63b04500e80542f01a291edaa79f1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-haproxy-exporter/package.nix   | 32 +++++++++++++++++++
 .../prometheus/haproxy-exporter.nix           | 32 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 32 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/haproxy-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix b/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix
new file mode 100644
index 000000000000..cd1df13263f3
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "haproxy_exporter";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "haproxy_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-hpZnMvHAAEbvzASK3OgfG34AhPkCdRM7eOm15PRemkA=";
+  };
+
+  vendorHash = "sha256-s9UVtV8N2SJ1ik864P6p2hPXJ2jstFY/XnWt9fuCDo0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "HAProxy Exporter for the Prometheus monitoring system";
+    mainProgram = "haproxy_exporter";
+    homepage = "https://github.com/prometheus/haproxy_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix b/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
deleted file mode 100644
index cd1df13263f3..000000000000
--- a/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "haproxy_exporter";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "haproxy_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-hpZnMvHAAEbvzASK3OgfG34AhPkCdRM7eOm15PRemkA=";
-  };
-
-  vendorHash = "sha256-s9UVtV8N2SJ1ik864P6p2hPXJ2jstFY/XnWt9fuCDo0=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "HAProxy Exporter for the Prometheus monitoring system";
-    mainProgram = "haproxy_exporter";
-    homepage = "https://github.com/prometheus/haproxy_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 896bd528f206..eeb0886ef15e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-haproxy-exporter = callPackage ../servers/monitoring/prometheus/haproxy-exporter.nix { };
   prometheus-idrac-exporter = callPackage ../servers/monitoring/prometheus/idrac-exporter.nix { };
   prometheus-imap-mailstat-exporter =
     callPackage ../servers/monitoring/prometheus/imap-mailstat-exporter.nix
