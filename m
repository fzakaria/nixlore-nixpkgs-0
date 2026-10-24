From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: 1.29.0 -> 1.30.0
Date: Sat, 24 Oct 2026 20:19:22 +0000
Message-ID: <578486.patch.578eab91111d@nixpkgs.nixlore.dev>
In-Reply-To: <578486@nixpkgs.nixlore.dev>
References: <578486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578486/commits/578eab91111d261b72ffedef3fa66bbbe440b301
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...1-Disable-segfaulting-test-on-Darwin.patch |  16 +++
 ...sable-tests-requiring-network-access.patch | 115 ------------------
 ...2-Disable-segfaulting-test-on-Darwin.patch |  16 ---
 pkgs/by-name/op/opentelemetry-cpp/package.nix |  15 +--
 4 files changed, 19 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/op/opentelemetry-cpp/0001-Disable-segfaulting-test-on-Darwin.patch
 delete mode 100644 pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
 delete mode 100644 pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch

diff --git a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-segfaulting-test-on-Darwin.patch b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-segfaulting-test-on-Darwin.patch
new file mode 100644
index 000000000000..9328fed6f23e
--- /dev/null
+++ b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-segfaulting-test-on-Darwin.patch
@@ -0,0 +1,16 @@
+diff --git a/api/test/singleton/singleton_test.cc b/api/test/singleton/singleton_test.cc
+index e63e00c1..299af7a2 100644
+--- a/api/test/singleton/singleton_test.cc
++++ b/api/test/singleton/singleton_test.cc
+@@ -360,7 +360,7 @@ static void cleanup_otel()
+ #  define RUN_FAILING_WINDOWS_TEST 1
+ #endif
+ 
+-TEST(SingletonTest, Uniqueness)
++TEST(SingletonTest, DISABLED_Uniqueness)
+ {
+   do_something();
+ 
+-- 
+2.54.0
+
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
diff --git a/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch b/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch
deleted file mode 100644
index 9328fed6f23e..000000000000
--- a/pkgs/by-name/op/opentelemetry-cpp/0002-Disable-segfaulting-test-on-Darwin.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/api/test/singleton/singleton_test.cc b/api/test/singleton/singleton_test.cc
-index e63e00c1..299af7a2 100644
---- a/api/test/singleton/singleton_test.cc
-+++ b/api/test/singleton/singleton_test.cc
-@@ -360,7 +360,7 @@ static void cleanup_otel()
- #  define RUN_FAILING_WINDOWS_TEST 1
- #endif
- 
--TEST(SingletonTest, Uniqueness)
-+TEST(SingletonTest, DISABLED_Uniqueness)
- {
-   do_something();
- 
--- 
-2.54.0
-
diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 77fae2636c67..25df1a6d4fe9 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   gtest,
   protobuf,
@@ -30,24 +29,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentelemetry-cpp";
-  version = "1.29.0";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-md4JwlqxMM7zAz0/v9/S3hSj1S0cwXXn4sWT8UWK0Dw=";
+    hash = "sha256-AsdN70T8PBKBR674/MXoCwm7b8iI1wtqLlZLktq54hc=";
   };
 
-  patches = [
-    ./0001-Disable-tests-requiring-network-access.patch
-    (fetchpatch2 {
-      # Add missing cstdint include to predicate_factory.h
-      url = "https://github.com/open-telemetry/opentelemetry-cpp/commit/e62f627ccb220e9c72eaebf32b246ec0bf98d60f.patch?full_index=1";
-      hash = "sha256-YCg0kHP8QW9FFivNWYqJvwKLVUvY+grTsev5nJY6xjY=";
-    })
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin ./0002-Disable-segfaulting-test-on-Darwin.patch;
+  patches = lib.optional stdenv.hostPlatform.isDarwin ./0001-Disable-segfaulting-test-on-Darwin.patch;
 
   nativeBuildInputs = [
     cmake
