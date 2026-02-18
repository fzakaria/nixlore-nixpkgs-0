From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/68] prometheus-lnd-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:14 +0000
Message-ID: <491874.patch.16f6c4b622d9@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/16f6c4b622d96d7c2c40b8a339365b57c0763b89
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-lnd-exporter/package.nix    | 33 +++++++++++++++++++
 .../monitoring/prometheus/lnd-exporter.nix    | 33 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 33 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-lnd-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/lnd-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-lnd-exporter/package.nix b/pkgs/by-name/pr/prometheus-lnd-exporter/package.nix
new file mode 100644
index 000000000000..082ea63b4e1a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-lnd-exporter/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "lndmon";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "lightninglabs";
+    repo = "lndmon";
+    rev = "v${version}";
+    hash = "sha256-PzmDotyuG8Fgkr6SlBWofqQamDG39v65fFjRUKjIWWM=";
+  };
+
+  vendorHash = "sha256-6wBA9OZcjGsbIgWzMXlcT2571sFvtYqIsHRfLAz/o60=";
+
+  # Irrelevant tools dependencies.
+  excludedPackages = [ "./tools" ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) lnd; };
+
+  meta = {
+    homepage = "https://github.com/lightninglabs/lndmon";
+    description = "Prometheus exporter for lnd (Lightning Network Daemon)";
+    mainProgram = "lndmon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mmilata ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/lnd-exporter.nix b/pkgs/servers/monitoring/prometheus/lnd-exporter.nix
deleted file mode 100644
index 082ea63b4e1a..000000000000
--- a/pkgs/servers/monitoring/prometheus/lnd-exporter.nix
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
-  pname = "lndmon";
-  version = "0.2.8";
-
-  src = fetchFromGitHub {
-    owner = "lightninglabs";
-    repo = "lndmon";
-    rev = "v${version}";
-    hash = "sha256-PzmDotyuG8Fgkr6SlBWofqQamDG39v65fFjRUKjIWWM=";
-  };
-
-  vendorHash = "sha256-6wBA9OZcjGsbIgWzMXlcT2571sFvtYqIsHRfLAz/o60=";
-
-  # Irrelevant tools dependencies.
-  excludedPackages = [ "./tools" ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) lnd; };
-
-  meta = {
-    homepage = "https://github.com/lightninglabs/lndmon";
-    description = "Prometheus exporter for lnd (Lightning Network Daemon)";
-    mainProgram = "lndmon";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mmilata ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61df761e97a4..1ddea64b329c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-lnd-exporter = callPackage ../servers/monitoring/prometheus/lnd-exporter.nix { };
   prometheus-mail-exporter = callPackage ../servers/monitoring/prometheus/mail-exporter.nix { };
   prometheus-mikrotik-exporter =
     callPackage ../servers/monitoring/prometheus/mikrotik-exporter.nix
