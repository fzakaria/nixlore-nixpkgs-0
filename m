From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/68] prometheus-bird-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:49 +0000
Message-ID: <491874.patch.36b720b6eb7d@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/36b720b6eb7d71fbeedfc08dae9aa489c23746d6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-bird-exporter/package.nix   | 30 +++++++++++++++++++
 .../monitoring/prometheus/bird-exporter.nix   | 30 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 30 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-bird-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/bird-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-bird-exporter/package.nix b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
new file mode 100644
index 000000000000..64519fbf8418
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "bird-exporter";
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "czerwonk";
+    repo = "bird_exporter";
+    rev = version;
+    sha256 = "sha256-aClwJ+J83iuZbfNP+Y1vKEjBULD5wh/R3TMceCccacc=";
+  };
+
+  vendorHash = "sha256-0EXRpehdpOYpq6H9udmNnQ24EucvAcPUKOlFSAAewbE=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) bird; };
+
+  meta = {
+    description = "Prometheus exporter for the bird routing daemon";
+    mainProgram = "bird_exporter";
+    homepage = "https://github.com/czerwonk/bird_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/bird-exporter.nix b/pkgs/servers/monitoring/prometheus/bird-exporter.nix
deleted file mode 100644
index 64519fbf8418..000000000000
--- a/pkgs/servers/monitoring/prometheus/bird-exporter.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "bird-exporter";
-  version = "1.4.3";
-
-  src = fetchFromGitHub {
-    owner = "czerwonk";
-    repo = "bird_exporter";
-    rev = version;
-    sha256 = "sha256-aClwJ+J83iuZbfNP+Y1vKEjBULD5wh/R3TMceCccacc=";
-  };
-
-  vendorHash = "sha256-0EXRpehdpOYpq6H9udmNnQ24EucvAcPUKOlFSAAewbE=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) bird; };
-
-  meta = {
-    description = "Prometheus exporter for the bird routing daemon";
-    mainProgram = "bird_exporter";
-    homepage = "https://github.com/czerwonk/bird_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lukegb ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a344ba34db3a..a89de1424474 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-bird-exporter = callPackage ../servers/monitoring/prometheus/bird-exporter.nix { };
   prometheus-bitcoin-exporter = callPackage ../servers/monitoring/prometheus/bitcoin-exporter.nix { };
   prometheus-blackbox-exporter =
     callPackage ../servers/monitoring/prometheus/blackbox-exporter.nix
