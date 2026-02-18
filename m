From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/68] prometheus-snmp-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:40 +0000
Message-ID: <491874.patch.f52204c174ca@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/f52204c174ca0de84046f5ee0a1371b3a2a97f87
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-snmp-exporter/package.nix   | 36 +++++++++++++++++++
 .../monitoring/prometheus/snmp-exporter.nix   | 36 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/snmp-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix b/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
new file mode 100644
index 000000000000..42e6f7855d8e
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  net-snmp,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "snmp_exporter";
+  version = "0.30.1";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "snmp_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-vLgqcqjnUvXYlxVyybDvra9YY5Im17L4I3LLf77tR8M=";
+  };
+
+  vendorHash = "sha256-3Rjt91Xb0Y5OCkwGQVQLZ6zK0+xVk8XNrGfax6zZJ7o=";
+
+  buildInputs = [ net-snmp ];
+
+  doCheck = true;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) snmp; };
+
+  meta = {
+    description = "SNMP Exporter for Prometheus";
+    homepage = "https://github.com/prometheus/snmp_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      Frostman
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/snmp-exporter.nix b/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
deleted file mode 100644
index 42e6f7855d8e..000000000000
--- a/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  net-snmp,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "snmp_exporter";
-  version = "0.30.1";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "snmp_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-vLgqcqjnUvXYlxVyybDvra9YY5Im17L4I3LLf77tR8M=";
-  };
-
-  vendorHash = "sha256-3Rjt91Xb0Y5OCkwGQVQLZ6zK0+xVk8XNrGfax6zZJ7o=";
-
-  buildInputs = [ net-snmp ];
-
-  doCheck = true;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) snmp; };
-
-  meta = {
-    description = "SNMP Exporter for Prometheus";
-    homepage = "https://github.com/prometheus/snmp_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      Frostman
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bba58f2d8c30..5d12e89e8ca9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-snmp-exporter = callPackage ../servers/monitoring/prometheus/snmp-exporter.nix { };
   prometheus-statsd-exporter = callPackage ../servers/monitoring/prometheus/statsd-exporter.nix { };
   prometheus-sql-exporter = callPackage ../servers/monitoring/prometheus/sql-exporter.nix { };
   prometheus-systemd-exporter = callPackage ../servers/monitoring/prometheus/systemd-exporter.nix { };
