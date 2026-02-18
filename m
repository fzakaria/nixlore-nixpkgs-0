From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/68] prometheus-modemmanager-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:17 +0000
Message-ID: <491874.patch.33ab25de54fa@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/33ab25de54fa20d78c12970492073392b63b47b8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../package.nix                               | 30 +++++++++++++++++++
 .../prometheus/modemmanager-exporter.nix      | 30 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 30 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-modemmanager-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/modemmanager-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-modemmanager-exporter/package.nix b/pkgs/by-name/pr/prometheus-modemmanager-exporter/package.nix
new file mode 100644
index 000000000000..48353a89e5bf
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-modemmanager-exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "modemmanager-exporter";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "mdlayher";
+    repo = "modemmanager_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-wQATmTjYsm1J2DicPryoa/jVpbLjXz+1TTQUH5yGV6w=";
+  };
+
+  vendorHash = "sha256-wGCRpFnt9bxc5Ygg6H1kI9sXB4mVFBdLeaahAFtvNbg=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) modemmanager; };
+
+  meta = {
+    homepage = "https://github.com/mdlayher/modemmanager_exporter";
+    description = "Prometheus exporter for ModemManager and its devices";
+    mainProgram = "modemmanager_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mdlayher ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/modemmanager-exporter.nix b/pkgs/servers/monitoring/prometheus/modemmanager-exporter.nix
deleted file mode 100644
index 48353a89e5bf..000000000000
--- a/pkgs/servers/monitoring/prometheus/modemmanager-exporter.nix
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
-  pname = "modemmanager-exporter";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "mdlayher";
-    repo = "modemmanager_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-wQATmTjYsm1J2DicPryoa/jVpbLjXz+1TTQUH5yGV6w=";
-  };
-
-  vendorHash = "sha256-wGCRpFnt9bxc5Ygg6H1kI9sXB4mVFBdLeaahAFtvNbg=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) modemmanager; };
-
-  meta = {
-    homepage = "https://github.com/mdlayher/modemmanager_exporter";
-    description = "Prometheus exporter for ModemManager and its devices";
-    mainProgram = "modemmanager_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mdlayher ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9de29f00c5b..574ce9ec8572 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-modemmanager-exporter =
-    callPackage ../servers/monitoring/prometheus/modemmanager-exporter.nix
-      { };
   prometheus-mongodb-exporter = callPackage ../servers/monitoring/prometheus/mongodb-exporter.nix { };
   prometheus-nats-exporter = callPackage ../servers/monitoring/prometheus/nats-exporter.nix { };
   prometheus-nextcloud-exporter =
