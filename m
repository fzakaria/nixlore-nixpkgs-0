From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/68] prometheus-ping-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:27 +0000
Message-ID: <491874.patch.6f4ba75b9d7d@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/6f4ba75b9d7df67c08091359892690cf1dea9fc0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-ping-exporter/package.nix   | 27 +++++++++++++++++++
 .../monitoring/prometheus/ping-exporter.nix   | 27 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-ping-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/ping-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-ping-exporter/package.nix b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
new file mode 100644
index 000000000000..e02fc586d156
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-ping-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "ping-exporter";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "czerwonk";
+    repo = "ping_exporter";
+    rev = version;
+    hash = "sha256-H+HcwDMnRgvEnbaI/tcS457Ir2Xtq30g44EYo4UPCE0=";
+  };
+
+  vendorHash = "sha256-bEJstamu0+EfHL2cduWb/iDeYCp8tzGCS2Lvc7Onp48=";
+
+  meta = {
+    description = "Prometheus exporter for ICMP echo requests";
+    mainProgram = "ping_exporter";
+    homepage = "https://github.com/czerwonk/ping_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nudelsalat ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/ping-exporter.nix b/pkgs/servers/monitoring/prometheus/ping-exporter.nix
deleted file mode 100644
index e02fc586d156..000000000000
--- a/pkgs/servers/monitoring/prometheus/ping-exporter.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "ping-exporter";
-  version = "1.1.4";
-
-  src = fetchFromGitHub {
-    owner = "czerwonk";
-    repo = "ping_exporter";
-    rev = version;
-    hash = "sha256-H+HcwDMnRgvEnbaI/tcS457Ir2Xtq30g44EYo4UPCE0=";
-  };
-
-  vendorHash = "sha256-bEJstamu0+EfHL2cduWb/iDeYCp8tzGCS2Lvc7Onp48=";
-
-  meta = {
-    description = "Prometheus exporter for ICMP echo requests";
-    mainProgram = "ping_exporter";
-    homepage = "https://github.com/czerwonk/ping_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nudelsalat ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc6c025eba41..9aa549c5ab93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-ping-exporter = callPackage ../servers/monitoring/prometheus/ping-exporter.nix { };
   prometheus-postfix-exporter = callPackage ../servers/monitoring/prometheus/postfix-exporter.nix { };
   prometheus-postgres-exporter =
     callPackage ../servers/monitoring/prometheus/postgres-exporter.nix
