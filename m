From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/68] prometheus-shelly-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:38 +0000
Message-ID: <491874.patch.dfa0a2ad4a43@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/dfa0a2ad4a43a39f8d6f7fee0b144d56812d6871
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-shelly-exporter/package.nix | 30 +++++++++++++++++++
 .../monitoring/prometheus/shelly-exporter.nix | 30 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 30 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-shelly-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/shelly-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-shelly-exporter/package.nix b/pkgs/by-name/pr/prometheus-shelly-exporter/package.nix
new file mode 100644
index 000000000000..566d8c338077
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-shelly-exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule {
+  pname = "shelly_exporter";
+  version = "0-unstable-2025-03-19";
+
+  src = fetchFromGitHub {
+    owner = "aexel90";
+    repo = "shelly_exporter";
+    rev = "2e82fb01ec9337f6e2c68267e6d43c0f1677c481";
+    hash = "sha256-FYz0hmZiVWL6/bBccOBzFVpjN8HqbG+7+uODC2LwxZk=";
+  };
+
+  vendorHash = "sha256-BCrge2xLT4b4wpYA+zcsH64a/nfV8+HeZF7L49p2gEw=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) shelly; };
+
+  meta = {
+    description = "Shelly humidity sensor exporter for prometheus";
+    mainProgram = "shelly_exporter";
+    homepage = "https://github.com/aexel90/shelly_exporter";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/shelly-exporter.nix b/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
deleted file mode 100644
index 566d8c338077..000000000000
--- a/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule {
-  pname = "shelly_exporter";
-  version = "0-unstable-2025-03-19";
-
-  src = fetchFromGitHub {
-    owner = "aexel90";
-    repo = "shelly_exporter";
-    rev = "2e82fb01ec9337f6e2c68267e6d43c0f1677c481";
-    hash = "sha256-FYz0hmZiVWL6/bBccOBzFVpjN8HqbG+7+uODC2LwxZk=";
-  };
-
-  vendorHash = "sha256-BCrge2xLT4b4wpYA+zcsH64a/nfV8+HeZF7L49p2gEw=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) shelly; };
-
-  meta = {
-    description = "Shelly humidity sensor exporter for prometheus";
-    mainProgram = "shelly_exporter";
-    homepage = "https://github.com/aexel90/shelly_exporter";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a9a1bdc1c6f..8cb5f3be3bc9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-shelly-exporter = callPackage ../servers/monitoring/prometheus/shelly-exporter.nix { };
   prometheus-smokeping-prober = callPackage ../servers/monitoring/prometheus/smokeping-prober.nix { };
   prometheus-snmp-exporter = callPackage ../servers/monitoring/prometheus/snmp-exporter.nix { };
   prometheus-statsd-exporter = callPackage ../servers/monitoring/prometheus/statsd-exporter.nix { };
