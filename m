From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/68] prometheus-dnsmasq-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:55 +0000
Message-ID: <491874.patch.b7d4094dd16c@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/b7d4094dd16cc19e87866c203f2b430eac5a5e5a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-dnsmasq-exporter/package.nix   | 38 +++++++++++++++++++
 .../prometheus/dnsmasq-exporter.nix           | 38 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 38 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix
new file mode 100644
index 000000000000..5645b717742b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "dnsmasq_exporter";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "dnsmasq_exporter";
+    rev = "v${version}";
+    hash = "sha256-2sOOJWEEseWwozIyZ7oes400rBjlxIrOOtkP3rSNFXo=";
+  };
+
+  vendorHash = "sha256-oD68TCNJKwjY3iwE/pUosMIMGOhsWj9cHC/+hq3xxI4=";
+
+  doCheck = false;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) dnsmasq; };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Dnsmasq exporter for Prometheus";
+    mainProgram = "dnsmasq_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      globin
+    ];
+    # Broken on darwin for Go toolchain > 1.22, with error:
+    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix b/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
deleted file mode 100644
index 5645b717742b..000000000000
--- a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-  stdenv,
-}:
-
-buildGoModule rec {
-  pname = "dnsmasq_exporter";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "dnsmasq_exporter";
-    rev = "v${version}";
-    hash = "sha256-2sOOJWEEseWwozIyZ7oes400rBjlxIrOOtkP3rSNFXo=";
-  };
-
-  vendorHash = "sha256-oD68TCNJKwjY3iwE/pUosMIMGOhsWj9cHC/+hq3xxI4=";
-
-  doCheck = false;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) dnsmasq; };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Dnsmasq exporter for Prometheus";
-    mainProgram = "dnsmasq_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      globin
-    ];
-    # Broken on darwin for Go toolchain > 1.22, with error:
-    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d5b7e6a8138..985136d9a122 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-dnsmasq-exporter = callPackage ../servers/monitoring/prometheus/dnsmasq-exporter.nix { };
   prometheus-domain-exporter = callPackage ../servers/monitoring/prometheus/domain-exporter.nix { };
   prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
   prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
