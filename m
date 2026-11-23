From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apr: enable structuredAttrs
Date: Mon, 23 Nov 2026 13:56:57 +0000
Message-ID: <592135.patch.013344d6003b@nixpkgs.nixlore.dev>
In-Reply-To: <592135@nixpkgs.nixlore.dev>
References: <592135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592135/commits/013344d6003bce0a2349ed97095afb2f0e561b91
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apr/package.nix | 70 ++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ap/apr/package.nix b/pkgs/by-name/ap/apr/package.nix
index 4b44712aa54f..5aeb940a61a2 100644
--- a/pkgs/by-name/ap/apr/package.nix
+++ b/pkgs/by-name/ap/apr/package.nix
@@ -30,41 +30,39 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   outputBin = "dev";
 
-  preConfigure = ''
-    configureFlagsArray+=("--with-installbuilddir=$dev/share/build")
-  '';
-
-  configureFlags =
-    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      # For cross builds, provide answers to the configure time tests.
-      # These answers are valid on x86_64-linux and aarch64-linux.
-      # TODO: provide all valid answers for BSD.
-      "ac_cv_file__dev_zero=yes"
-      "ac_cv_func_setpgrp_void=${lib.boolToYesNo (!stdenv.hostPlatform.isBSD)}"
-      "apr_cv_tcp_nodelay_with_cork=yes"
-      "ac_cv_define_PTHREAD_PROCESS_SHARED=yes"
-      "apr_cv_process_shared_works=yes"
-      "apr_cv_mutex_robust_shared=yes"
-      "ap_cv_atomic_builtins=yes"
-      "apr_cv_mutex_recursive=yes"
-      "apr_cv_epoll=yes"
-      "apr_cv_epoll_create1=yes"
-      "apr_cv_dup3=yes"
-      "apr_cv_accept4=yes"
-      "apr_cv_sock_cloexec=yes"
-      "ac_cv_struct_rlimit=yes"
-      "ac_cv_func_sem_open=yes"
-      "ac_cv_negative_eai=yes"
-      "apr_cv_gai_addrconfig=yes"
-      "ac_cv_o_nonblock_inherited=no"
-      "apr_cv_pthreads_lib=-lpthread"
-      "CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/cc"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.system == "i686-cygwin") [
-      # Including the Windows headers breaks unistd.h.
-      # Based on ftp://sourceware.org/pub/cygwin/release/libapr1/libapr1-1.3.8-2-src.tar.bz2
-      "ac_cv_header_windows_h=no"
-    ];
+  configureFlags = [
+    "--with-installbuilddir=${placeholder "dev"}/share/build"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # For cross builds, provide answers to the configure time tests.
+    # These answers are valid on x86_64-linux and aarch64-linux.
+    # TODO: provide all valid answers for BSD.
+    "ac_cv_file__dev_zero=yes"
+    "ac_cv_func_setpgrp_void=${lib.boolToYesNo (!stdenv.hostPlatform.isBSD)}"
+    "apr_cv_tcp_nodelay_with_cork=yes"
+    "ac_cv_define_PTHREAD_PROCESS_SHARED=yes"
+    "apr_cv_process_shared_works=yes"
+    "apr_cv_mutex_robust_shared=yes"
+    "ap_cv_atomic_builtins=yes"
+    "apr_cv_mutex_recursive=yes"
+    "apr_cv_epoll=yes"
+    "apr_cv_epoll_create1=yes"
+    "apr_cv_dup3=yes"
+    "apr_cv_accept4=yes"
+    "apr_cv_sock_cloexec=yes"
+    "ac_cv_struct_rlimit=yes"
+    "ac_cv_func_sem_open=yes"
+    "ac_cv_negative_eai=yes"
+    "apr_cv_gai_addrconfig=yes"
+    "ac_cv_o_nonblock_inherited=no"
+    "apr_cv_pthreads_lib=-lpthread"
+    "CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/cc"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.system == "i686-cygwin") [
+    # Including the Windows headers breaks unistd.h.
+    # Based on ftp://sourceware.org/pub/cygwin/release/libapr1/libapr1-1.3.8-2-src.tar.bz2
+    "ac_cv_header_windows_h=no"
+  ];
 
   # - Update libtool for macOS 11 support
   # - Regenerate for cross fix patch
@@ -74,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://apr.apache.org/";
     description = "Apache Portable Runtime library";
