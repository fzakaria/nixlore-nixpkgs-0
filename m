From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/68] prometheus-artifactory-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:45 +0000
Message-ID: <491874.patch.b7055a6539c2@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/b7055a6539c2206ff70eb2c2d3dbe2e7bcae6ccb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../package.nix                               | 43 +++++++++++++++++++
 .../prometheus/artifactory-exporter.nix       | 43 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 43 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-artifactory-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/artifactory-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-artifactory-exporter/package.nix b/pkgs/by-name/pr/prometheus-artifactory-exporter/package.nix
new file mode 100644
index 000000000000..7aa56f74cd45
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-artifactory-exporter/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "artifactory_exporter";
+  version = "1.16.1";
+  rev = "v${version}";
+
+  src = fetchFromGitHub {
+    owner = "peimanja";
+    repo = pname;
+    rev = rev;
+    hash = "sha256-ffICacOaYD3/wB38qQ/qYOfDwQxe1tndRdR2BHxolcA=";
+  };
+
+  vendorHash = "sha256-zTuqSPjKJng7Gf/RHo4KYpSzlGRrOVa/AEpz7ZDePyc=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${rev}"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildDate=19700101-00:00:00"
+  ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) artifactory; };
+
+  meta = {
+    description = "JFrog Artifactory Prometheus Exporter";
+    mainProgram = "artifactory_exporter";
+    homepage = "https://github.com/peimanja/artifactory_exporter";
+    changelog = "https://github.com/peimanja/artifactory_exporter/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lbpdt ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/artifactory-exporter.nix b/pkgs/servers/monitoring/prometheus/artifactory-exporter.nix
deleted file mode 100644
index 7aa56f74cd45..000000000000
--- a/pkgs/servers/monitoring/prometheus/artifactory-exporter.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "artifactory_exporter";
-  version = "1.16.1";
-  rev = "v${version}";
-
-  src = fetchFromGitHub {
-    owner = "peimanja";
-    repo = pname;
-    rev = rev;
-    hash = "sha256-ffICacOaYD3/wB38qQ/qYOfDwQxe1tndRdR2BHxolcA=";
-  };
-
-  vendorHash = "sha256-zTuqSPjKJng7Gf/RHo4KYpSzlGRrOVa/AEpz7ZDePyc=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/prometheus/common/version.Version=${version}"
-    "-X github.com/prometheus/common/version.Revision=${rev}"
-    "-X github.com/prometheus/common/version.Branch=master"
-    "-X github.com/prometheus/common/version.BuildDate=19700101-00:00:00"
-  ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) artifactory; };
-
-  meta = {
-    description = "JFrog Artifactory Prometheus Exporter";
-    mainProgram = "artifactory_exporter";
-    homepage = "https://github.com/peimanja/artifactory_exporter";
-    changelog = "https://github.com/peimanja/artifactory_exporter/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lbpdt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60359e40a3c8..e345e04782ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-artifactory-exporter =
-    callPackage ../servers/monitoring/prometheus/artifactory-exporter.nix
-      { };
   prometheus-atlas-exporter = callPackage ../servers/monitoring/prometheus/atlas-exporter.nix { };
   prometheus-aws-s3-exporter = callPackage ../servers/monitoring/prometheus/aws-s3-exporter.nix { };
   prometheus-bind-exporter = callPackage ../servers/monitoring/prometheus/bind-exporter.nix { };
