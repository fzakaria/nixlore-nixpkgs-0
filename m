From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/68] prometheus-nginx-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:21 +0000
Message-ID: <491874.patch.fb17bac1ec1e@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/fb17bac1ec1e4f4915e85f86a0d850453fdc16fb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-nginx-exporter/package.nix  | 47 +++++++++++++++++++
 .../monitoring/prometheus/nginx-exporter.nix  | 47 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 47 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/nginx-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
new file mode 100644
index 000000000000..12d9aa7bd9d2
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "nginx_exporter";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "nginxinc";
+    repo = "nginx-prometheus-exporter";
+    rev = "v${version}";
+    sha256 = "sha256-BJf5gL+bkT6g28OVhGM29IwuLfFz3HPAo/DZzg5Eoqk=";
+  };
+
+  vendorHash = "sha256-lMLJvfB85kGAaPffRd7fz+PAFddSnVS2kzJHRKdnGH4=";
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+    ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) nginx; };
+
+  meta = {
+    description = "NGINX Prometheus Exporter for NGINX and NGINX Plus";
+    mainProgram = "nginx-prometheus-exporter";
+    homepage = "https://github.com/nginxinc/nginx-prometheus-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      benley
+      fpletz
+      globin
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix b/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
deleted file mode 100644
index 12d9aa7bd9d2..000000000000
--- a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "nginx_exporter";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "nginxinc";
-    repo = "nginx-prometheus-exporter";
-    rev = "v${version}";
-    sha256 = "sha256-BJf5gL+bkT6g28OVhGM29IwuLfFz3HPAo/DZzg5Eoqk=";
-  };
-
-  vendorHash = "sha256-lMLJvfB85kGAaPffRd7fz+PAFddSnVS2kzJHRKdnGH4=";
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-    ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) nginx; };
-
-  meta = {
-    description = "NGINX Prometheus Exporter for NGINX and NGINX Plus";
-    mainProgram = "nginx-prometheus-exporter";
-    homepage = "https://github.com/nginxinc/nginx-prometheus-exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      benley
-      fpletz
-      globin
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa44ba210fe2..5cd08a5a3b70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-nginx-exporter = callPackage ../servers/monitoring/prometheus/nginx-exporter.nix { };
   prometheus-nginxlog-exporter =
     callPackage ../servers/monitoring/prometheus/nginxlog-exporter.nix
       { };
