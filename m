From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/68] prometheus-domain-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:56 +0000
Message-ID: <491874.patch.6502cd4fe5e9@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/6502cd4fe5e9b700570b9ba2f5d1efcf9cce09c7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-domain-exporter/package.nix | 36 +++++++++++++++++++
 .../monitoring/prometheus/domain-exporter.nix | 36 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-domain-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/domain-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-domain-exporter/package.nix b/pkgs/by-name/pr/prometheus-domain-exporter/package.nix
new file mode 100644
index 000000000000..eca8d1096e43
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-domain-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "domain-exporter";
+  version = "1.24.1";
+
+  src = fetchFromGitHub {
+    owner = "caarlos0";
+    repo = "domain_exporter";
+    rev = "v${version}";
+    hash = "sha256-qk/shaWY7M2JDx6W4e7z8Nv7yWUZKZNGZE/mj4zCZHw=";
+  };
+
+  vendorHash = "sha256-1j5alRdCbO/ZJhuvVuiSsNBMRm7RqMOY/ex6US7qaxU=";
+
+  doCheck = false; # needs internet connection
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) domain; };
+
+  meta = {
+    homepage = "https://github.com/caarlos0/domain_exporter";
+    description = "Exports the expiration time of your domains as prometheus metrics";
+    mainProgram = "domain_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mmilata
+      peterhoeg
+      caarlos0
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/domain-exporter.nix b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
deleted file mode 100644
index eca8d1096e43..000000000000
--- a/pkgs/servers/monitoring/prometheus/domain-exporter.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "domain-exporter";
-  version = "1.24.1";
-
-  src = fetchFromGitHub {
-    owner = "caarlos0";
-    repo = "domain_exporter";
-    rev = "v${version}";
-    hash = "sha256-qk/shaWY7M2JDx6W4e7z8Nv7yWUZKZNGZE/mj4zCZHw=";
-  };
-
-  vendorHash = "sha256-1j5alRdCbO/ZJhuvVuiSsNBMRm7RqMOY/ex6US7qaxU=";
-
-  doCheck = false; # needs internet connection
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) domain; };
-
-  meta = {
-    homepage = "https://github.com/caarlos0/domain_exporter";
-    description = "Exports the expiration time of your domains as prometheus metrics";
-    mainProgram = "domain_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      mmilata
-      peterhoeg
-      caarlos0
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 985136d9a122..b88cdbff1069 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-domain-exporter = callPackage ../servers/monitoring/prometheus/domain-exporter.nix { };
   prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
   prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
   prometheus-fritzbox-exporter =
