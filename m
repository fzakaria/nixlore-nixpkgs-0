From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/68] prometheus-apcupsd-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:44 +0000
Message-ID: <491874.patch.237c632284da@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/237c632284daa42128c3a7a22396569da23a532f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-apcupsd-exporter/package.nix   | 33 +++++++++++++++++++
 .../prometheus/apcupsd-exporter.nix           | 33 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 33 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix b/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix
new file mode 100644
index 000000000000..c7b8de5c3951
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "apcupsd-exporter";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "mdlayher";
+    repo = "apcupsd_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-c0LsUqpJbmWQmbmSGdEy7Bbk20my6iWNLeqtU5BjYlw=";
+  };
+
+  vendorHash = "sha256-bvLwHLviIAGmxYY1O0wFDWAMginEUklicrbjIbbPuUw=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) apcupsd; };
+
+  meta = {
+    description = "Provides a Prometheus exporter for the apcupsd Network Information Server (NIS)";
+    mainProgram = "apcupsd_exporter";
+    homepage = "https://github.com/mdlayher/apcupsd_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      _1000101
+      mdlayher
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix b/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix
deleted file mode 100644
index c7b8de5c3951..000000000000
--- a/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "apcupsd-exporter";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "mdlayher";
-    repo = "apcupsd_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-c0LsUqpJbmWQmbmSGdEy7Bbk20my6iWNLeqtU5BjYlw=";
-  };
-
-  vendorHash = "sha256-bvLwHLviIAGmxYY1O0wFDWAMginEUklicrbjIbbPuUw=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) apcupsd; };
-
-  meta = {
-    description = "Provides a Prometheus exporter for the apcupsd Network Information Server (NIS)";
-    mainProgram = "apcupsd_exporter";
-    homepage = "https://github.com/mdlayher/apcupsd_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      _1000101
-      mdlayher
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db659d0a8e18..60359e40a3c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-apcupsd-exporter = callPackage ../servers/monitoring/prometheus/apcupsd-exporter.nix { };
   prometheus-artifactory-exporter =
     callPackage ../servers/monitoring/prometheus/artifactory-exporter.nix
       { };
