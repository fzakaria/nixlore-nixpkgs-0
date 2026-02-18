From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/68] prometheus-keylight-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:12 +0000
Message-ID: <491874.patch.5a3498f07ab9@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/5a3498f07ab99e02df8a26562997ef63c36f3932
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-keylight-exporter/package.nix  | 30 +++++++++++++++++++
 .../prometheus/keylight-exporter.nix          | 30 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 30 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-keylight-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/keylight-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix b/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix
new file mode 100644
index 000000000000..fbc58de70143
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "keylight-exporter";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "mdlayher";
+    repo = "keylight_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-yI1mmEb5SP2lbP37CpPxYITJL/nvd/mIwxB0RIQRe4I=";
+  };
+
+  vendorHash = "sha256-0QSsGgokErRNIHQIjZQn5t1dvc306uZck8uLSgjcrck=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) keylight; };
+
+  meta = {
+    homepage = "https://github.com/mdlayher/keylight_exporter";
+    description = "Prometheus exporter for Elgato Key Light devices";
+    mainProgram = "keylight_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mdlayher ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/keylight-exporter.nix b/pkgs/servers/monitoring/prometheus/keylight-exporter.nix
deleted file mode 100644
index fbc58de70143..000000000000
--- a/pkgs/servers/monitoring/prometheus/keylight-exporter.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "keylight-exporter";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "mdlayher";
-    repo = "keylight_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-yI1mmEb5SP2lbP37CpPxYITJL/nvd/mIwxB0RIQRe4I=";
-  };
-
-  vendorHash = "sha256-0QSsGgokErRNIHQIjZQn5t1dvc306uZck8uLSgjcrck=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) keylight; };
-
-  meta = {
-    homepage = "https://github.com/mdlayher/keylight_exporter";
-    description = "Prometheus exporter for Elgato Key Light devices";
-    mainProgram = "keylight_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mdlayher ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e4f61266916..0bf240a0b8c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-keylight-exporter =
-    callPackage ../servers/monitoring/prometheus/keylight-exporter.nix
-      { };
   prometheus-knot-exporter = callPackage ../servers/monitoring/prometheus/knot-exporter.nix { };
   prometheus-lnd-exporter = callPackage ../servers/monitoring/prometheus/lnd-exporter.nix { };
   prometheus-mail-exporter = callPackage ../servers/monitoring/prometheus/mail-exporter.nix { };
