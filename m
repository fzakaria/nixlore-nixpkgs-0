From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/68] prometheus-imap-mailstat-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:04 +0000
Message-ID: <491874.patch.bf49602e5068@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/bf49602e5068b146693006bb1eed64fd92e6e4ef
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../package.nix                               | 31 +++++++++++++++++++
 .../prometheus/imap-mailstat-exporter.nix     | 31 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 31 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/imap-mailstat-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
new file mode 100644
index 000000000000..eab71766d14c
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "imap-mailstat-exporter";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bt909";
+    repo = "imap-mailstat-exporter";
+    tag = "v${version}";
+    hash = "sha256-aR/94C9SI+FPs3zg3bpexmgGYrhxghyHwpXj25x0yuw=";
+  };
+
+  vendorHash = "sha256-M5Ho4CiO5DC6mWzenXEo2pu0WLHj5S8AV3oEFwD31Sw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  meta = {
+    description = "Export Prometheus-style metrics about how many emails you have in your INBOX and in additional configured folders";
+    mainProgram = "imap-mailstat-exporter";
+    homepage = "https://github.com/bt909/imap-mailstat-exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ raboof ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/imap-mailstat-exporter.nix b/pkgs/servers/monitoring/prometheus/imap-mailstat-exporter.nix
deleted file mode 100644
index eab71766d14c..000000000000
--- a/pkgs/servers/monitoring/prometheus/imap-mailstat-exporter.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "imap-mailstat-exporter";
-  version = "0.0.1";
-
-  src = fetchFromGitHub {
-    owner = "bt909";
-    repo = "imap-mailstat-exporter";
-    tag = "v${version}";
-    hash = "sha256-aR/94C9SI+FPs3zg3bpexmgGYrhxghyHwpXj25x0yuw=";
-  };
-
-  vendorHash = "sha256-M5Ho4CiO5DC6mWzenXEo2pu0WLHj5S8AV3oEFwD31Sw=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  meta = {
-    description = "Export Prometheus-style metrics about how many emails you have in your INBOX and in additional configured folders";
-    mainProgram = "imap-mailstat-exporter";
-    homepage = "https://github.com/bt909/imap-mailstat-exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ raboof ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c14c0b9e3b80..c0c3e357e29a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-imap-mailstat-exporter =
-    callPackage ../servers/monitoring/prometheus/imap-mailstat-exporter.nix
-      { };
   prometheus-influxdb-exporter =
     callPackage ../servers/monitoring/prometheus/influxdb-exporter.nix
       { };
