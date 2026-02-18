From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/68] prometheus-process-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:30 +0000
Message-ID: <491874.patch.f8ae906a691d@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/f8ae906a691dfe9fa820c66e9c5dc9af6cbc63fb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-process-exporter/package.nix   | 36 +++++++++++++++++++
 .../prometheus/process-exporter.nix           | 36 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-process-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/process-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-process-exporter/package.nix b/pkgs/by-name/pr/prometheus-process-exporter/package.nix
new file mode 100644
index 000000000000..1c77acfbf356
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-process-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "process-exporter";
+  version = "0.8.7";
+
+  src = fetchFromGitHub {
+    owner = "ncabatoff";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-dxXBhrZdYM+mH73K/cdaSmfzbzZaPJYCTzcfXGYMlyY=";
+  };
+
+  vendorHash = "sha256-3uhwP8WgZ+zmP6Ex1xcQIj/qGoAot/YC3Vu+leMqEQ4=";
+
+  postPatch = ''
+    substituteInPlace proc/read_test.go --replace /bin/cat cat
+  '';
+
+  doCheck = true;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) process; };
+
+  meta = {
+    description = "Prometheus exporter that mines /proc to report on selected processes";
+    homepage = "https://github.com/ncabatoff/process-exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _1000101 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/process-exporter.nix b/pkgs/servers/monitoring/prometheus/process-exporter.nix
deleted file mode 100644
index 1c77acfbf356..000000000000
--- a/pkgs/servers/monitoring/prometheus/process-exporter.nix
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
-  pname = "process-exporter";
-  version = "0.8.7";
-
-  src = fetchFromGitHub {
-    owner = "ncabatoff";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-dxXBhrZdYM+mH73K/cdaSmfzbzZaPJYCTzcfXGYMlyY=";
-  };
-
-  vendorHash = "sha256-3uhwP8WgZ+zmP6Ex1xcQIj/qGoAot/YC3Vu+leMqEQ4=";
-
-  postPatch = ''
-    substituteInPlace proc/read_test.go --replace /bin/cat cat
-  '';
-
-  doCheck = true;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) process; };
-
-  meta = {
-    description = "Prometheus exporter that mines /proc to report on selected processes";
-    homepage = "https://github.com/ncabatoff/process-exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ _1000101 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4f8ce95dffe..ad51a04879be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-process-exporter = callPackage ../servers/monitoring/prometheus/process-exporter.nix { };
   prometheus-pve-exporter = callPackage ../servers/monitoring/prometheus/pve-exporter.nix { };
   prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
   prometheus-rabbitmq-exporter =
