From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/68] prometheus-junos-czerwonk-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:10 +0000
Message-ID: <491874.patch.39b2656511bc@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/39b2656511bc07094fbc752e87cef2743c95ab21
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../package.nix                               | 27 +++++++++++++++++++
 .../prometheus/junos-czerwonk-exporter.nix    | 27 -------------------
 pkgs/top-level/all-packages.nix               |  3 ---
 3 files changed, 27 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-junos-czerwonk-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/junos-czerwonk-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-junos-czerwonk-exporter/package.nix b/pkgs/by-name/pr/prometheus-junos-czerwonk-exporter/package.nix
new file mode 100644
index 000000000000..b49331dd7ecd
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-junos-czerwonk-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "junos-czerwonk-exporter";
+  version = "0.14.4";
+
+  src = fetchFromGitHub {
+    owner = "czerwonk";
+    repo = "junos_exporter";
+    rev = version;
+    sha256 = "sha256-RCh81CHdFjJ6R/3wMons4v/xO+kvNa9ohnlWVGSkiyU=";
+  };
+
+  vendorHash = "sha256-zD5QkpyeqrmX0zGgdQg9yQQrX/+0Xz+Q04IzpO+Qc5Q=";
+
+  meta = {
+    description = "Exporter for metrics from devices running JunOS";
+    mainProgram = "junos_exporter";
+    homepage = "https://github.com/czerwonk/junos_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johannwagner ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/junos-czerwonk-exporter.nix b/pkgs/servers/monitoring/prometheus/junos-czerwonk-exporter.nix
deleted file mode 100644
index b49331dd7ecd..000000000000
--- a/pkgs/servers/monitoring/prometheus/junos-czerwonk-exporter.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "junos-czerwonk-exporter";
-  version = "0.14.4";
-
-  src = fetchFromGitHub {
-    owner = "czerwonk";
-    repo = "junos_exporter";
-    rev = version;
-    sha256 = "sha256-RCh81CHdFjJ6R/3wMons4v/xO+kvNa9ohnlWVGSkiyU=";
-  };
-
-  vendorHash = "sha256-zD5QkpyeqrmX0zGgdQg9yQQrX/+0Xz+Q04IzpO+Qc5Q=";
-
-  meta = {
-    description = "Exporter for metrics from devices running JunOS";
-    mainProgram = "junos_exporter";
-    homepage = "https://github.com/czerwonk/junos_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ johannwagner ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d168446240a7..561b5a39b5dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-junos-czerwonk-exporter =
-    callPackage ../servers/monitoring/prometheus/junos-czerwonk-exporter.nix
-      { };
   prometheus-kea-exporter = callPackage ../servers/monitoring/prometheus/kea-exporter.nix { };
   prometheus-keylight-exporter =
     callPackage ../servers/monitoring/prometheus/keylight-exporter.nix
