From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/68] prometheus-gitlab-ci-pipelines-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:00 +0000
Message-ID: <491874.patch.2f66bdb06eba@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/2f66bdb06eba538991e652129a2604dc19169c2c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../package.nix                               | 37 +++++++++++++++++++
 .../gitlab-ci-pipelines-exporter.nix          | 37 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 37 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-gitlab-ci-pipelines-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-gitlab-ci-pipelines-exporter/package.nix b/pkgs/by-name/pr/prometheus-gitlab-ci-pipelines-exporter/package.nix
new file mode 100644
index 000000000000..65edab7dd9d3
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-gitlab-ci-pipelines-exporter/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gitlab-ci-pipelines-exporter";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "mvisonneau";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-r/6tRecbLN9bX2+HYyk4tT0uNiAqtZwMoMMQUJ7niJI=";
+  };
+
+  subPackages = [ "cmd/${pname}" ];
+
+  ldflags = [
+    "-X main.version=v${version}"
+  ];
+
+  vendorHash = "sha256-k1yqPVaCRtU9qpCSBR4Mo4n+9cOCT9xyRI1Ian9rNOk=";
+  doCheck = true;
+
+  meta = {
+    description = "Prometheus / OpenMetrics exporter for GitLab CI pipelines insights";
+    mainProgram = "gitlab-ci-pipelines-exporter";
+    homepage = "https://github.com/mvisonneau/gitlab-ci-pipelines-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      mmahut
+      mvisonneau
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix b/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
deleted file mode 100644
index 65edab7dd9d3..000000000000
--- a/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "gitlab-ci-pipelines-exporter";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "mvisonneau";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-r/6tRecbLN9bX2+HYyk4tT0uNiAqtZwMoMMQUJ7niJI=";
-  };
-
-  subPackages = [ "cmd/${pname}" ];
-
-  ldflags = [
-    "-X main.version=v${version}"
-  ];
-
-  vendorHash = "sha256-k1yqPVaCRtU9qpCSBR4Mo4n+9cOCT9xyRI1Ian9rNOk=";
-  doCheck = true;
-
-  meta = {
-    description = "Prometheus / OpenMetrics exporter for GitLab CI pipelines insights";
-    mainProgram = "gitlab-ci-pipelines-exporter";
-    homepage = "https://github.com/mvisonneau/gitlab-ci-pipelines-exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      mmahut
-      mvisonneau
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5af2f3b9d58..2b7da85693f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,9 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-gitlab-ci-pipelines-exporter =
-    callPackage ../servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
-      { };
   prometheus-graphite-exporter =
     callPackage ../servers/monitoring/prometheus/graphite-exporter.nix
       { };
