From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/68] prometheus-fastly-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:57 +0000
Message-ID: <491874.patch.487057caa1ea@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/487057caa1ea988cadbf850167182b02ce23575f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-fastly-exporter/package.nix | 31 +++++++++++++++++++
 .../monitoring/prometheus/fastly-exporter.nix | 31 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 31 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/fastly-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
new file mode 100644
index 000000000000..fee7411e6dff
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "fastly-exporter";
+  version = "10.2.0";
+
+  src = fetchFromGitHub {
+    owner = "fastly";
+    repo = "fastly-exporter";
+    rev = "v${version}";
+    hash = "sha256-MlEscksRj3FR6tDzCZDaQ5iOhLubqvxYdXNH7HCcpfM=";
+  };
+
+  vendorHash = "sha256-83qUoQNiQ3D2Bm6D4DoVZDEO8EtUmxBXlpV6F+N1eSA=";
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) fastly;
+  };
+
+  meta = {
+    description = "Prometheus exporter for the Fastly Real-time Analytics API";
+    homepage = "https://github.com/fastly/fastly-exporter";
+    license = lib.licenses.asl20;
+    mainProgram = "fastly-exporter";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/fastly-exporter.nix b/pkgs/servers/monitoring/prometheus/fastly-exporter.nix
deleted file mode 100644
index fee7411e6dff..000000000000
--- a/pkgs/servers/monitoring/prometheus/fastly-exporter.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "fastly-exporter";
-  version = "10.2.0";
-
-  src = fetchFromGitHub {
-    owner = "fastly";
-    repo = "fastly-exporter";
-    rev = "v${version}";
-    hash = "sha256-MlEscksRj3FR6tDzCZDaQ5iOhLubqvxYdXNH7HCcpfM=";
-  };
-
-  vendorHash = "sha256-83qUoQNiQ3D2Bm6D4DoVZDEO8EtUmxBXlpV6F+N1eSA=";
-
-  passthru.tests = {
-    inherit (nixosTests.prometheus-exporters) fastly;
-  };
-
-  meta = {
-    description = "Prometheus exporter for the Fastly Real-time Analytics API";
-    homepage = "https://github.com/fastly/fastly-exporter";
-    license = lib.licenses.asl20;
-    mainProgram = "fastly-exporter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b88cdbff1069..d53cc6477afd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
   prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
   prometheus-fritzbox-exporter =
     callPackage ../servers/monitoring/prometheus/fritzbox-exporter.nix
