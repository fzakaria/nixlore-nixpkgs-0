From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] pspp: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:13 +0000
Message-ID: <566094.patch.09d8101a4f93@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/09d8101a4f93956ee920a308c8dde6f11ca68764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344181613
---
 pkgs/by-name/ps/pspp/fix-glibc-2.42.patch | 29 +++++++++++++++++++++++
 pkgs/by-name/ps/pspp/package.nix          |  7 ++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ps/pspp/fix-glibc-2.42.patch

diff --git a/pkgs/by-name/ps/pspp/fix-glibc-2.42.patch b/pkgs/by-name/ps/pspp/fix-glibc-2.42.patch
new file mode 100644
index 000000000000..8bf84cc53a94
--- /dev/null
+++ b/pkgs/by-name/ps/pspp/fix-glibc-2.42.patch
@@ -0,0 +1,29 @@
+diff --git a/gl/stdlib.in.h b/gl/stdlib.in.h
+index bef0aaa..b2e19c3 100644
+--- a/gl/stdlib.in.h
++++ b/gl/stdlib.in.h
+@@ -223,7 +223,7 @@ _GL_INLINE_HEADER_BEGIN
+ 
+ 
+ /* Declarations for ISO C N3322.  */
+-#if defined __GNUC__ && __GNUC__ >= 15 && !defined __clang__
++#if defined __GNUC__ && __GNUC__ >= 15 && !defined __clang__ && !defined(bsearch)
+ _GL_EXTERN_C void *bsearch (const void *__key,
+                             const void *__base, size_t __nmemb, size_t __size,
+                             int (*__compare) (const void *, const void *))
+diff --git a/gl/wchar.in.h b/gl/wchar.in.h
+index ab602a2..a2aa597 100644
+--- a/gl/wchar.in.h
++++ b/gl/wchar.in.h
+@@ -301,9 +301,11 @@ _GL_EXTERN_C int wcsncmp (const wchar_t *__s1, const wchar_t *__s2, size_t __n)
+   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
+   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
+ # ifndef __cplusplus
++# if !defined(wmemchr)
+ _GL_EXTERN_C wchar_t *wmemchr (const wchar_t *__s, wchar_t __wc, size_t __n)
+   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
+ # endif
++# endif
+ _GL_EXTERN_C wchar_t *wmemset (wchar_t *__s, wchar_t __wc, size_t __n)
+ # if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
+   _GL_ATTRIBUTE_NOTHROW
diff --git a/pkgs/by-name/ps/pspp/package.nix b/pkgs/by-name/ps/pspp/package.nix
index 7585269dc3d5..0cfad65068fd 100644
--- a/pkgs/by-name/ps/pspp/package.nix
+++ b/pkgs/by-name/ps/pspp/package.nix
@@ -55,10 +55,17 @@ stdenv.mkDerivation rec {
     iconv
   ];
 
+  patches = [
+    ./fix-glibc-2.42.patch
+  ];
+
   env = {
     C_INCLUDE_PATH =
       "${libxml2.dev}/include/libxml2/:" + lib.makeSearchPathOutput "dev" "include" buildInputs;
     LIBRARY_PATH = lib.makeLibraryPath buildInputs;
+
+    # fix build w/ glibc-2.44
+    NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
   };
 
   doCheck = false;
