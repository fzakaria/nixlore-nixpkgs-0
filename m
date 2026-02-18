From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/68] prometheus-pve-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:31 +0000
Message-ID: <491874.patch.0c81312850c8@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/0c81312850c8492a8c12ae9dd0d359f047c65fce
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-pve-exporter/package.nix    | 43 +++++++++++++++++++
 .../monitoring/prometheus/pve-exporter.nix    | 43 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 43 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-pve-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/pve-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
new file mode 100644
index 000000000000..2babdac3d4ea
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  nixosTests,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "prometheus_pve_exporter";
+  version = "3.8.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-aETUp6ygYvaa9BEFuT1fiQGgdJrslBkQHOMOrcr2Bgc=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    prometheus-client
+    proxmoxer
+    pyyaml
+    requests
+    werkzeug
+    gunicorn
+    wrapt
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pve_exporter" ];
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) pve;
+  };
+
+  meta = {
+    description = "Exposes information gathered from Proxmox VE cluster for use by the Prometheus monitoring system";
+    mainProgram = "pve_exporter";
+    homepage = "https://github.com/prometheus-pve/prometheus-pve-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nukaduka ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/pve-exporter.nix b/pkgs/servers/monitoring/prometheus/pve-exporter.nix
deleted file mode 100644
index 2babdac3d4ea..000000000000
--- a/pkgs/servers/monitoring/prometheus/pve-exporter.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-  nixosTests,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "prometheus_pve_exporter";
-  version = "3.8.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-aETUp6ygYvaa9BEFuT1fiQGgdJrslBkQHOMOrcr2Bgc=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    prometheus-client
-    proxmoxer
-    pyyaml
-    requests
-    werkzeug
-    gunicorn
-    wrapt
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "pve_exporter" ];
-
-  passthru.tests = {
-    inherit (nixosTests.prometheus-exporters) pve;
-  };
-
-  meta = {
-    description = "Exposes information gathered from Proxmox VE cluster for use by the Prometheus monitoring system";
-    mainProgram = "pve_exporter";
-    homepage = "https://github.com/prometheus-pve/prometheus-pve-exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nukaduka ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad51a04879be..33a37f4e8db1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-pve-exporter = callPackage ../servers/monitoring/prometheus/pve-exporter.nix { };
   prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
   prometheus-rabbitmq-exporter =
     callPackage ../servers/monitoring/prometheus/rabbitmq-exporter.nix
