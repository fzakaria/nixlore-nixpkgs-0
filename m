From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/68] prometheus-mikrotik-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:16 +0000
Message-ID: <491874.patch.90caddcff477@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/90caddcff47762654298bc46a2c3735826f92495
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-mikrotik-exporter/package.nix  | 32 +++++++++++++++++++
 .../prometheus/mikrotik-exporter.nix          | 32 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 32 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix b/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix
new file mode 100644
index 000000000000..bb6186dcbeab
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "mikrotik-exporter-unstable";
+  version = "2021-08-10";
+
+  src = fetchFromGitHub {
+    owner = "nshttpd";
+    repo = "mikrotik-exporter";
+    rev = "4bfa7adfef500ff621a677adfab1f7010af920d1";
+    hash = "sha256-xmQTFx2BFBiKxRgfgGSG8h8nb18uviCAORS8VIILFu8=";
+  };
+
+  vendorHash = "sha256-rRIQo+367nHdtgfisBka0Yn6f4P75Mm3Ead4CscnRCw=";
+
+  doCheck = false;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) mikrotik; };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Prometheus MikroTik device(s) exporter";
+    mainProgram = "mikrotik-exporter";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mmilata ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix b/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix
deleted file mode 100644
index bb6186dcbeab..000000000000
--- a/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "mikrotik-exporter-unstable";
-  version = "2021-08-10";
-
-  src = fetchFromGitHub {
-    owner = "nshttpd";
-    repo = "mikrotik-exporter";
-    rev = "4bfa7adfef500ff621a677adfab1f7010af920d1";
-    hash = "sha256-xmQTFx2BFBiKxRgfgGSG8h8nb18uviCAORS8VIILFu8=";
-  };
-
-  vendorHash = "sha256-rRIQo+367nHdtgfisBka0Yn6f4P75Mm3Ead4CscnRCw=";
-
-  doCheck = false;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) mikrotik; };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Prometheus MikroTik device(s) exporter";
-    mainProgram = "mikrotik-exporter";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mmilata ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ec25c49267d..c9de29f00c5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-mikrotik-exporter =
-    callPackage ../servers/monitoring/prometheus/mikrotik-exporter.nix
-      { };
   prometheus-modemmanager-exporter =
     callPackage ../servers/monitoring/prometheus/modemmanager-exporter.nix
       { };
