From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/68] prometheus-jitsi-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:07 +0000
Message-ID: <491874.patch.6fef0f1da88a@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/6fef0f1da88aa09a07267f6066ef3a0e4eff2aa2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-jitsi-exporter/package.nix  | 29 +++++++++++++++++++
 .../monitoring/prometheus/jitsi-exporter.nix  | 29 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 29 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-jitsi-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/jitsi-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-jitsi-exporter/package.nix b/pkgs/by-name/pr/prometheus-jitsi-exporter/package.nix
new file mode 100644
index 000000000000..08b28cab043c
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-jitsi-exporter/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchgit,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "jitsiexporter";
+  version = "0.2.18";
+
+  src = fetchgit {
+    url = "https://git.xsfx.dev/prometheus/jitsiexporter";
+    rev = "v${version}";
+    sha256 = "1cf46wp96d9dwlwlffcgbcr0v3xxxfdv6il0zqkm2i7cfsfw0skf";
+  };
+
+  vendorHash = null;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) jitsi; };
+
+  meta = {
+    description = "Export Jitsi Videobridge metrics to Prometheus";
+    mainProgram = "jitsiexporter";
+    homepage = "https://git.xsfx.dev/prometheus/jitsiexporter";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix b/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
deleted file mode 100644
index 08b28cab043c..000000000000
--- a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchgit,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "jitsiexporter";
-  version = "0.2.18";
-
-  src = fetchgit {
-    url = "https://git.xsfx.dev/prometheus/jitsiexporter";
-    rev = "v${version}";
-    sha256 = "1cf46wp96d9dwlwlffcgbcr0v3xxxfdv6il0zqkm2i7cfsfw0skf";
-  };
-
-  vendorHash = null;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) jitsi; };
-
-  meta = {
-    description = "Export Jitsi Videobridge metrics to Prometheus";
-    mainProgram = "jitsiexporter";
-    homepage = "https://git.xsfx.dev/prometheus/jitsiexporter";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e4eff775bd8..aea67530b153 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-jitsi-exporter = callPackage ../servers/monitoring/prometheus/jitsi-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix { };
   prometheus-json-exporter = callPackage ../servers/monitoring/prometheus/json-exporter.nix { };
   prometheus-junos-czerwonk-exporter =
