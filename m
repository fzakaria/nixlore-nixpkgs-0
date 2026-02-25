From: "matthiasdotsh" <git@matthias.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/61] openssl: fix MinGW cross-compilation
Date: Wed, 25 Feb 2026 15:29:41 +0000
Message-ID: <494069.patch.a06c4b780f8e@nixpkgs.nixlore.dev>
In-Reply-To: <494069@nixpkgs.nixlore.dev>
References: <494069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494069/commits/a06c4b780f8e5a5c218216dce32a7f3dacc04a8c
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #494047

3.5 patch for mingw no longer applied.
After removing this I got an error similar to [1].
Applying the proposed patch [2] fixed it.

`nix-build -A pkgs.pkgsCross.mingwW64.openssl`

[1] https://github.com/openssl/openssl/issues/29818
[2] https://github.com/openssl/openssl/commit/40d8060c0e8af7c7d3f0d70a7e2d3bf96a15fc10
---
 .../openssl/3.5/fix-mingw-linking.patch       | 33 ----------------
 .../openssl/3.6/fix-mingw-quic-reactor.patch  | 39 +++++++++++++++++++
 .../development/libraries/openssl/default.nix |  2 +-
 3 files changed, 40 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/libraries/openssl/3.5/fix-mingw-linking.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/fix-mingw-quic-reactor.patch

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
diff --git a/pkgs/development/libraries/openssl/3.6/fix-mingw-quic-reactor.patch b/pkgs/development/libraries/openssl/3.6/fix-mingw-quic-reactor.patch
new file mode 100644
index 000000000000..83ed9a9cc288
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/fix-mingw-quic-reactor.patch
@@ -0,0 +1,39 @@
+From 40d8060c0e8af7c7d3f0d70a7e2d3bf96a15fc10 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Alexander=20Hansen=20F=C3=A6r=C3=B8y?= <ahf@torproject.org>
+Date: Wed, 28 Jan 2026 17:55:02 +0100
+Subject: [PATCH] Explicitly define `SIO_UDP_NETRESET` for MinGW builds.
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+This patch explicitly defines the value `SIO_UDP_NETRESET` according to
+both what Windows and ReactOS does.
+
+Fixes: #29818.
+
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Reviewed-by: Saša Nedvědický <sashan@openssl.org>
+MergeDate: Thu Feb  5 08:54:17 2026
+(Merged from https://github.com/openssl/openssl/pull/29826)
+---
+ ssl/quic/quic_reactor.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/ssl/quic/quic_reactor.c b/ssl/quic/quic_reactor.c
+index a754f285bbe2b..deec428152c58 100644
+--- a/ssl/quic/quic_reactor.c
++++ b/ssl/quic/quic_reactor.c
+@@ -76,6 +76,12 @@ void ossl_quic_reactor_cleanup(QUIC_REACTOR *rtor)
+ }
+ 
+ #if defined(OPENSSL_SYS_WINDOWS)
++
++/* Work around for MinGW builds. */
++#if defined(__MINGW32__) && !defined(SIO_UDP_NETRESET)
++#define SIO_UDP_NETRESET _WSAIOW(IOC_VENDOR, 15)
++#endif
++
+ /*
+  * On Windows recvfrom() may return WSAECONNRESET when destination port
+  * used in preceding call to sendto() is no longer reachable. The reset
+
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index f107a2242c07..182d00117ca9 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -484,7 +484,7 @@ in
       )
     ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      ./3.5/fix-mingw-linking.patch
+      ./3.6/fix-mingw-quic-reactor.patch
     ]
     ++
       # https://cygwin.com/cgit/cygwin-packages/openssl/plain/openssl-3.0.18-skip-dllmain-detach.patch?id=219272d762128451822755e80a61db5557428598
