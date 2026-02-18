From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/68] prometheus-unbound-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:44 +0000
Message-ID: <491874.patch.b444c2fc99c5@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/b444c2fc99c5bf48041f07ac0fdb3d3c426979ce
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-unbound-exporter/package.nix   | 36 +++++++++++++++++++
 .../prometheus/unbound-exporter.nix           | 36 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-unbound-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/unbound-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix b/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix
new file mode 100644
index 000000000000..ac0a4e2e934c
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-unbound-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+let
+  version = "0.5.0";
+in
+buildGoModule {
+  pname = "unbound_exporter";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "letsencrypt";
+    repo = "unbound_exporter";
+    tag = "v${version}";
+    hash = "sha256-xVc6xES3YdKIaP6rwAzI0/RLoer7bcq7VAmfjYii8VI=";
+  };
+
+  vendorHash = "sha256-6ZiBXQRsmlUU7h9Dvlb5WHnYAjrrhbw0rypP5ChoKPs=";
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) unbound;
+  };
+
+  meta = {
+    changelog = "https://github.com/letsencrypt/unbound_exporter/releases/tag/v${version}";
+    description = "Prometheus exporter for Unbound DNS resolver";
+    mainProgram = "unbound_exporter";
+    homepage = "https://github.com/letsencrypt/unbound_exporter/tree/main";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/unbound-exporter.nix b/pkgs/servers/monitoring/prometheus/unbound-exporter.nix
deleted file mode 100644
index ac0a4e2e934c..000000000000
--- a/pkgs/servers/monitoring/prometheus/unbound-exporter.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-let
-  version = "0.5.0";
-in
-buildGoModule {
-  pname = "unbound_exporter";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "letsencrypt";
-    repo = "unbound_exporter";
-    tag = "v${version}";
-    hash = "sha256-xVc6xES3YdKIaP6rwAzI0/RLoer7bcq7VAmfjYii8VI=";
-  };
-
-  vendorHash = "sha256-6ZiBXQRsmlUU7h9Dvlb5WHnYAjrrhbw0rypP5ChoKPs=";
-
-  passthru.tests = {
-    inherit (nixosTests.prometheus-exporters) unbound;
-  };
-
-  meta = {
-    changelog = "https://github.com/letsencrypt/unbound_exporter/releases/tag/v${version}";
-    description = "Prometheus exporter for Unbound DNS resolver";
-    mainProgram = "unbound_exporter";
-    homepage = "https://github.com/letsencrypt/unbound_exporter/tree/main";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9d9dec2282c..fc0d5c95a515 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-unbound-exporter = callPackage ../servers/monitoring/prometheus/unbound-exporter.nix { };
   prometheus-v2ray-exporter = callPackage ../servers/monitoring/prometheus/v2ray-exporter.nix { };
   prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
   prometheus-wireguard-exporter =
