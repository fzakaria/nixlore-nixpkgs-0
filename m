From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/68] prometheus-fritzbox-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:59 +0000
Message-ID: <491874.patch.8b333ce572da@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/8b333ce572dab0e3146bf0bc58c63534f16fea2e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-fritzbox-exporter/package.nix  | 36 +++++++++++++++++++
 .../prometheus/fritzbox-exporter.nix          | 36 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 36 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/fritzbox-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
new file mode 100644
index 000000000000..bac06e822e67
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule {
+  pname = "fritzbox-exporter";
+  version = "unstable-2021-04-13";
+
+  src = fetchFromGitHub {
+    rev = "fd36539bd7db191b3734e17934b5f1e78e4e9829";
+    owner = "mxschmitt";
+    repo = "fritzbox_exporter";
+    hash = "sha256-NtxgOGoFZjvNCn+alZF9Ngen4Z0nllR/NTgY5ixrL3E=";
+  };
+
+  vendorHash = "sha256-VhQAEVxRJjIzFP67LUKhfGxdUbTQB7UCK8/JKwpoy0w=";
+
+  subPackages = [ "cmd/exporter" ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) fritzbox; };
+
+  meta = {
+    description = "Prometheus Exporter for FRITZ!Box (TR64 and UPnP)";
+    mainProgram = "exporter";
+    homepage = "https://github.com/mxschmitt/fritzbox_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      bachp
+      flokli
+      sbruder
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/fritzbox-exporter.nix b/pkgs/servers/monitoring/prometheus/fritzbox-exporter.nix
deleted file mode 100644
index bac06e822e67..000000000000
--- a/pkgs/servers/monitoring/prometheus/fritzbox-exporter.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule {
-  pname = "fritzbox-exporter";
-  version = "unstable-2021-04-13";
-
-  src = fetchFromGitHub {
-    rev = "fd36539bd7db191b3734e17934b5f1e78e4e9829";
-    owner = "mxschmitt";
-    repo = "fritzbox_exporter";
-    hash = "sha256-NtxgOGoFZjvNCn+alZF9Ngen4Z0nllR/NTgY5ixrL3E=";
-  };
-
-  vendorHash = "sha256-VhQAEVxRJjIzFP67LUKhfGxdUbTQB7UCK8/JKwpoy0w=";
-
-  subPackages = [ "cmd/exporter" ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) fritzbox; };
-
-  meta = {
-    description = "Prometheus Exporter for FRITZ!Box (TR64 and UPnP)";
-    mainProgram = "exporter";
-    homepage = "https://github.com/mxschmitt/fritzbox_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      bachp
-      flokli
-      sbruder
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1f0c4384262..e5af2f3b9d58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-fritzbox-exporter =
-    callPackage ../servers/monitoring/prometheus/fritzbox-exporter.nix
-      { };
   prometheus-gitlab-ci-pipelines-exporter =
     callPackage ../servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
       { };
