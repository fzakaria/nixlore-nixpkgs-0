From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: run tests without the network-access disable patch
Date: Tue, 13 Oct 2026 08:18:20 +0000
Message-ID: <573523.patch.4cdc4ddac303@nixpkgs.nixlore.dev>
In-Reply-To: <573523@nixpkgs.nixlore.dev>
References: <573523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573523/commits/4cdc4ddac303a3c48359b0b24c48107082d24911
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0001-Disable-tests-requiring-network-access.patch turned out to be
misdiagnosed. The tests it disables do not reach the network: they bind
127.0.0.1. They failed because gtest_add_tests registers every gtest case
as its own ctest test, nixpkgs' cmake hook sets CTEST_PARALLEL_LEVEL to
$NIX_BUILD_CORES, and several cases in one binary share a hardcoded port.

Running the 1.29.0 suite unpatched and serially passes 1402/1402, so the
patch is replaced by a ctest RESOURCE_LOCK on the two affected binaries:
curl_http_test (port 19000) and the prometheus exporter_test (port 9464).
The other ~1370 tests keep running in parallel; five consecutive fully
parallel runs pass.

This also re-enables tests the patch disabled unnecessarily
(RequestTimeout, ExponentialBackoffRetry, SendPostRequestSync,
FinishInAsyncCallback) and fixes a flake the patch never covered
(PrometheusExporter.ShutdownSetsIsShutdownToTrue).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 ...sable-tests-requiring-network-access.patch | 115 ------------------
 pkgs/by-name/op/opentelemetry-cpp/package.nix |  18 ++-
 2 files changed, 17 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch

diff --git a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
deleted file mode 100644
index a4823cd06ca6..000000000000
--- a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
+++ /dev/null
@@ -1,115 +0,0 @@
-diff --git a/ext/test/http/curl_http_test.cc b/ext/test/http/curl_http_test.cc
-index 0d7d09bd..18c4d9b9 100644
---- a/ext/test/http/curl_http_test.cc
-+++ b/ext/test/http/curl_http_test.cc
-@@ -385,7 +385,7 @@ TEST_F(BasicCurlHttpTests, HttpResponse)
-   ASSERT_EQ(count, 4);
- }
- 
--TEST_F(BasicCurlHttpTests, SendGetRequest)
-+TEST_F(BasicCurlHttpTests, DISABLED_SendGetRequest)
- {
-   received_requests_.clear();
-   auto session_manager = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
-@@ -402,7 +402,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequest)
-   ASSERT_TRUE(handler->got_response_.load(std::memory_order_acquire));
- }
- 
--TEST_F(BasicCurlHttpTests, SendPostRequest)
-+TEST_F(BasicCurlHttpTests, DISABLED_SendPostRequest)
- {
-   received_requests_.clear();
-   auto session_manager = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
-@@ -511,7 +511,7 @@ TEST_F(BasicCurlHttpTests, SeekCallbackRepositionsTheRequestBody)
-   EXPECT_EQ(CURL_SEEKFUNC_CANTSEEK, Peer::SeekNullUserData(0, SEEK_SET));
- }
- 
--TEST_F(BasicCurlHttpTests, RequestTimeout)
-+TEST_F(BasicCurlHttpTests, DISABLED_RequestTimeout)
- {
-   received_requests_.clear();
-   auto session_manager = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
-@@ -556,7 +556,7 @@ TEST_F(BasicCurlHttpTests, CurlHttpOperations)
- }
- 
- #ifdef ENABLE_OTLP_RETRY_PREVIEW
--TEST_F(BasicCurlHttpTests, RetryPolicyEnabled)
-+TEST_F(BasicCurlHttpTests, DISABLED_RetryPolicyEnabled)
- {
-   RetryEventHandler handler;
-   http_client::HttpSslOptions no_ssl;
-@@ -574,7 +574,7 @@ TEST_F(BasicCurlHttpTests, RetryPolicyEnabled)
-   ASSERT_TRUE(operation.IsRetryable());
- }
- 
--TEST_F(BasicCurlHttpTests, RetryPolicyDisabled)
-+TEST_F(BasicCurlHttpTests, DISABLED_RetryPolicyDisabled)
- {
-   RetryEventHandler handler;
-   http_client::HttpSslOptions no_ssl;
-@@ -592,7 +592,7 @@ TEST_F(BasicCurlHttpTests, RetryPolicyDisabled)
-   ASSERT_FALSE(operation.IsRetryable());
- }
- 
--TEST_F(BasicCurlHttpTests, ExponentialBackoffRetry)
-+TEST_F(BasicCurlHttpTests, DISABLED_ExponentialBackoffRetry)
- {
-   using ::testing::AllOf;
-   using ::testing::Gt;
-@@ -802,7 +802,7 @@ TEST_F(BasicCurlHttpTests, RepeatedCallerThreadCancelsAreClean)
-   EXPECT_GE(terminal_total, 20);
- }
- 
--TEST_F(BasicCurlHttpTests, SendGetRequestSync)
-+TEST_F(BasicCurlHttpTests, DISABLED_SendGetRequestSync)
- {
-   received_requests_.clear();
-   curl::HttpClientSync http_client;
-@@ -813,7 +813,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestSync)
-   EXPECT_EQ(result.GetSessionState(), http_client::SessionState::Response);
- }
- 
--TEST_F(BasicCurlHttpTests, HandlerRequestedCloseKeepsServerUsable)
-+TEST_F(BasicCurlHttpTests, DISABLED_HandlerRequestedCloseKeepsServerUsable)
- {
-   curl::HttpClientSync http_client;
-   http_client::Headers m1 = {};
-@@ -849,7 +849,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestSyncTimeout)
-               result.GetSessionState() == http_client::SessionState::SendFailed);
- }
- 
--TEST_F(BasicCurlHttpTests, SendPostRequestSync)
-+TEST_F(BasicCurlHttpTests, DISABLED_SendPostRequestSync)
- {
-   received_requests_.clear();
-   curl::HttpClientSync http_client;
-@@ -955,7 +955,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestAsyncTimeout)
-   }
- }
- 
--TEST_F(BasicCurlHttpTests, SendPostRequestAsync)
-+TEST_F(BasicCurlHttpTests, DISABLED_SendPostRequestAsync)
- {
-   curl::HttpClient http_client;
- 
-@@ -994,7 +994,7 @@ TEST_F(BasicCurlHttpTests, SendPostRequestAsync)
-   }
- }
- 
--TEST_F(BasicCurlHttpTests, FinishInAsyncCallback)
-+TEST_F(BasicCurlHttpTests, DISABLED_FinishInAsyncCallback)
- {
-   curl::HttpClient http_client;
- 
-@@ -1035,7 +1035,7 @@ TEST_F(BasicCurlHttpTests, FinishInAsyncCallback)
- // Destroying the client wakes the polling background thread instead of letting it sleep out
- // scheduled_delay_milliseconds_. A missed wakeup is slow rather than wrong, so the bound is the
- // assertion: measured, the quit is under a millisecond and a slept out poll is 256 ms.
--TEST_F(BasicCurlHttpTests, ElegantQuitQuick)
-+TEST_F(BasicCurlHttpTests, DISABLED_ElegantQuitQuick)
- {
-   received_requests_.clear();
-   auto http_client = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
--- 
-2.54.0
-
diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 34fb9ae7027f..6827fff4edbf 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    ./0001-Disable-tests-requiring-network-access.patch
     (fetchpatch2 {
       # Add missing cstdint include to predicate_factory.h
       url = "https://github.com/open-telemetry/opentelemetry-cpp/commit/e62f627ccb220e9c72eaebf32b246ec0bf98d60f.patch?full_index=1";
@@ -49,6 +48,23 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin ./0002-Disable-segfaulting-test-on-Darwin.patch;
 
+  # gtest_add_tests registers every gtest case as its own ctest test, and a few
+  # test binaries bind a hardcoded port, so running those cases concurrently makes them fight over the port.
+  # Use a ctest resource lock per port to serialise only the affected binaries
+  postPatch = ''
+    # curl_http_test.cc: every case drives a server on port 19000.
+    cat >> ext/test/http/CMakeLists.txt <<'EOF'
+    if(OTELCPP_WITH_HTTP_CLIENT_CURL)
+      set_tests_properties(''${curl_http_test} PROPERTIES RESOURCE_LOCK otelcpp_port_19000)
+    endif()
+    EOF
+    # prometheus exporter_test.cc: constructing an exporter starts a
+    # prometheus-cpp Exposer on port 9464.
+    cat >> exporters/prometheus/test/CMakeLists.txt <<'EOF'
+    set_tests_properties(''${exporter_test} PROPERTIES RESOURCE_LOCK otelcpp_port_9464)
+    EOF
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
