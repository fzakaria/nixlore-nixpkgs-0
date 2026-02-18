From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/68] prometheus-sachet: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:36 +0000
Message-ID: <491874.patch.9f930342519b@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/9f930342519bcbbc00439395a4f7ea5cde0945a6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pr/prometheus-sachet/package.nix | 27 +++++++++++++++++++
 pkgs/servers/monitoring/prometheus/sachet.nix | 27 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-sachet/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/sachet.nix

diff --git a/pkgs/by-name/pr/prometheus-sachet/package.nix b/pkgs/by-name/pr/prometheus-sachet/package.nix
new file mode 100644
index 000000000000..27384f4ac18e
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-sachet/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sachet";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "messagebird";
+    repo = "sachet";
+    tag = version;
+    hash = "sha256-zcFViE1/B+wrkxZ3YIyfy2IBbxLvXOf8iK/6eqZb1ZQ=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "SMS alerting tool for Prometheus's Alertmanager";
+    mainProgram = "sachet";
+    homepage = "https://github.com/messagebird/sachet";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ govanify ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/sachet.nix b/pkgs/servers/monitoring/prometheus/sachet.nix
deleted file mode 100644
index 27384f4ac18e..000000000000
--- a/pkgs/servers/monitoring/prometheus/sachet.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "sachet";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "messagebird";
-    repo = "sachet";
-    tag = version;
-    hash = "sha256-zcFViE1/B+wrkxZ3YIyfy2IBbxLvXOf8iK/6eqZb1ZQ=";
-  };
-
-  vendorHash = null;
-
-  meta = {
-    description = "SMS alerting tool for Prometheus's Alertmanager";
-    mainProgram = "sachet";
-    homepage = "https://github.com/messagebird/sachet";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ govanify ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 814af6505cc8..7624245c6924 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-sachet = callPackage ../servers/monitoring/prometheus/sachet.nix { };
   prometheus-script-exporter = callPackage ../servers/monitoring/prometheus/script-exporter.nix { };
   prometheus-shelly-exporter = callPackage ../servers/monitoring/prometheus/shelly-exporter.nix { };
   prometheus-smokeping-prober = callPackage ../servers/monitoring/prometheus/smokeping-prober.nix { };
