From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/68] kthxbye: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:50 +0000
Message-ID: <491874.patch.4e4f1f2b7258@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/4e4f1f2b7258db381894f245a20ca4ff3467f319
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/kt/kthxbye/package.nix           | 41 +++++++++++++++++++
 .../servers/monitoring/prometheus/kthxbye.nix | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/kt/kthxbye/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/kthxbye.nix

diff --git a/pkgs/by-name/kt/kthxbye/package.nix b/pkgs/by-name/kt/kthxbye/package.nix
new file mode 100644
index 000000000000..8fedfcd1916a
--- /dev/null
+++ b/pkgs/by-name/kt/kthxbye/package.nix
@@ -0,0 +1,41 @@
+{
+  pkgs,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "kthxbye";
+  version = "0.16";
+
+  src = fetchFromGitHub {
+    owner = "prymitive";
+    repo = "kthxbye";
+    rev = "v${version}";
+    hash = "sha256-B6AgD79q0kA67iC9pIfv8PH8xejx2srpRccdds1GsZo=";
+  };
+
+  vendorHash = "sha256-BS9+2w18tvrgmPzRMP0XyUlyPAR9AJMLXUd3GYEJr8E=";
+
+  buildPhase = ''
+    make -j$NIX_BUILD_CORES
+  '';
+
+  installPhase = ''
+    install -Dm755 ./kthxbye -t $out/bin
+  '';
+
+  passthru.tests = {
+    kthxbye = nixosTests.kthxbye;
+  };
+
+  meta = {
+    description = "Prometheus Alertmanager alert acknowledgement management daemon";
+    mainProgram = "kthxbye";
+    homepage = "https://github.com/prymitive/kthxbye";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nukaduka ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/kthxbye.nix b/pkgs/servers/monitoring/prometheus/kthxbye.nix
deleted file mode 100644
index 8fedfcd1916a..000000000000
--- a/pkgs/servers/monitoring/prometheus/kthxbye.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  pkgs,
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "kthxbye";
-  version = "0.16";
-
-  src = fetchFromGitHub {
-    owner = "prymitive";
-    repo = "kthxbye";
-    rev = "v${version}";
-    hash = "sha256-B6AgD79q0kA67iC9pIfv8PH8xejx2srpRccdds1GsZo=";
-  };
-
-  vendorHash = "sha256-BS9+2w18tvrgmPzRMP0XyUlyPAR9AJMLXUd3GYEJr8E=";
-
-  buildPhase = ''
-    make -j$NIX_BUILD_CORES
-  '';
-
-  installPhase = ''
-    install -Dm755 ./kthxbye -t $out/bin
-  '';
-
-  passthru.tests = {
-    kthxbye = nixosTests.kthxbye;
-  };
-
-  meta = {
-    description = "Prometheus Alertmanager alert acknowledgement management daemon";
-    mainProgram = "kthxbye";
-    homepage = "https://github.com/prymitive/kthxbye";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nukaduka ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c75be80918b5..abc6b0c74336 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10094,8 +10094,6 @@ with pkgs;
     callPackage ../applications/networking/cluster/kubectl-view-allocations
       { };
 
-  kthxbye = callPackage ../servers/monitoring/prometheus/kthxbye.nix { };
-
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
