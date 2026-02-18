From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/68] prometheus-flow-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:58 +0000
Message-ID: <491874.patch.623c95da6f9a@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/623c95da6f9ad5c801bf79ccc7797fba61cedc39
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-flow-exporter/package.nix   | 28 +++++++++++++++++++
 .../monitoring/prometheus/flow-exporter.nix   | 28 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-flow-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/flow-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-flow-exporter/package.nix b/pkgs/by-name/pr/prometheus-flow-exporter/package.nix
new file mode 100644
index 000000000000..84a6fc634a05
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-flow-exporter/package.nix
@@ -0,0 +1,28 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "flow-exporter";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "neptune-networks";
+    repo = pname;
+    sha256 = "sha256-6FqupoYWRvex7XhM7ly8f7ICnuS9JvCRIVEBIJe+64k=";
+  };
+
+  vendorHash = "sha256-2raOUOPiMUMydIsfSsnwUAAiM7WyMio1NgL1EoADr2s=";
+
+  meta = {
+    description = "Export network flows from kafka to Prometheus";
+    mainProgram = "flow-exporter";
+    homepage = "https://github.com/neptune-networks/flow-exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kloenk ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/flow-exporter.nix b/pkgs/servers/monitoring/prometheus/flow-exporter.nix
deleted file mode 100644
index 84a6fc634a05..000000000000
--- a/pkgs/servers/monitoring/prometheus/flow-exporter.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildGoModule rec {
-  pname = "flow-exporter";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "neptune-networks";
-    repo = pname;
-    sha256 = "sha256-6FqupoYWRvex7XhM7ly8f7ICnuS9JvCRIVEBIJe+64k=";
-  };
-
-  vendorHash = "sha256-2raOUOPiMUMydIsfSsnwUAAiM7WyMio1NgL1EoADr2s=";
-
-  meta = {
-    description = "Export network flows from kafka to Prometheus";
-    mainProgram = "flow-exporter";
-    homepage = "https://github.com/neptune-networks/flow-exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kloenk ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d53cc6477afd..e1f0c4384262 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
   prometheus-fritzbox-exporter =
     callPackage ../servers/monitoring/prometheus/fritzbox-exporter.nix
       { };
