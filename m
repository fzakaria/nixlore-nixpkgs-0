From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: disable failing test with gcc 16
Date: Sun, 27 Sep 2026 14:33:14 +0000
Message-ID: <567521.patch.af867e9b1e83@nixpkgs.nixlore.dev>
In-Reply-To: <567521@nixpkgs.nixlore.dev>
References: <567521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567521/commits/af867e9b1e8390332389307ab8a21ce565c4c3f3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this test is failing because it attempts to bound on the range of random
numbers. gcc 16 changes the implementation of std::generate_canonical to
match P0952R2, which changes properties of the observed random output.
folly bounds closely on these distribution properties, causing failures
with this new implementation. this thus disables the suite of tests that
check the random distributions in this way.

an alternative would be to build folly with
`-D_GLIBCXX_USE_OLD_GENERATE_CANONICAL` to opt-out of this behavior, but
given that this is somewhat fragile in general, it seems fine to just
disable this suite of tests.
---
 pkgs/by-name/fo/folly/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 3d9c776c858b..58d4e35319f7 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -182,6 +182,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     # fails in containerized environments due to fork behavior
     "io_async_notification_queue_test.NotificationQueueTest.UseAfterFork"
+
+    # several tests in this suite bound on specific ranges of random numbers,
+    # which is not compatible with gcc 16's implementation of
+    # "P0952R2: A new specification for std::generate_canonical"
+    # https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2023/p0952r2.html
+    "stats_tdigest_test.*/DistributionTest.ReasonableError/*"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "concurrency_cache_locality_test.CacheLocality.BenchmarkSysfs"
