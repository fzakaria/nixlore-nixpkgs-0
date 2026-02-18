From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/68] prometheus-blackbox-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:51 +0000
Message-ID: <491874.patch.0f1e903c9f67@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/0f1e903c9f67ebbe9076228b5d7da23efe4d2fde
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-blackbox-exporter/package.nix  | 49 +++++++++++++++++++
 .../prometheus/blackbox-exporter.nix          | 49 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 49 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/blackbox-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
new file mode 100644
index 000000000000..5761984cbf0c
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "blackbox_exporter";
+  version = "0.28.0";
+  rev = "v${version}";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "prometheus";
+    repo = "blackbox_exporter";
+    sha256 = "sha256-Wt4AVBDptGJ4BlPzdaym5YyXRo0ApBDGEhoSrX7oRf4=";
+  };
+
+  vendorHash = "sha256-WhXKBG1eCbXFQZmLwKsxjVV6uAfCMEIqco8Jr+vNdPI=";
+
+  # dns-lookup is performed for the tests
+  doCheck = false;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) blackbox; };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${rev}"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+  ];
+
+  meta = {
+    description = "Blackbox probing of endpoints over HTTP, HTTPS, DNS, TCP and ICMP";
+    mainProgram = "blackbox_exporter";
+    homepage = "https://github.com/prometheus/blackbox_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      globin
+      fpletz
+      Frostman
+      ma27
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix b/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
deleted file mode 100644
index 5761984cbf0c..000000000000
--- a/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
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
-  pname = "blackbox_exporter";
-  version = "0.28.0";
-  rev = "v${version}";
-
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "prometheus";
-    repo = "blackbox_exporter";
-    sha256 = "sha256-Wt4AVBDptGJ4BlPzdaym5YyXRo0ApBDGEhoSrX7oRf4=";
-  };
-
-  vendorHash = "sha256-WhXKBG1eCbXFQZmLwKsxjVV6uAfCMEIqco8Jr+vNdPI=";
-
-  # dns-lookup is performed for the tests
-  doCheck = false;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) blackbox; };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/prometheus/common/version.Version=${version}"
-    "-X github.com/prometheus/common/version.Revision=${rev}"
-    "-X github.com/prometheus/common/version.Branch=unknown"
-    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
-    "-X github.com/prometheus/common/version.BuildDate=unknown"
-  ];
-
-  meta = {
-    description = "Blackbox probing of endpoints over HTTP, HTTPS, DNS, TCP and ICMP";
-    mainProgram = "blackbox_exporter";
-    homepage = "https://github.com/prometheus/blackbox_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      globin
-      fpletz
-      Frostman
-      ma27
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cbcc3cd1f36..ae1184dae364 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-blackbox-exporter =
-    callPackage ../servers/monitoring/prometheus/blackbox-exporter.nix
-      { };
   prometheus-cloudflare-exporter =
     callPackage ../servers/monitoring/prometheus/cloudflare-exporter.nix
       { };
