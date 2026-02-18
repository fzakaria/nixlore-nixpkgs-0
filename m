From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/68] prom2json: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:43 +0000
Message-ID: <491874.patch.6074f37164eb@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/6074f37164eb7105e90d7b7db5cc9ef205f3f977
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pr/prom2json/package.nix         | 27 +++++++++++++++++++
 .../monitoring/prometheus/prom2json.nix       | 27 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/pr/prom2json/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/prom2json.nix

diff --git a/pkgs/by-name/pr/prom2json/package.nix b/pkgs/by-name/pr/prom2json/package.nix
new file mode 100644
index 000000000000..053a810d8345
--- /dev/null
+++ b/pkgs/by-name/pr/prom2json/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "prom2json";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "prometheus";
+    repo = "prom2json";
+    sha256 = "sha256-Zd3p1anHleKAkFcHEx7tgpxjTlb5OvdWXFNNyfJ63+w=";
+  };
+
+  vendorHash = "sha256-PZXuhPpO02ix88RtBpsGaQxgQNVn+LW09rrN66+mCpw=";
+
+  meta = {
+    description = "Tool to scrape a Prometheus client and dump the result as JSON";
+    mainProgram = "prom2json";
+    homepage = "https://github.com/prometheus/prom2json";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/prom2json.nix b/pkgs/servers/monitoring/prometheus/prom2json.nix
deleted file mode 100644
index 053a810d8345..000000000000
--- a/pkgs/servers/monitoring/prometheus/prom2json.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "prom2json";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "prometheus";
-    repo = "prom2json";
-    sha256 = "sha256-Zd3p1anHleKAkFcHEx7tgpxjTlb5OvdWXFNNyfJ63+w=";
-  };
-
-  vendorHash = "sha256-PZXuhPpO02ix88RtBpsGaQxgQNVn+LW09rrN66+mCpw=";
-
-  meta = {
-    description = "Tool to scrape a Prometheus client and dump the result as JSON";
-    mainProgram = "prom2json";
-    homepage = "https://github.com/prometheus/prom2json";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70ef90e6905b..db659d0a8e18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus-apcupsd-exporter = callPackage ../servers/monitoring/prometheus/apcupsd-exporter.nix { };
   prometheus-artifactory-exporter =
     callPackage ../servers/monitoring/prometheus/artifactory-exporter.nix
