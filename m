From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] prometheus-v2ray-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:45 +0000
Message-ID: <491874.patch.35d78db75c79@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/35d78db75c7948b1c9e0a0b43be6f47f9d119147
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-v2ray-exporter/package.nix  | 27 +++++++++++++++++++
 .../monitoring/prometheus/v2ray-exporter.nix  | 27 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-v2ray-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/v2ray-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-v2ray-exporter/package.nix b/pkgs/by-name/pr/prometheus-v2ray-exporter/package.nix
new file mode 100644
index 000000000000..f10136cb971c
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-v2ray-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "v2ray-exporter";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "wi1dcard";
+    repo = "v2ray-exporter";
+    rev = "v${version}";
+    sha256 = "12mzng3cw24fyyh8zjfi26gh853k5blzg3zbxcccnv5lryh2r0yi";
+  };
+
+  vendorHash = "sha256-+jrD+QatTrMaAdbxy5mpCm8lF37XDIy1GFyEiUibA2k=";
+
+  meta = {
+    description = "Prometheus exporter for V2Ray daemon";
+    mainProgram = "v2ray-exporter";
+    homepage = "https://github.com/wi1dcard/v2ray-exporter";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix b/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix
deleted file mode 100644
index f10136cb971c..000000000000
--- a/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "v2ray-exporter";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "wi1dcard";
-    repo = "v2ray-exporter";
-    rev = "v${version}";
-    sha256 = "12mzng3cw24fyyh8zjfi26gh853k5blzg3zbxcccnv5lryh2r0yi";
-  };
-
-  vendorHash = "sha256-+jrD+QatTrMaAdbxy5mpCm8lF37XDIy1GFyEiUibA2k=";
-
-  meta = {
-    description = "Prometheus exporter for V2Ray daemon";
-    mainProgram = "v2ray-exporter";
-    homepage = "https://github.com/wi1dcard/v2ray-exporter";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc0d5c95a515..5d21d92b4c09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-v2ray-exporter = callPackage ../servers/monitoring/prometheus/v2ray-exporter.nix { };
   prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
   prometheus-wireguard-exporter =
     callPackage ../servers/monitoring/prometheus/wireguard-exporter.nix
