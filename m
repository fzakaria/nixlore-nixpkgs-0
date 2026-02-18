From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/68] prometheus-nextcloud-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:20 +0000
Message-ID: <491874.patch.a1d2d78d1650@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/a1d2d78d1650758cf2d7d20a5f841cde210c7d34
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-nextcloud-exporter/package.nix | 30 +++++++++++++++++++
 .../prometheus/nextcloud-exporter.nix         | 30 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 30 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/nextcloud-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
new file mode 100644
index 000000000000..856a881ac8b1
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "prometheus-nextcloud-exporter";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "xperimental";
+    repo = "nextcloud-exporter";
+    rev = "v${version}";
+    sha256 = "sha256-S8r9WXWKneik+r6gdwWdDOWXpNkqr9aVem76Jmdligg=";
+  };
+
+  vendorHash = "sha256-isT/ntUnixB76WxnMm/5TUd9JeaCy7vkCwVtkc95o2M=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) nextcloud; };
+
+  meta = {
+    description = "Prometheus exporter for Nextcloud servers";
+    homepage = "https://github.com/xperimental/nextcloud-exporter";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "nextcloud-exporter";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/nextcloud-exporter.nix b/pkgs/servers/monitoring/prometheus/nextcloud-exporter.nix
deleted file mode 100644
index 856a881ac8b1..000000000000
--- a/pkgs/servers/monitoring/prometheus/nextcloud-exporter.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "prometheus-nextcloud-exporter";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "xperimental";
-    repo = "nextcloud-exporter";
-    rev = "v${version}";
-    sha256 = "sha256-S8r9WXWKneik+r6gdwWdDOWXpNkqr9aVem76Jmdligg=";
-  };
-
-  vendorHash = "sha256-isT/ntUnixB76WxnMm/5TUd9JeaCy7vkCwVtkc95o2M=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) nextcloud; };
-
-  meta = {
-    description = "Prometheus exporter for Nextcloud servers";
-    homepage = "https://github.com/xperimental/nextcloud-exporter";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "nextcloud-exporter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddcb199659d7..fa44ba210fe2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-nextcloud-exporter =
-    callPackage ../servers/monitoring/prometheus/nextcloud-exporter.nix
-      { };
   prometheus-nginx-exporter = callPackage ../servers/monitoring/prometheus/nginx-exporter.nix { };
   prometheus-nginxlog-exporter =
     callPackage ../servers/monitoring/prometheus/nginxlog-exporter.nix
