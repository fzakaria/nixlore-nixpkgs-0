From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] mvfst: use `ctestCheckHook`
Date: Fri, 12 Sep 2025 20:53:24 +0000
Message-ID: <442473.patch.e18dd731ffa0@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473/commits/e18dd731ffa02b6e2594a3dfe64d48c171f77e7e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvfst/package.nix | 53 ++++++++++++++-----------------
 1 file changed, 24 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index b5e234128340..92159df9499f 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -13,6 +13,8 @@
 
   fizz,
 
+  ctestCheckHook,
+
   gtest,
 
   nix-update-script,
@@ -54,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     fizz
   ];
 
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
   checkInputs = [
     gtest
   ];
@@ -84,41 +90,30 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  dontUseNinjaCheck = true;
+
   postPatch = ''
     # Make sure the libraries the `tperf` binary uses are installed.
     printf 'install(TARGETS mvfst_test_utils)\n' >> quic/common/test/CMakeLists.txt
     printf 'install(TARGETS mvfst_dsr_backend)\n' >> quic/dsr/CMakeLists.txt
   '';
 
-  checkPhase = ''
-    runHook preCheck
-
-    ctest -j $NIX_BUILD_CORES --output-on-failure ${
-      lib.optionalString stdenv.hostPlatform.isLinux (
-        lib.escapeShellArgs [
-          "--exclude-regex"
-          (lib.concatMapStringsSep "|" (test: "^${lib.escapeRegex test}$") [
-            "*/QuicClientTransportIntegrationTest.NetworkTest/*"
-            "*/QuicClientTransportIntegrationTest.FlowControlLimitedTest/*"
-            "*/QuicClientTransportIntegrationTest.NetworkTestConnected/*"
-            "*/QuicClientTransportIntegrationTest.SetTransportSettingsAfterStart/*"
-            "*/QuicClientTransportIntegrationTest.TestZeroRttSuccess/*"
-            "*/QuicClientTransportIntegrationTest.ZeroRttRetryPacketTest/*"
-            "*/QuicClientTransportIntegrationTest.NewTokenReceived/*"
-            "*/QuicClientTransportIntegrationTest.UseNewTokenThenReceiveRetryToken/*"
-            "*/QuicClientTransportIntegrationTest.TestZeroRttRejection/*"
-            "*/QuicClientTransportIntegrationTest.TestZeroRttNotAttempted/*"
-            "*/QuicClientTransportIntegrationTest.TestZeroRttInvalidAppParams/*"
-            "*/QuicClientTransportIntegrationTest.ChangeEventBase/*"
-            "*/QuicClientTransportIntegrationTest.ResetClient/*"
-            "*/QuicClientTransportIntegrationTest.TestStatelessResetToken/*"
-          ])
-        ]
-      )
-    }
-
-    runHook postCheck
-  '';
+  disabledTests = [
+    "*/QuicClientTransportIntegrationTest.NetworkTest/*"
+    "*/QuicClientTransportIntegrationTest.FlowControlLimitedTest/*"
+    "*/QuicClientTransportIntegrationTest.NetworkTestConnected/*"
+    "*/QuicClientTransportIntegrationTest.SetTransportSettingsAfterStart/*"
+    "*/QuicClientTransportIntegrationTest.TestZeroRttSuccess/*"
+    "*/QuicClientTransportIntegrationTest.ZeroRttRetryPacketTest/*"
+    "*/QuicClientTransportIntegrationTest.NewTokenReceived/*"
+    "*/QuicClientTransportIntegrationTest.UseNewTokenThenReceiveRetryToken/*"
+    "*/QuicClientTransportIntegrationTest.TestZeroRttRejection/*"
+    "*/QuicClientTransportIntegrationTest.TestZeroRttNotAttempted/*"
+    "*/QuicClientTransportIntegrationTest.TestZeroRttInvalidAppParams/*"
+    "*/QuicClientTransportIntegrationTest.ChangeEventBase/*"
+    "*/QuicClientTransportIntegrationTest.ResetClient/*"
+    "*/QuicClientTransportIntegrationTest.TestStatelessResetToken/*"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
