From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/68] prometheus-systemd-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:43 +0000
Message-ID: <491874.patch.5f4a2220a272@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/5f4a2220a272b98202bf406d041092156b074acd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-systemd-exporter/package.nix   | 40 +++++++++++++++++++
 .../prometheus/systemd-exporter.nix           | 40 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 40 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-systemd-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/systemd-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-systemd-exporter/package.nix b/pkgs/by-name/pr/prometheus-systemd-exporter/package.nix
new file mode 100644
index 000000000000..69e73407b3af
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-systemd-exporter/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "systemd_exporter";
+  version = "0.7.0";
+
+  vendorHash = "sha256-4hsQ1417jLNOAqGkfCkzrmEtYR4YLLW2j0CiJtPg6GI=";
+
+  src = fetchFromGitHub {
+    owner = "prometheus-community";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-wWXtAyQ48fsh/9BBo2tHXf4QS3Pbsmj6rha28TdBRWI=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=unknown"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+  ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) systemd; };
+
+  meta = {
+    description = "Exporter for systemd unit metrics";
+    mainProgram = "systemd_exporter";
+    homepage = "https://github.com/prometheus-community/systemd_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ chkno ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/systemd-exporter.nix b/pkgs/servers/monitoring/prometheus/systemd-exporter.nix
deleted file mode 100644
index 69e73407b3af..000000000000
--- a/pkgs/servers/monitoring/prometheus/systemd-exporter.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "systemd_exporter";
-  version = "0.7.0";
-
-  vendorHash = "sha256-4hsQ1417jLNOAqGkfCkzrmEtYR4YLLW2j0CiJtPg6GI=";
-
-  src = fetchFromGitHub {
-    owner = "prometheus-community";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-wWXtAyQ48fsh/9BBo2tHXf4QS3Pbsmj6rha28TdBRWI=";
-  };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/prometheus/common/version.Version=${version}"
-    "-X github.com/prometheus/common/version.Revision=unknown"
-    "-X github.com/prometheus/common/version.Branch=unknown"
-    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
-    "-X github.com/prometheus/common/version.BuildDate=unknown"
-  ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) systemd; };
-
-  meta = {
-    description = "Exporter for systemd unit metrics";
-    mainProgram = "systemd_exporter";
-    homepage = "https://github.com/prometheus-community/systemd_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ chkno ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d6273c39fd8..d9d9dec2282c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-systemd-exporter = callPackage ../servers/monitoring/prometheus/systemd-exporter.nix { };
   prometheus-unbound-exporter = callPackage ../servers/monitoring/prometheus/unbound-exporter.nix { };
   prometheus-v2ray-exporter = callPackage ../servers/monitoring/prometheus/v2ray-exporter.nix { };
   prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
