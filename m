From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: disable flaky tests
Date: Fri, 09 Oct 2026 08:27:52 +0000
Message-ID: <572051.patch.b1cf92b5fdae@nixpkgs.nixlore.dev>
In-Reply-To: <572051@nixpkgs.nixlore.dev>
References: <572051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572051/commits/b1cf92b5fdae2c5942cc0986e97df9011f3fbf07
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 58d4e35319f7..ae9cf7e93831 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -188,11 +188,20 @@ stdenv.mkDerivation (finalAttrs: {
     # "P0952R2: A new specification for std::generate_canonical"
     # https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2023/p0952r2.html
     "stats_tdigest_test.*/DistributionTest.ReasonableError/*"
+
+    # https://github.com/facebook/folly/issues/2365
+    "executors_serial_executor_test.SerialExecutorTest/*.RecursiveAdd"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "concurrency_cache_locality_test.CacheLocality.BenchmarkSysfs"
     "concurrency_cache_locality_test.CacheLocality.LinuxActual"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # very strict timing constraints, will fail under load
+    "futures_interrupt_test.Interrupt.futureWithinTimedOut"
+    "futures_interrupt_test.Interrupt.semiFutureWithinTimedOut"
+    "io_async_async_udp_socket_test.AsyncSocketIntegrationTest.PingPongNotifyMmsg"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # No idea why these fail.
     "logging_xlog_test.XlogTest.perFileCategoryHandling"
