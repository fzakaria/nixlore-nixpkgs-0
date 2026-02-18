From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/68] prometheus-bitcoin-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:50 +0000
Message-ID: <491874.patch.15da0fb73a81@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/15da0fb73a81e9447b369b5e232c4ae67fe47a19
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-bitcoin-exporter/package.nix   | 46 +++++++++++++++++++
 .../prometheus/bitcoin-exporter.nix           | 46 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 46 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-bitcoin-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-bitcoin-exporter/package.nix b/pkgs/by-name/pr/prometheus-bitcoin-exporter/package.nix
new file mode 100644
index 000000000000..a17a7ce5dc69
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-bitcoin-exporter/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bitcoin-prometheus-exporter";
+  version = "0.9.0";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "jvstein";
+    repo = pname;
+    tag = "v${version}";
+    sha256 = "sha256-08QG/5Kj++rjWz7OciqKSJUk00lSJCbfB5XwwP+h4so=";
+  };
+
+  # Copying bitcoind-monitor.py is enough.
+  # The makefile builds docker containers.
+  dontBuild = true;
+
+  propagatedBuildInputs = with python3Packages; [
+    prometheus-client
+    python-bitcoinlib
+    riprova
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bitcoind-monitor.py $out/bin/
+
+    mkdir -p $out/share/${pname}
+    cp -r dashboard README.md $out/share/${pname}/
+  '';
+
+  meta = {
+    description = "Prometheus exporter for Bitcoin Core nodes";
+    mainProgram = "bitcoind-monitor.py";
+    homepage = "https://github.com/jvstein/bitcoin-prometheus-exporter";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mmilata ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
deleted file mode 100644
index a17a7ce5dc69..000000000000
--- a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "bitcoin-prometheus-exporter";
-  version = "0.9.0";
-
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "jvstein";
-    repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-08QG/5Kj++rjWz7OciqKSJUk00lSJCbfB5XwwP+h4so=";
-  };
-
-  # Copying bitcoind-monitor.py is enough.
-  # The makefile builds docker containers.
-  dontBuild = true;
-
-  propagatedBuildInputs = with python3Packages; [
-    prometheus-client
-    python-bitcoinlib
-    riprova
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bitcoind-monitor.py $out/bin/
-
-    mkdir -p $out/share/${pname}
-    cp -r dashboard README.md $out/share/${pname}/
-  '';
-
-  meta = {
-    description = "Prometheus exporter for Bitcoin Core nodes";
-    mainProgram = "bitcoind-monitor.py";
-    homepage = "https://github.com/jvstein/bitcoin-prometheus-exporter";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mmilata ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a89de1424474..4cbcc3cd1f36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-bitcoin-exporter = callPackage ../servers/monitoring/prometheus/bitcoin-exporter.nix { };
   prometheus-blackbox-exporter =
     callPackage ../servers/monitoring/prometheus/blackbox-exporter.nix
       { };
