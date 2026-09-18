From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: 1.28.0 -> 1.29.0, opentelemetry-proto: 1.10.0 -> 1.11.0
Date: Fri, 18 Sep 2026 21:31:22 +0000
Message-ID: <564717.patch.8e008d0cf808@nixpkgs.nixlore.dev>
In-Reply-To: <564717@nixpkgs.nixlore.dev>
References: <564717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564717/commits/8e008d0cf808e239713117b492e7922707276b5d
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...sable-tests-requiring-network-access.patch | 56 +++++++++++--------
 ...2-Disable-segfaulting-test-on-Darwin.patch | 10 ++--
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 26 +++++----
 3 files changed, 55 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
index 6c6740aaee3c..a4823cd06ca6 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
+++ b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
@@ -1,8 +1,8 @@
 diff --git a/ext/test/http/curl_http_test.cc b/ext/test/http/curl_http_test.cc
-index 2e2cf3d41..d436f25c2 100644
+index 0d7d09bd..18c4d9b9 100644
 --- a/ext/test/http/curl_http_test.cc
 +++ b/ext/test/http/curl_http_test.cc
-@@ -273,7 +273,7 @@ TEST_F(BasicCurlHttpTests, HttpResponse)
+@@ -385,7 +385,7 @@ TEST_F(BasicCurlHttpTests, HttpResponse)
    ASSERT_EQ(count, 4);
  }
  
@@ -10,8 +10,8 @@ index 2e2cf3d41..d436f25c2 100644
 +TEST_F(BasicCurlHttpTests, DISABLED_SendGetRequest)
  {
    received_requests_.clear();
-   auto session_manager = http_client::HttpClientFactory::Create();
-@@ -290,7 +290,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequest)
+   auto session_manager = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
+@@ -402,7 +402,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequest)
    ASSERT_TRUE(handler->got_response_.load(std::memory_order_acquire));
  }
  
@@ -19,17 +19,17 @@ index 2e2cf3d41..d436f25c2 100644
 +TEST_F(BasicCurlHttpTests, DISABLED_SendPostRequest)
  {
    received_requests_.clear();
-   auto session_manager = http_client::HttpClientFactory::Create();
-@@ -316,7 +316,7 @@ TEST_F(BasicCurlHttpTests, SendPostRequest)
-   session_manager->FinishAllSessions();
+   auto session_manager = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
+@@ -511,7 +511,7 @@ TEST_F(BasicCurlHttpTests, SeekCallbackRepositionsTheRequestBody)
+   EXPECT_EQ(CURL_SEEKFUNC_CANTSEEK, Peer::SeekNullUserData(0, SEEK_SET));
  }
  
 -TEST_F(BasicCurlHttpTests, RequestTimeout)
 +TEST_F(BasicCurlHttpTests, DISABLED_RequestTimeout)
  {
    received_requests_.clear();
-   auto session_manager = http_client::HttpClientFactory::Create();
-@@ -361,7 +361,7 @@ TEST_F(BasicCurlHttpTests, CurlHttpOperations)
+   auto session_manager = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
+@@ -556,7 +556,7 @@ TEST_F(BasicCurlHttpTests, CurlHttpOperations)
  }
  
  #ifdef ENABLE_OTLP_RETRY_PREVIEW
@@ -38,7 +38,7 @@ index 2e2cf3d41..d436f25c2 100644
  {
    RetryEventHandler handler;
    http_client::HttpSslOptions no_ssl;
-@@ -379,7 +379,7 @@ TEST_F(BasicCurlHttpTests, RetryPolicyEnabled)
+@@ -574,7 +574,7 @@ TEST_F(BasicCurlHttpTests, RetryPolicyEnabled)
    ASSERT_TRUE(operation.IsRetryable());
  }
  
@@ -47,7 +47,7 @@ index 2e2cf3d41..d436f25c2 100644
  {
    RetryEventHandler handler;
    http_client::HttpSslOptions no_ssl;
-@@ -397,7 +397,7 @@ TEST_F(BasicCurlHttpTests, RetryPolicyDisabled)
+@@ -592,7 +592,7 @@ TEST_F(BasicCurlHttpTests, RetryPolicyDisabled)
    ASSERT_FALSE(operation.IsRetryable());
  }
  
@@ -56,16 +56,25 @@ index 2e2cf3d41..d436f25c2 100644
  {
    using ::testing::AllOf;
    using ::testing::Gt;
-@@ -445,7 +445,7 @@ TEST_F(BasicCurlHttpTests, ExponentialBackoffRetry)
+@@ -802,7 +802,7 @@ TEST_F(BasicCurlHttpTests, RepeatedCallerThreadCancelsAreClean)
+   EXPECT_GE(terminal_total, 20);
  }
- #endif  // ENABLE_OTLP_RETRY_PREVIEW
  
 -TEST_F(BasicCurlHttpTests, SendGetRequestSync)
 +TEST_F(BasicCurlHttpTests, DISABLED_SendGetRequestSync)
  {
    received_requests_.clear();
    curl::HttpClientSync http_client;
-@@ -470,7 +470,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestSyncTimeout)
+@@ -813,7 +813,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestSync)
+   EXPECT_EQ(result.GetSessionState(), http_client::SessionState::Response);
+ }
+ 
+-TEST_F(BasicCurlHttpTests, HandlerRequestedCloseKeepsServerUsable)
++TEST_F(BasicCurlHttpTests, DISABLED_HandlerRequestedCloseKeepsServerUsable)
+ {
+   curl::HttpClientSync http_client;
+   http_client::Headers m1 = {};
+@@ -849,7 +849,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestSyncTimeout)
                result.GetSessionState() == http_client::SessionState::SendFailed);
  }
  
@@ -74,7 +83,7 @@ index 2e2cf3d41..d436f25c2 100644
  {
    received_requests_.clear();
    curl::HttpClientSync http_client;
-@@ -576,7 +576,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestAsyncTimeout)
+@@ -955,7 +955,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestAsyncTimeout)
    }
  }
  
@@ -83,7 +92,7 @@ index 2e2cf3d41..d436f25c2 100644
  {
    curl::HttpClient http_client;
  
-@@ -615,7 +615,7 @@ TEST_F(BasicCurlHttpTests, SendPostRequestAsync)
+@@ -994,7 +994,7 @@ TEST_F(BasicCurlHttpTests, SendPostRequestAsync)
    }
  }
  
@@ -92,12 +101,15 @@ index 2e2cf3d41..d436f25c2 100644
  {
    curl::HttpClient http_client;
  
-@@ -653,7 +653,7 @@ TEST_F(BasicCurlHttpTests, FinishInAsyncCallback)
-   }
- }
- 
+@@ -1035,7 +1035,7 @@ TEST_F(BasicCurlHttpTests, FinishInAsyncCallback)
+ // Destroying the client wakes the polling background thread instead of letting it sleep out
+ // scheduled_delay_milliseconds_. A missed wakeup is slow rather than wrong, so the bound is the
+ // assertion: measured, the quit is under a millisecond and a slept out poll is 256 ms.
 -TEST_F(BasicCurlHttpTests, ElegantQuitQuick)
 +TEST_F(BasicCurlHttpTests, DISABLED_ElegantQuitQuick)
  {
-   auto http_client = http_client::HttpClientFactory::Create();
-   std::static_pointer_cast<curl::HttpClient>(http_client)->MaybeSpawnBackgroundThread();
+   received_requests_.clear();
+   auto http_client = std::make_shared<http_client::curl::HttpCurlClientFactory>()->Create();
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch b/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch
index 84c125b8b96e..9328fed6f23e 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch
+++ b/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch
@@ -1,10 +1,10 @@
 diff --git a/api/test/singleton/singleton_test.cc b/api/test/singleton/singleton_test.cc
-index 187e26f..ddbe29f 100644
+index e63e00c1..299af7a2 100644
 --- a/api/test/singleton/singleton_test.cc
 +++ b/api/test/singleton/singleton_test.cc
-@@ -306,7 +306,7 @@ void cleanup_otel()
-   trace_api::Provider::SetTracerProvider(provider);
- }
+@@ -360,7 +360,7 @@ static void cleanup_otel()
+ #  define RUN_FAILING_WINDOWS_TEST 1
+ #endif
  
 -TEST(SingletonTest, Uniqueness)
 +TEST(SingletonTest, DISABLED_Uniqueness)
@@ -12,5 +12,5 @@ index 187e26f..ddbe29f 100644
    do_something();
  
 -- 
-2.42.0
+2.54.0
 
diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 619927712215..d21799e2e5b5 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   gtest,
   protobuf,
@@ -23,23 +24,28 @@ let
   opentelemetry-proto = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-proto";
-    rev = "v1.10.0";
-    hash = "sha256-RJrS0C4GZfUdETff+ZlbJr67Z+JObrLsDvyGqobf4UI=";
+    rev = "v1.11.0";
+    hash = "sha256-1s94AS5+bPD0/UKbI/Ox+nSZe4PGLkinUcItITVgEiQ=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentelemetry-cpp";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+S/C+msuUEzOVIcx/1lEuQh6ZmyujALVXsiSqb0s2FM=";
+    hash = "sha256-md4JwlqxMM7zAz0/v9/S3hSj1S0cwXXn4sWT8UWK0Dw=";
   };
 
   patches = [
     ./0001-Disable-tests-requiring-network-access.patch
+    (fetchpatch2 {
+      # Add missing cstdint include to predicate_factory.h
+      url = "https://github.com/open-telemetry/opentelemetry-cpp/commit/e62f627ccb220e9c72eaebf32b246ec0bf98d60f.patch?full_index=1";
+      hash = "sha256-YCg0kHP8QW9FFivNWYqJvwKLVUvY+grTsev5nJY6xjY=";
+    })
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin ./0002-Disable-segfaulting-test-on-Darwin.patch;
 
@@ -69,12 +75,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-    (lib.cmakeBool "WITH_BENCHMARK" false)
-    (lib.cmakeBool "WITH_OTLP_HTTP" enableHttp)
-    (lib.cmakeBool "WITH_OTLP_GRPC" enableGrpc)
-    (lib.cmakeBool "WITH_PROMETHEUS" enablePrometheus)
-    (lib.cmakeBool "WITH_ELASTICSEARCH" enableElasticSearch)
-    (lib.cmakeBool "WITH_ZIPKIN" enableZipkin)
+    (lib.cmakeBool "OTELCPP_WITH_BENCHMARK" false)
+    (lib.cmakeBool "OTELCPP_WITH_OTLP_HTTP" enableHttp)
+    (lib.cmakeBool "OTELCPP_WITH_OTLP_GRPC" enableGrpc)
+    (lib.cmakeBool "OTELCPP_WITH_PROMETHEUS" enablePrometheus)
+    (lib.cmakeBool "OTELCPP_WITH_ELASTICSEARCH" enableElasticSearch)
+    (lib.cmakeBool "OTELCPP_WITH_ZIPKIN" enableZipkin)
     (lib.cmakeFeature "OTELCPP_PROTO_PATH" "${opentelemetry-proto}")
   ]
   ++ lib.optionals (cxxStandard != null) [
