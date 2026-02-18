From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/68] prometheus-kea-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:11 +0000
Message-ID: <491874.patch.766e824a4320@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/766e824a4320b09ec7bc3f4b50ca8ec7a1b8c65e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-kea-exporter/package.nix    | 46 +++++++++++++++++++
 .../monitoring/prometheus/kea-exporter.nix    | 46 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 46 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-kea-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/kea-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-kea-exporter/package.nix b/pkgs/by-name/pr/prometheus-kea-exporter/package.nix
new file mode 100644
index 000000000000..2b2cadba9b01
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-kea-exporter/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  nixosTests,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "kea-exporter";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "kea_exporter";
+    inherit version;
+    hash = "sha256-kn2iwYWcyW90tgfWmzLF7rU06fJyLRzqYKNLOgu/Yqk=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pdm-backend
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    prometheus-client
+    requests
+  ];
+
+  checkPhase = ''
+    $out/bin/kea-exporter --help > /dev/null
+    $out/bin/kea-exporter --version | grep -q ${version}
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) kea;
+  };
+
+  meta = {
+    changelog = "https://github.com/mweinelt/kea-exporter/blob/v${version}/HISTORY";
+    description = "Export Kea Metrics in the Prometheus Exposition Format";
+    mainProgram = "kea-exporter";
+    homepage = "https://github.com/mweinelt/kea-exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/kea-exporter.nix b/pkgs/servers/monitoring/prometheus/kea-exporter.nix
deleted file mode 100644
index 2b2cadba9b01..000000000000
--- a/pkgs/servers/monitoring/prometheus/kea-exporter.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  nixosTests,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "kea-exporter";
-  version = "0.7.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "kea_exporter";
-    inherit version;
-    hash = "sha256-kn2iwYWcyW90tgfWmzLF7rU06fJyLRzqYKNLOgu/Yqk=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    pdm-backend
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    click
-    prometheus-client
-    requests
-  ];
-
-  checkPhase = ''
-    $out/bin/kea-exporter --help > /dev/null
-    $out/bin/kea-exporter --version | grep -q ${version}
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) kea;
-  };
-
-  meta = {
-    changelog = "https://github.com/mweinelt/kea-exporter/blob/v${version}/HISTORY";
-    description = "Export Kea Metrics in the Prometheus Exposition Format";
-    mainProgram = "kea-exporter";
-    homepage = "https://github.com/mweinelt/kea-exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 561b5a39b5dd..5e4f61266916 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-kea-exporter = callPackage ../servers/monitoring/prometheus/kea-exporter.nix { };
   prometheus-keylight-exporter =
     callPackage ../servers/monitoring/prometheus/keylight-exporter.nix
       { };
