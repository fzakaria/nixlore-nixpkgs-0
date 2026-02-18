From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/68] prometheus-wireguard-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:47 +0000
Message-ID: <491874.patch.62d97a6d788e@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/62d97a6d788e351e42b9777ff00df855273ba621
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-wireguard-exporter/package.nix | 44 +++++++++++++++++++
 .../prometheus/wireguard-exporter.nix         | 44 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 44 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-wireguard-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/wireguard-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-wireguard-exporter/package.nix b/pkgs/by-name/pr/prometheus-wireguard-exporter/package.nix
new file mode 100644
index 000000000000..0a433fb020a7
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-wireguard-exporter/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  libiconv,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wireguard-exporter";
+  version = "3.6.6";
+
+  src = fetchFromGitHub {
+    owner = "MindFlavor";
+    repo = "prometheus_wireguard_exporter";
+    rev = version;
+    sha256 = "sha256-2e31ZuGJvpvu7L2Lb+n6bZWpC1JhETzEzSiNaxxsAtA=";
+  };
+
+  cargoHash = "sha256-PVjeCKGHiHo+OtjIxMZBBJ19Z3807R34Oyu/HYZO90U=";
+
+  postPatch = ''
+    # drop hardcoded linker names, fixing static build
+    rm .cargo/config.toml
+  '';
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) wireguard; };
+
+  meta = {
+    description = "Prometheus exporter for WireGuard, written in Rust";
+    homepage = "https://github.com/MindFlavor/prometheus_wireguard_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ma27
+      globin
+    ];
+    mainProgram = "prometheus_wireguard_exporter";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/wireguard-exporter.nix b/pkgs/servers/monitoring/prometheus/wireguard-exporter.nix
deleted file mode 100644
index 0a433fb020a7..000000000000
--- a/pkgs/servers/monitoring/prometheus/wireguard-exporter.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  lib,
-  libiconv,
-  nixosTests,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wireguard-exporter";
-  version = "3.6.6";
-
-  src = fetchFromGitHub {
-    owner = "MindFlavor";
-    repo = "prometheus_wireguard_exporter";
-    rev = version;
-    sha256 = "sha256-2e31ZuGJvpvu7L2Lb+n6bZWpC1JhETzEzSiNaxxsAtA=";
-  };
-
-  cargoHash = "sha256-PVjeCKGHiHo+OtjIxMZBBJ19Z3807R34Oyu/HYZO90U=";
-
-  postPatch = ''
-    # drop hardcoded linker names, fixing static build
-    rm .cargo/config.toml
-  '';
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) wireguard; };
-
-  meta = {
-    description = "Prometheus exporter for WireGuard, written in Rust";
-    homepage = "https://github.com/MindFlavor/prometheus_wireguard_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ma27
-      globin
-    ];
-    mainProgram = "prometheus_wireguard_exporter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c207ee3b8690..095f41562557 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,10 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-wireguard-exporter =
-    callPackage ../servers/monitoring/prometheus/wireguard-exporter.nix
-      {
-      };
   prometheus-zfs-exporter = callPackage ../servers/monitoring/prometheus/zfs-exporter.nix { };
   prometheus-xmpp-alerts = callPackage ../servers/monitoring/prometheus/xmpp-alerts.nix { };
 
