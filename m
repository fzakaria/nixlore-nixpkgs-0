From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/68] prometheus-graphite-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:01 +0000
Message-ID: <491874.patch.7419a8d69842@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/7419a8d69842d00d01a5e72f3be36f283068efc4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-graphite-exporter/package.nix  | 41 +++++++++++++++++++
 .../prometheus/graphite-exporter.nix          | 41 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 41 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/graphite-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix b/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
new file mode 100644
index 000000000000..4837b6d6190a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "graphite-exporter";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "graphite_exporter";
+    rev = "v${version}";
+    hash = "sha256-Dr7I4+gQXZYKUMnf/P9DgLYRb4SRaDnvqvDwHfMpAn0=";
+  };
+
+  vendorHash = "sha256-f/ZJi3C11O+xAfXo544tlJcAt0MnTknuRmw01JXj82k=";
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestBacktracking"
+        "TestInconsistentLabelsE2E"
+        "TestIssue111"
+        "TestIssue61"
+        "TestIssue90"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) graphite; };
+
+  meta = {
+    description = "Exporter for metrics exported in the Graphite plaintext protocol";
+    homepage = "https://github.com/prometheus/graphite_exporter";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.misterio77 ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/graphite-exporter.nix b/pkgs/servers/monitoring/prometheus/graphite-exporter.nix
deleted file mode 100644
index 4837b6d6190a..000000000000
--- a/pkgs/servers/monitoring/prometheus/graphite-exporter.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "graphite-exporter";
-  version = "0.16.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "graphite_exporter";
-    rev = "v${version}";
-    hash = "sha256-Dr7I4+gQXZYKUMnf/P9DgLYRb4SRaDnvqvDwHfMpAn0=";
-  };
-
-  vendorHash = "sha256-f/ZJi3C11O+xAfXo544tlJcAt0MnTknuRmw01JXj82k=";
-
-  checkFlags =
-    let
-      skippedTests = [
-        "TestBacktracking"
-        "TestInconsistentLabelsE2E"
-        "TestIssue111"
-        "TestIssue61"
-        "TestIssue90"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) graphite; };
-
-  meta = {
-    description = "Exporter for metrics exported in the Graphite plaintext protocol";
-    homepage = "https://github.com/prometheus/graphite_exporter";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.misterio77 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b7da85693f1..896bd528f206 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-graphite-exporter =
-    callPackage ../servers/monitoring/prometheus/graphite-exporter.nix
-      { };
   prometheus-haproxy-exporter = callPackage ../servers/monitoring/prometheus/haproxy-exporter.nix { };
   prometheus-idrac-exporter = callPackage ../servers/monitoring/prometheus/idrac-exporter.nix { };
   prometheus-imap-mailstat-exporter =
