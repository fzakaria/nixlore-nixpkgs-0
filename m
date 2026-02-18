From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/68] prometheus-smokeping-prober: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:39 +0000
Message-ID: <491874.patch.cb42950ee213@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/cb42950ee21322cdf4df77641505653cd099c7a7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-smokeping-prober/package.nix   | 49 +++++++++++++++++++
 .../prometheus/smokeping-prober.nix           | 49 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-smokeping-prober/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/smokeping-prober.nix

diff --git a/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix b/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix
new file mode 100644
index 000000000000..eeed06ca0d26
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "smokeping_prober";
+  version = "0.10.0";
+
+  ldflags =
+    let
+      setVars = rec {
+        Version = version;
+        Revision = "722200c4adbd6d1e5d847dfbbd9dec07aa4ca38d";
+        Branch = Revision;
+        BuildUser = "nix";
+      };
+      varFlags = lib.concatStringsSep " " (
+        lib.mapAttrsToList (name: value: "-X github.com/prometheus/common/version.${name}=${value}") setVars
+      );
+    in
+    [
+      "${varFlags}"
+      "-s"
+      "-w"
+    ];
+
+  src = fetchFromGitHub {
+    owner = "SuperQ";
+    repo = "smokeping_prober";
+    rev = "v${version}";
+    sha256 = "sha256-dsdwXBTAPkMjaAWBjkNiJEaKi5cIcr1qctVDTuzmjAo=";
+  };
+  vendorHash = "sha256-anc4YtkfkPt8mXRZcVD8kQt2X2O3SCpRWPIqV4yz92E=";
+
+  doCheck = true;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) smokeping; };
+
+  meta = {
+    description = "Prometheus exporter for sending continual ICMP/UDP pings";
+    mainProgram = "smokeping_prober";
+    homepage = "https://github.com/SuperQ/smokeping_prober";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/smokeping-prober.nix b/pkgs/servers/monitoring/prometheus/smokeping-prober.nix
deleted file mode 100644
index eeed06ca0d26..000000000000
--- a/pkgs/servers/monitoring/prometheus/smokeping-prober.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "smokeping_prober";
-  version = "0.10.0";
-
-  ldflags =
-    let
-      setVars = rec {
-        Version = version;
-        Revision = "722200c4adbd6d1e5d847dfbbd9dec07aa4ca38d";
-        Branch = Revision;
-        BuildUser = "nix";
-      };
-      varFlags = lib.concatStringsSep " " (
-        lib.mapAttrsToList (name: value: "-X github.com/prometheus/common/version.${name}=${value}") setVars
-      );
-    in
-    [
-      "${varFlags}"
-      "-s"
-      "-w"
-    ];
-
-  src = fetchFromGitHub {
-    owner = "SuperQ";
-    repo = "smokeping_prober";
-    rev = "v${version}";
-    sha256 = "sha256-dsdwXBTAPkMjaAWBjkNiJEaKi5cIcr1qctVDTuzmjAo=";
-  };
-  vendorHash = "sha256-anc4YtkfkPt8mXRZcVD8kQt2X2O3SCpRWPIqV4yz92E=";
-
-  doCheck = true;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) smokeping; };
-
-  meta = {
-    description = "Prometheus exporter for sending continual ICMP/UDP pings";
-    mainProgram = "smokeping_prober";
-    homepage = "https://github.com/SuperQ/smokeping_prober";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lukegb ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cb5f3be3bc9..bba58f2d8c30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-smokeping-prober = callPackage ../servers/monitoring/prometheus/smokeping-prober.nix { };
   prometheus-snmp-exporter = callPackage ../servers/monitoring/prometheus/snmp-exporter.nix { };
   prometheus-statsd-exporter = callPackage ../servers/monitoring/prometheus/statsd-exporter.nix { };
   prometheus-sql-exporter = callPackage ../servers/monitoring/prometheus/sql-exporter.nix { };
