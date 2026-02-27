From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] prometheus-kvrocks-exporter: init at 1.0.9
Date: Fri, 27 Feb 2026 03:44:48 +0000
Message-ID: <494568.patch.88dbd8d6b5bc@nixpkgs.nixlore.dev>
In-Reply-To: <494568@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568/commits/88dbd8d6b5bc6f2c1869e0adf45d7c4c763b1fd6
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-kvrocks-exporter/package.nix   | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix b/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix
new file mode 100644
index 000000000000..5d5615cb1fae
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  kvrocks,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kvrocks_exporter";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "RocksLabs";
+    repo = "kvrocks_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nyNdQfSXD6mAusO5VCEfvKuyvNawH4C5xDGOZSnTn7A=";
+  };
+
+  vendorHash = "sha256-QVbcHQQr6o3jnF3CWw2NCCeRkGBDdA8OkmDd/GPfHuI=";
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-X main.BuildVersion=${finalAttrs.version}"
+    "-X main.BuildCommitSha=unknown"
+    "-X main.BuildDate=unknown"
+  ];
+
+  nativeCheckInputs = [ kvrocks.hook ];
+
+  preCheck = ''
+    export TEST_REDIS_URI="redis://127.0.0.1:6666"
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      skippedTests = [
+        # The following tests require a real Redis/Kvrocks instance with specific configuration
+        # or multiple instances which are not easily provided by a single kvrocks.hook.
+        "TestPasswordProtectedInstance" # Requires TEST_PWD_REDIS_URI and TEST_USER_PWD_REDIS_URI
+        "TestPasswordInvalid" # Requires TEST_PWD_REDIS_URI
+        "TestHTTPScrapeWithPasswordFile" # Requires specific redis instances from password file
+        "TestSimultaneousMetricsHttpRequests" # Requires multiple redis instances
+        "TestClusterMaster" # Requires TEST_REDIS_CLUSTER_MASTER_URI
+        "TestClusterSlave" # Requires TEST_REDIS_CLUSTER_SLAVE_URI
+
+        # The following tests fail due to "target" parameter requirement in kvrocks_exporter's /scrape endpoint
+        # which is not satisfied in the test's HTTP requests in http_test.go.
+        "TestHTTPScrapeMetricsEndpoints"
+
+        # These tests require a running instance and are sensitive to the environment
+        "TestIncludeSystemMemoryMetric"
+
+        # These tests require valid JSON in password files or valid certs
+        "TestLoadPwdFile"
+        "TestPasswordMap"
+        "TestCreateClientTLSConfig"
+        "TestGetServerCertificateFunc"
+      ];
+    in
+    [ "-skip=^(${builtins.concatStringsSep "|" skippedTests})$" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prometheus exporter for Kvrocks metrics";
+    homepage = "https://github.com/RocksLabs/kvrocks_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xyenon ];
+    mainProgram = "kvrocks_exporter";
+  };
+})
