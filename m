From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/68] prometheus-zfs-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:48 +0000
Message-ID: <491874.patch.672a0481d02f@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/672a0481d02ff847cce033f25c403e0e1c66b47a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-zfs-exporter/package.nix    | 41 +++++++++++++++++++
 .../monitoring/prometheus/zfs-exporter.nix    | 41 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/zfs-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix b/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
new file mode 100644
index 000000000000..616f99920d25
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
@@ -0,0 +1,41 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "zfs_exporter";
+  version = "2.3.11";
+
+  src = fetchFromGitHub {
+    owner = "pdf";
+    repo = pname;
+    rev = "v" + version;
+    hash = "sha256-aFieYRF81NUOgfxwR8ifX0sInDH6iM+FXuv0Oe4nzBY=";
+  };
+
+  vendorHash = "sha256-8AUo6sfdKME5x89CvabMDxBOzq3f/+//du/+N+cvpWA=";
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
+  postInstall = ''
+    install -Dm444 -t $out/share/doc/${pname} *.md
+  '';
+
+  meta = {
+    description = "ZFS Exporter for the Prometheus monitoring system";
+    mainProgram = "zfs_exporter";
+    homepage = "https://github.com/pdf/zfs_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/zfs-exporter.nix b/pkgs/servers/monitoring/prometheus/zfs-exporter.nix
deleted file mode 100644
index 616f99920d25..000000000000
--- a/pkgs/servers/monitoring/prometheus/zfs-exporter.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  buildGoModule,
-  lib,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "zfs_exporter";
-  version = "2.3.11";
-
-  src = fetchFromGitHub {
-    owner = "pdf";
-    repo = pname;
-    rev = "v" + version;
-    hash = "sha256-aFieYRF81NUOgfxwR8ifX0sInDH6iM+FXuv0Oe4nzBY=";
-  };
-
-  vendorHash = "sha256-8AUo6sfdKME5x89CvabMDxBOzq3f/+//du/+N+cvpWA=";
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
-  postInstall = ''
-    install -Dm444 -t $out/share/doc/${pname} *.md
-  '';
-
-  meta = {
-    description = "ZFS Exporter for the Prometheus monitoring system";
-    mainProgram = "zfs_exporter";
-    homepage = "https://github.com/pdf/zfs_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 095f41562557..722b6db6800c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-zfs-exporter = callPackage ../servers/monitoring/prometheus/zfs-exporter.nix { };
   prometheus-xmpp-alerts = callPackage ../servers/monitoring/prometheus/xmpp-alerts.nix { };
 
   public-inbox = perlPackages.callPackage ../servers/mail/public-inbox { };
