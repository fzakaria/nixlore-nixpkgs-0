From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/68] prometheus-knot-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:13 +0000
Message-ID: <491874.patch.77ddd8c56882@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/77ddd8c568820c8904a10873c4d23946d1a13e48
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-knot-exporter/package.nix   | 45 +++++++++++++++++++
 .../monitoring/prometheus/knot-exporter.nix   | 45 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 45 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-knot-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/knot-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-knot-exporter/package.nix b/pkgs/by-name/pr/prometheus-knot-exporter/package.nix
new file mode 100644
index 000000000000..b02cfe0ddedc
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-knot-exporter/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  nixosTests,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "knot-exporter";
+  version = "3.5.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "knot_exporter";
+    inherit version;
+    hash = "sha256-sCmzYS6mjEUHomA25HRxJs2X+9Uv50ll4tqR2BAj0ro=";
+  };
+
+  build-system = [
+    python3.pkgs.hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    libknot
+    prometheus-client
+    psutil
+  ];
+
+  pythonImportsCheck = [
+    "knot_exporter"
+  ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) knot; };
+
+  meta = {
+    description = "Prometheus exporter for Knot DNS";
+    homepage = "https://gitlab.nic.cz/knot/knot-dns/-/tree/master/python/knot_exporter";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      ma27
+      hexa
+    ];
+    mainProgram = "knot-exporter";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
deleted file mode 100644
index b02cfe0ddedc..000000000000
--- a/pkgs/servers/monitoring/prometheus/knot-exporter.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-  nixosTests,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "knot-exporter";
-  version = "3.5.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "knot_exporter";
-    inherit version;
-    hash = "sha256-sCmzYS6mjEUHomA25HRxJs2X+9Uv50ll4tqR2BAj0ro=";
-  };
-
-  build-system = [
-    python3.pkgs.hatchling
-  ];
-
-  dependencies = with python3.pkgs; [
-    libknot
-    prometheus-client
-    psutil
-  ];
-
-  pythonImportsCheck = [
-    "knot_exporter"
-  ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) knot; };
-
-  meta = {
-    description = "Prometheus exporter for Knot DNS";
-    homepage = "https://gitlab.nic.cz/knot/knot-dns/-/tree/master/python/knot_exporter";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      ma27
-      hexa
-    ];
-    mainProgram = "knot-exporter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bf240a0b8c8..61df761e97a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-knot-exporter = callPackage ../servers/monitoring/prometheus/knot-exporter.nix { };
   prometheus-lnd-exporter = callPackage ../servers/monitoring/prometheus/lnd-exporter.nix { };
   prometheus-mail-exporter = callPackage ../servers/monitoring/prometheus/mail-exporter.nix { };
   prometheus-mikrotik-exporter =
