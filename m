From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/68] prometheus-nats-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:19 +0000
Message-ID: <491874.patch.79998637bb8c@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/79998637bb8c503dca785ca4b4b576cb6ecae5f1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-nats-exporter/package.nix   | 49 +++++++++++++++++++
 .../monitoring/prometheus/nats-exporter.nix   | 49 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-nats-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/nats-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-nats-exporter/package.nix b/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
new file mode 100644
index 000000000000..d680f70117af
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  prometheus-nats-exporter,
+}:
+
+buildGoModule rec {
+  pname = "prometheus-nats-exporter";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "nats-io";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-siucc55qi1SS2R07xgxh25CWYjxncUqvzxo0XoIPyOo=";
+  };
+
+  vendorHash = "sha256-vRUPLKxwVTt3t8UpsSH4yMCIShpYhYI6j7AEmlyOADs=";
+
+  preCheck = ''
+    # Fix `insecure algorithm SHA1-RSA` problem
+    export GODEBUG=x509sha1=1;
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      prometheus-nats-exporter-version = testers.testVersion {
+        package = prometheus-nats-exporter;
+      };
+    };
+  };
+
+  meta = {
+    description = "Exporter for NATS metrics";
+    homepage = "https://github.com/nats-io/prometheus-nats-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bbigras ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/nats-exporter.nix b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
deleted file mode 100644
index d680f70117af..000000000000
--- a/pkgs/servers/monitoring/prometheus/nats-exporter.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  gitUpdater,
-  testers,
-  prometheus-nats-exporter,
-}:
-
-buildGoModule rec {
-  pname = "prometheus-nats-exporter";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "nats-io";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-siucc55qi1SS2R07xgxh25CWYjxncUqvzxo0XoIPyOo=";
-  };
-
-  vendorHash = "sha256-vRUPLKxwVTt3t8UpsSH4yMCIShpYhYI6j7AEmlyOADs=";
-
-  preCheck = ''
-    # Fix `insecure algorithm SHA1-RSA` problem
-    export GODEBUG=x509sha1=1;
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  passthru = {
-    updateScript = gitUpdater { rev-prefix = "v"; };
-    tests = {
-      prometheus-nats-exporter-version = testers.testVersion {
-        package = prometheus-nats-exporter;
-      };
-    };
-  };
-
-  meta = {
-    description = "Exporter for NATS metrics";
-    homepage = "https://github.com/nats-io/prometheus-nats-exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bbigras ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe54f68da989..ddcb199659d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-nats-exporter = callPackage ../servers/monitoring/prometheus/nats-exporter.nix { };
   prometheus-nextcloud-exporter =
     callPackage ../servers/monitoring/prometheus/nextcloud-exporter.nix
       { };
