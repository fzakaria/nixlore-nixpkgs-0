From: "gesperon" <gesperon@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.keeper-pam-webrtc-rs: init at 1.1.7
Date: Mon, 10 Nov 2025 16:17:54 +0000
Message-ID: <460391.patch.9bfc338caec1@nixpkgs.nixlore.dev>
In-Reply-To: <460391@nixpkgs.nixlore.dev>
References: <460391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460391/commits/9bfc338caec19ed098f10fa37a2588ff839fc4c1
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../keeper-pam-webrtc-rs/default.nix          | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix

diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
new file mode 100644
index 000000000000..d062863d8f5f
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  pytest,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "keeper-pam-webrtc-rs";
+  version = "1.1.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = builtins.replaceStrings [ "-" ] [ "_" ] pname;
+    inherit version;
+    hash = "sha256-6RnqIZx+p7a+4Dv549n4BBVJANzFfBGmDk07/Fi+ssU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-sdkkWJjrVDtstMnjX2VpcU46S8bHiK6eSh16dslpBUE=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  patchPhase = ''
+    # If missing README.md: Failed to read readme specified in pyproject.toml, which should be at /build/keeper_pam_webrtc_rs-1.1.6/README.md
+    touch README.md
+  '';
+
+  nativeCheckInputs = [
+    pytest
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # tests require internet access
+    "tests/test_cleanup.py::TestCleanupIntegration::test_integration_pattern_old_style"
+    "tests/test_close_operations.py::TestCloseOperations::test_close_connection_after_peer_connection"
+    "tests/test_ice_restart_and_keepalive.py::TestICERestartAndKeepalive::test_connection_stats_api"
+    "tests/test_ice_restart_and_keepalive.py::TestICERestartAndKeepalive::test_keepalive_functionality_monitoring"
+    "tests/test_ice_restart_and_keepalive.py::TestICERestartAndKeepalive::test_manual_ice_restart_api"
+    "tests/test_metrics_system.py::TestMetricsSystem::test_metrics_integration_with_basic_functionality"
+    "tests/test_performance.py::TestWebRTCPerformance::test_data_channel_load"
+    "tests/test_performance.py::TestWebRTCPerformance::test_e2e_echo_flow"
+    "tests/test_performance.py::TestWebRTCFragmentation::test_data_channel_fragmentation"
+  ];
+
+  preCheck = ''
+    # Or fails with: ModuleNotFoundError: No module named 'test_utils'
+    cd tests
+  '';
+
+  doCheck = true;
+  pythonImportsCheck = [ "keeper_pam_webrtc_rs" ];
+
+  meta = {
+    description = "A secure, stable, and high-performance Tube API for Python, providing WebRTC-based secure tunneling with enterprise-grade security and reliability optimizations.";
+    homepage = "https://pypi.org/project/keeper-pam-webrtc-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gesperon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b5f6cb7c44f..05f7c52d72b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8195,6 +8195,8 @@ self: super: with self; {
 
   keepalive = callPackage ../development/python-modules/keepalive { };
 
+  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper-pam-webrtc-rs { };
+
   keeper-secrets-manager-core =
     callPackage ../development/python-modules/keeper-secrets-manager-core
       { };
