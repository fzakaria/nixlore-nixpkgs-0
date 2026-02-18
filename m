From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/68] prometheus-rtl_433-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:34 +0000
Message-ID: <491874.patch.d79d1bb1dce9@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/d79d1bb1dce9569fbbacc0845145da1e4c3b80f1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-rtl_433-exporter/package.nix   | 33 +++++++++++++++++++
 .../prometheus/rtl_433-exporter.nix           | 33 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 33 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-rtl_433-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-rtl_433-exporter/package.nix b/pkgs/by-name/pr/prometheus-rtl_433-exporter/package.nix
new file mode 100644
index 000000000000..b1b8aa4049c9
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-rtl_433-exporter/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  bash,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "rtl_433-exporter";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "mhansen";
+    repo = "rtl_433_prometheus";
+    rev = "v${version}";
+    hash = "sha256-ggtGi1gnpTLGvZnfAW9vyYyU7ELbTRNhXyCMotx+KKU=";
+  };
+
+  postPatch = "substituteInPlace rtl_433_prometheus.go --replace /bin/bash ${bash}/bin/bash";
+
+  vendorHash = "sha256-BsNB0OTwBUu9kK+lSN7EF8ZQH3kFx8P9h4QgcfCvtg4=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) rtl_433; };
+
+  meta = {
+    description = "Prometheus time-series DB exporter for rtl_433 433MHz radio packet decoder";
+    mainProgram = "rtl_433_prometheus";
+    homepage = "https://github.com/mhansen/rtl_433_prometheus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zopieux ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
deleted file mode 100644
index b1b8aa4049c9..000000000000
--- a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  bash,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "rtl_433-exporter";
-  version = "0.1";
-
-  src = fetchFromGitHub {
-    owner = "mhansen";
-    repo = "rtl_433_prometheus";
-    rev = "v${version}";
-    hash = "sha256-ggtGi1gnpTLGvZnfAW9vyYyU7ELbTRNhXyCMotx+KKU=";
-  };
-
-  postPatch = "substituteInPlace rtl_433_prometheus.go --replace /bin/bash ${bash}/bin/bash";
-
-  vendorHash = "sha256-BsNB0OTwBUu9kK+lSN7EF8ZQH3kFx8P9h4QgcfCvtg4=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) rtl_433; };
-
-  meta = {
-    description = "Prometheus time-series DB exporter for rtl_433 433MHz radio packet decoder";
-    mainProgram = "rtl_433_prometheus";
-    homepage = "https://github.com/mhansen/rtl_433_prometheus";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ zopieux ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99bb5b6a08c1..3baed98698c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-rtl_433-exporter = callPackage ../servers/monitoring/prometheus/rtl_433-exporter.nix { };
   prometheus-sabnzbd-exporter = callPackage ../servers/monitoring/prometheus/sabnzbd-exporter.nix { };
   prometheus-sachet = callPackage ../servers/monitoring/prometheus/sachet.nix { };
   prometheus-script-exporter = callPackage ../servers/monitoring/prometheus/script-exporter.nix { };
