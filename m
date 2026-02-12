From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: fix 3.6.1 build on mingw
Date: Thu, 12 Feb 2026 20:22:11 +0000
Message-ID: <489907.patch.714f328f9496@nixpkgs.nixlore.dev>
In-Reply-To: <489907@nixpkgs.nixlore.dev>
References: <489907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489907/commits/714f328f9496234d0a08c3721c050633b322c4f7
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove one out-of-date patch and add a new necessary patch.
---
 .../openssl/3.5/fix-mingw-linking.patch       | 33 -------------------
 .../openssl/3.6/mingw-define-netreset.patch   | 30 +++++++++++++++++
 .../development/libraries/openssl/default.nix |  4 ++-
 3 files changed, 33 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/libraries/openssl/3.5/fix-mingw-linking.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/mingw-define-netreset.patch

diff --git a/pkgs/development/libraries/openssl/3.5/fix-mingw-linking.patch b/pkgs/development/libraries/openssl/3.5/fix-mingw-linking.patch
deleted file mode 100644
index ac1750664a5b..000000000000
--- a/pkgs/development/libraries/openssl/3.5/fix-mingw-linking.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From af3a3f8205968f9e652efa7adf2a359f4eb9d9cc Mon Sep 17 00:00:00 2001
-From: Alexandr Nedvedicky <sashan@openssl.org>
-Date: Mon, 6 Oct 2025 09:33:09 +0200
-Subject: [PATCH] OPENSSL_SYS_WINDOWS is also enabled for mingw build
-
-the test_n() in bioprinttest.c must differentiate between
-MSVC runtime libc and ming runtime libc. The function
-_set_printf_count_output() must be called when openssl
-is linked with MSVC libc only.
-
-Fixes #28679
-
-Reviewed-by: Bernd Edlinger <bernd.edlinger@hotmail.de>
-Reviewed-by: Tom Cosgrove <tom.cosgrove@arm.com>
-Reviewed-by: Neil Horman <nhorman@openssl.org>
-(Merged from https://github.com/openssl/openssl/pull/28759)
----
- test/bioprinttest.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/test/bioprinttest.c b/test/bioprinttest.c
-index bd99b9820ecc0..28730631bc201 100644
---- a/test/bioprinttest.c
-+++ b/test/bioprinttest.c
-@@ -541,7 +541,7 @@ static int test_n(int i)
-         ptrdiff_t t;
-     } n = { 0 };
- 
--#if defined(OPENSSL_SYS_WINDOWS)
-+#if defined(_set_printf_count_output)
-     /*
-      * MS CRT is special and throws an exception when %n is used even
-      * in non-*_s versions of printf routines, and there is a special function
diff --git a/pkgs/development/libraries/openssl/3.6/mingw-define-netreset.patch b/pkgs/development/libraries/openssl/3.6/mingw-define-netreset.patch
new file mode 100644
index 000000000000..6da9be22ff72
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/mingw-define-netreset.patch
@@ -0,0 +1,30 @@
+From 3d04d5b678c2f95975d1639dc21398b79308af54 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Alexander=20Hansen=20F=C3=A6r=C3=B8y?= <ahf@torproject.org>
+Date: Wed, 28 Jan 2026 17:55:02 +0100
+Subject: [PATCH] Explicitly define `SIO_UDP_NETRESET` for MinGW builds.
+
+This patch explicitly defines the value `SIO_UDP_NETRESET` according to
+both what Windows and ReactOS does.
+
+Fixes: #29818.
+---
+ ssl/quic/quic_reactor.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/ssl/quic/quic_reactor.c b/ssl/quic/quic_reactor.c
+index a754f285bbe2b..d8ac969d02a69 100644
+--- a/ssl/quic/quic_reactor.c
++++ b/ssl/quic/quic_reactor.c
+@@ -76,6 +76,12 @@ void ossl_quic_reactor_cleanup(QUIC_REACTOR *rtor)
+ }
+ 
+ #if defined(OPENSSL_SYS_WINDOWS)
++
++/* Work around for MinGW builds. */
++#if defined(__MINGW32__) && !defined(SIO_UDP_NETRESET)
++#  define SIO_UDP_NETRESET _WSAIOW(IOC_VENDOR, 15)
++#endif
++
+ /*
+  * On Windows recvfrom() may return WSAECONNRESET when destination port
+  * used in preceding call to sendto() is no longer reachable. The reset
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index f107a2242c07..e69581a09589 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -484,7 +484,9 @@ in
       )
     ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      ./3.5/fix-mingw-linking.patch
+      # Fix from https://github.com/openssl/openssl/pull/29826
+      # Merged, will be in 3.6.2
+      ./3.6/mingw-define-netreset.patch
     ]
     ++
       # https://cygwin.com/cgit/cygwin-packages/openssl/plain/openssl-3.0.18-skip-dllmain-detach.patch?id=219272d762128451822755e80a61db5557428598
