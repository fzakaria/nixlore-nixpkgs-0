From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/68] prometheus-statsd-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:41 +0000
Message-ID: <491874.patch.ae2b682f4f03@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/ae2b682f4f0385b3ec3db355a5950f16b47db104
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-statsd-exporter/package.nix | 45 +++++++++++++++++++
 .../monitoring/prometheus/statsd-exporter.nix | 45 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 45 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-statsd-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/statsd-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix b/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix
new file mode 100644
index 000000000000..856c674bdfbf
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-statsd-exporter/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "statsd_exporter";
+  version = "0.28.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "statsd_exporter";
+    rev = "v${version}";
+    hash = "sha256-h58yD+jmvUCvYsJqNcBSR1f+5YgDyMbLDd3I0HW9/kA=";
+  };
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=unknown"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+    ];
+
+  vendorHash = "sha256-QKDvoctvvdijQ+ZlClqTyJZfDzqAIikAwOQds9+NQIc=";
+
+  meta = {
+    description = "Receives StatsD-style metrics and exports them to Prometheus";
+    mainProgram = "statsd_exporter";
+    homepage = "https://github.com/prometheus/statsd_exporter";
+    changelog = "https://github.com/prometheus/statsd_exporter/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      benley
+      ivan
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/statsd-exporter.nix b/pkgs/servers/monitoring/prometheus/statsd-exporter.nix
deleted file mode 100644
index 856c674bdfbf..000000000000
--- a/pkgs/servers/monitoring/prometheus/statsd-exporter.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "statsd_exporter";
-  version = "0.28.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "statsd_exporter";
-    rev = "v${version}";
-    hash = "sha256-h58yD+jmvUCvYsJqNcBSR1f+5YgDyMbLDd3I0HW9/kA=";
-  };
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Revision=unknown"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-    ];
-
-  vendorHash = "sha256-QKDvoctvvdijQ+ZlClqTyJZfDzqAIikAwOQds9+NQIc=";
-
-  meta = {
-    description = "Receives StatsD-style metrics and exports them to Prometheus";
-    mainProgram = "statsd_exporter";
-    homepage = "https://github.com/prometheus/statsd_exporter";
-    changelog = "https://github.com/prometheus/statsd_exporter/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      benley
-      ivan
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d12e89e8ca9..06e6d4ceed62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-statsd-exporter = callPackage ../servers/monitoring/prometheus/statsd-exporter.nix { };
   prometheus-sql-exporter = callPackage ../servers/monitoring/prometheus/sql-exporter.nix { };
   prometheus-systemd-exporter = callPackage ../servers/monitoring/prometheus/systemd-exporter.nix { };
   prometheus-unbound-exporter = callPackage ../servers/monitoring/prometheus/unbound-exporter.nix { };
