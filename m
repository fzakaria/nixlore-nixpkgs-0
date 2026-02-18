From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/68] prometheus-redis-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:32 +0000
Message-ID: <491874.patch.1e862fd918df@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/1e862fd918df743709231ade767ebbe642d3d798
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-redis-exporter/package.nix  | 69 +++++++++++++++++++
 .../monitoring/prometheus/redis-exporter.nix  | 69 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 69 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-redis-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/redis-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-redis-exporter/package.nix b/pkgs/by-name/pr/prometheus-redis-exporter/package.nix
new file mode 100644
index 000000000000..927dffaeba4b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-redis-exporter/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+
+  # Test dependencies
+  redisTestHook,
+}:
+
+buildGoModule rec {
+  pname = "redis_exporter";
+  version = "1.81.0";
+
+  src = fetchFromGitHub {
+    owner = "oliver006";
+    repo = "redis_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-liczKP4WlG2jGaKGJGoRSi6JKQ0Z6b8RENQHivaTXfY=";
+  };
+
+  vendorHash = "sha256-+Adb5fXQSNccVKWtJsLiyPShCdv600vrca0UAOuThyA=";
+
+  ldflags = [
+    "-X main.BuildVersion=${version}"
+    "-X main.BuildCommitSha=unknown"
+    "-X main.BuildDate=unknown"
+  ];
+
+  nativeCheckInputs = [
+    redisTestHook
+  ];
+
+  preCheck = ''
+    export TEST_REDIS_URI="redis://localhost:6379"
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestLatencySpike" # timing-sensitive
+
+        # The following tests require ad-hoc generated TLS certificates in the source dir.
+        # This is not possible in the read-only Nix store.
+        "TestCreateClientTLSConfig"
+        "TestValkeyTLSScheme"
+        "TestCreateServerTLSConfig"
+        "TestGetServerCertificateFunc"
+        "TestGetConfigForClientFunc"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) redis; };
+
+  meta = {
+    description = "Prometheus exporter for Redis metrics";
+    mainProgram = "redis_exporter";
+    homepage = "https://github.com/oliver006/redis_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      eskytthe
+      srhb
+      ma27
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/redis-exporter.nix b/pkgs/servers/monitoring/prometheus/redis-exporter.nix
deleted file mode 100644
index 927dffaeba4b..000000000000
--- a/pkgs/servers/monitoring/prometheus/redis-exporter.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-
-  # Test dependencies
-  redisTestHook,
-}:
-
-buildGoModule rec {
-  pname = "redis_exporter";
-  version = "1.81.0";
-
-  src = fetchFromGitHub {
-    owner = "oliver006";
-    repo = "redis_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-liczKP4WlG2jGaKGJGoRSi6JKQ0Z6b8RENQHivaTXfY=";
-  };
-
-  vendorHash = "sha256-+Adb5fXQSNccVKWtJsLiyPShCdv600vrca0UAOuThyA=";
-
-  ldflags = [
-    "-X main.BuildVersion=${version}"
-    "-X main.BuildCommitSha=unknown"
-    "-X main.BuildDate=unknown"
-  ];
-
-  nativeCheckInputs = [
-    redisTestHook
-  ];
-
-  preCheck = ''
-    export TEST_REDIS_URI="redis://localhost:6379"
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  checkFlags =
-    let
-      skippedTests = [
-        "TestLatencySpike" # timing-sensitive
-
-        # The following tests require ad-hoc generated TLS certificates in the source dir.
-        # This is not possible in the read-only Nix store.
-        "TestCreateClientTLSConfig"
-        "TestValkeyTLSScheme"
-        "TestCreateServerTLSConfig"
-        "TestGetServerCertificateFunc"
-        "TestGetConfigForClientFunc"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) redis; };
-
-  meta = {
-    description = "Prometheus exporter for Redis metrics";
-    mainProgram = "redis_exporter";
-    homepage = "https://github.com/oliver006/redis_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      eskytthe
-      srhb
-      ma27
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33a37f4e8db1..c3d568fbcfec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
   prometheus-rabbitmq-exporter =
     callPackage ../servers/monitoring/prometheus/rabbitmq-exporter.nix
       { };
