From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/68] prometheus-cloudflare-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:52 +0000
Message-ID: <491874.patch.3338a7356b03@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/3338a7356b036846eb7b85dcf6cffa9bdf696667
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../package.nix                               | 38 +++++++++++++++++++
 .../prometheus/cloudflare-exporter.nix        | 38 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 38 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix b/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix
new file mode 100644
index 000000000000..bc2ff882794b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix
@@ -0,0 +1,38 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "cloudflare-exporter";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "lablabs";
+    repo = pname;
+    tag = "cloudflare-exporter-${version}";
+    sha256 = "sha256-rfnAGBuY6HoWzZkYp9u+Ee3xhWb6Se2RkkSIWBvjUYY=";
+  };
+
+  vendorHash = "sha256-v8qw4Cofw0vOrEg5oo9YtRabXMrjpQ+tI4l+A43JllA=";
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "cloudflare-exporter-(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Prometheus Cloudflare Exporter";
+    mainProgram = "cloudflare-exporter";
+    homepage = "https://github.com/lablabs/cloudflare-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bbigras ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix b/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix
deleted file mode 100644
index bc2ff882794b..000000000000
--- a/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-}:
-
-buildGoModule rec {
-  pname = "cloudflare-exporter";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "lablabs";
-    repo = pname;
-    tag = "cloudflare-exporter-${version}";
-    sha256 = "sha256-rfnAGBuY6HoWzZkYp9u+Ee3xhWb6Se2RkkSIWBvjUYY=";
-  };
-
-  vendorHash = "sha256-v8qw4Cofw0vOrEg5oo9YtRabXMrjpQ+tI4l+A43JllA=";
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "cloudflare-exporter-(.*)"
-      ];
-    };
-  };
-
-  meta = {
-    description = "Prometheus Cloudflare Exporter";
-    mainProgram = "cloudflare-exporter";
-    homepage = "https://github.com/lablabs/cloudflare-exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bbigras ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae1184dae364..245df4fa4a49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-cloudflare-exporter =
-    callPackage ../servers/monitoring/prometheus/cloudflare-exporter.nix
-      { };
   prometheus-collectd-exporter =
     callPackage ../servers/monitoring/prometheus/collectd-exporter.nix
       { };
