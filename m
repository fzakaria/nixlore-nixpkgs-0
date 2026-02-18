From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/68] prometheus-aws-s3-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:39:47 +0000
Message-ID: <491874.patch.fb9f2b601f22@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/fb9f2b601f22aff4e0dbe43b9b3aa19a7307d3e1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-aws-s3-exporter/package.nix | 32 +++++++++++++++++++
 .../monitoring/prometheus/aws-s3-exporter.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 32 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-aws-s3-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-aws-s3-exporter/package.nix b/pkgs/by-name/pr/prometheus-aws-s3-exporter/package.nix
new file mode 100644
index 000000000000..dab85987e9a1
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-aws-s3-exporter/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "aws-s3-exporter";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "ribbybibby";
+    repo = "s3_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-dYkMCCAIlFDFOFUNJd4NvtAeJDTsHeJoH90b5pSGlQE=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Exports Prometheus metrics about S3 buckets and objects";
+    mainProgram = "s3_exporter";
+    homepage = "https://github.com/ribbybibby/s3_exporter";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.mmahut ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix b/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
deleted file mode 100644
index dab85987e9a1..000000000000
--- a/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "aws-s3-exporter";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "ribbybibby";
-    repo = "s3_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-dYkMCCAIlFDFOFUNJd4NvtAeJDTsHeJoH90b5pSGlQE=";
-  };
-
-  vendorHash = null;
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Exports Prometheus metrics about S3 buckets and objects";
-    mainProgram = "s3_exporter";
-    homepage = "https://github.com/ribbybibby/s3_exporter";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.mmahut ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca061863626a..ea2c557b8b17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-aws-s3-exporter = callPackage ../servers/monitoring/prometheus/aws-s3-exporter.nix { };
   prometheus-bind-exporter = callPackage ../servers/monitoring/prometheus/bind-exporter.nix { };
   prometheus-bird-exporter = callPackage ../servers/monitoring/prometheus/bird-exporter.nix { };
   prometheus-bitcoin-exporter = callPackage ../servers/monitoring/prometheus/bitcoin-exporter.nix { };
