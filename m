From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: fix tests on sandboxed Darwin with recent Nix/Lix
Date: Tue, 29 Jul 2025 17:29:19 +0000
Message-ID: <429415.patch.d06c035d0051@nixpkgs.nixlore.dev>
In-Reply-To: <429415@nixpkgs.nixlore.dev>
References: <429415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429415/commits/d06c035d005129e554d1d77795a09ec15eeb254a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libuv/fix-tests-in-darwin-sandbox.patch   | 65 +++++++++++++++++++
 pkgs/by-name/li/libuv/package.nix             | 12 ++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/li/libuv/fix-tests-in-darwin-sandbox.patch

diff --git a/pkgs/by-name/li/libuv/fix-tests-in-darwin-sandbox.patch b/pkgs/by-name/li/libuv/fix-tests-in-darwin-sandbox.patch
new file mode 100644
index 000000000000..01110c0f883c
--- /dev/null
+++ b/pkgs/by-name/li/libuv/fix-tests-in-darwin-sandbox.patch
@@ -0,0 +1,65 @@
+From c4d7c6711f5ce3d09e6f629ba49e15dfc3390948 Mon Sep 17 00:00:00 2001
+From: Emily <hello@emily.moe>
+Date: Tue, 29 Jul 2025 18:04:17 +0100
+Subject: [PATCH] test: use relative paths for pipes and Unix sockets
+
+This fixes the test suite in environments where `/tmp` is not writable
+or does not allow the use of Unix sockets, and matches the use of
+relative paths elsewhere in the tests.
+---
+ docs/code/pipe-echo-server/main.c |  2 +-
+ test/task.h                       | 10 +++-------
+ test/test-poll.c                  |  2 +-
+ 3 files changed, 5 insertions(+), 9 deletions(-)
+
+diff --git a/docs/code/pipe-echo-server/main.c b/docs/code/pipe-echo-server/main.c
+index 4f28fd03..6a233888 100644
+--- a/docs/code/pipe-echo-server/main.c
++++ b/docs/code/pipe-echo-server/main.c
+@@ -6,7 +6,7 @@
+ #ifdef _WIN32
+ #define PIPENAME "\\\\?\\pipe\\echo.sock"
+ #else
+-#define PIPENAME "/tmp/echo.sock"
++#define PIPENAME "echo.sock"
+ #endif
+ 
+ uv_loop_t *loop;
+diff --git a/test/task.h b/test/task.h
+index 2600da5e..e16af147 100644
+--- a/test/task.h
++++ b/test/task.h
+@@ -53,14 +53,10 @@
+ # define TEST_PIPENAME "\\\\.\\pipe\\uv-test"
+ # define TEST_PIPENAME_2 "\\\\.\\pipe\\uv-test2"
+ # define TEST_PIPENAME_3 "\\\\.\\pipe\\uv-test3"
+-#elif __ANDROID__
+-# define TEST_PIPENAME "/data/local/tmp/uv-test-sock"
+-# define TEST_PIPENAME_2 "/data/local/tmp/uv-test-sock2"
+-# define TEST_PIPENAME_3 "/data/local/tmp/uv-test-sock3"
+ #else
+-# define TEST_PIPENAME "/tmp/uv-test-sock"
+-# define TEST_PIPENAME_2 "/tmp/uv-test-sock2"
+-# define TEST_PIPENAME_3 "/tmp/uv-test-sock3"
++# define TEST_PIPENAME "uv-test-sock"
++# define TEST_PIPENAME_2 "uv-test-sock2"
++# define TEST_PIPENAME_3 "uv-test-sock3"
+ #endif
+ 
+ #ifdef _WIN32
+diff --git a/test/test-poll.c b/test/test-poll.c
+index 11974424..e291e737 100644
+--- a/test/test-poll.c
++++ b/test/test-poll.c
+@@ -633,7 +633,7 @@ TEST_IMPL(poll_unidirectional) {
+  * In addition to regular files, we also disallow FIFOs on Darwin.
+  */
+ #ifdef __APPLE__
+-#define TEST_POLL_FIFO_PATH "/tmp/uv-test-poll-fifo"
++#define TEST_POLL_FIFO_PATH "uv-test-poll-fifo"
+ #endif
+ TEST_IMPL(poll_bad_fdtype) {
+ #if !defined(__sun) && \
+-- 
+2.50.1
+
diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index d520ec04b3e0..98c9f5333e97 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   autoconf,
   automake,
   darwin,
@@ -34,6 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ayTk3qkeeAjrGj5ab7wF7vpWI8XWS1EeKKUqzaD/LY0=";
   };
 
+  patches = [
+    # Fix the tests on Darwin when the build directory is outside of
+    # `/tmp`, as on Nix ≥ 2.30.0 and Lix ≥ 2.91.2, ≥ 2.92.2, ≥ 2.93.1.
+    #
+    # Remove on next release.
+    (fetchpatch {
+      url = "https://github.com/libuv/libuv/commit/8aad181416c289bdf5afb221ff24f55c5f39039b.patch";
+      hash = "sha256-9+cYyQrS3wBHpW598AtSw5WMBwfl/Mycw7P4HpX9DRQ=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
