From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] krb5: update upstream patch, revert rebuild avoidance
Date: Fri, 04 Dec 2026 11:45:12 +0000
Message-ID: <597473.patch.b94a9a1c252d@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/b94a9a1c252dd34b95c9e52972840d9858830719
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114512.2MaiglOG7RoUmWC9evizoFo2A-_gQct2oxoKbDIF6yU@z>

follow-up to 9a21f36133a46cf36a89f8e2ad769653c1def962.

while merging the pr, the maintainer rewrote the patch a bit, so pull
the new version. also, drop the rebuild avoidance as we're now pointing
at staging and not staging-next.

(cherry picked from commit f38169d6634f7423fd38cfb27414df539382cb50)
---
 ...pport-to-gssrpc-library-dependencies.patch | 42 +++++++++++++++++++
 pkgs/by-name/kr/krb5/package.nix              | 29 +++++++------
 ...pport-to-shared-library-dependencies.patch | 26 ------------
 3 files changed, 56 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch
 delete mode 100644 pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch

diff --git a/pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch b/pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch
new file mode 100644
index 000000000000..ea7282c447ed
--- /dev/null
+++ b/pkgs/by-name/kr/krb5/add-libkrb5support-to-gssrpc-library-dependencies.patch
@@ -0,0 +1,42 @@
+From 76d5e90c8a686235b27c6b3934f8295a9c619e5e Mon Sep 17 00:00:00 2001
+From: catalin-h <catalin.horghidan@gmail.com>
+Date: Thu, 12 Nov 2026 18:19:17 +0200
+Subject: [PATCH] Add libkrb5support to gssrpc library dependencies
+
+Commit 8aab893c6eb17125e1518f9926bc3593cf19303c added a libgssrpc
+dependency on libkrb5support for secure_getenv() on some platforms.
+Add it as a library dependency by using $(KRB5_BASE_LIBS) and
+$(KRB5_BASE_DEPLIBS).
+
+[ghudson@mit.edu: used KRB5_BASE variables; adjusted SHLIB_EXPDEPS as
+well as SHLIB_EXPLIBS; rewrote commit message]
+
+ticket: 9288 (new)
+tags: pullup
+target_version: 1.22-next
+---
+ lib/rpc/Makefile.in | 8 ++------
+ 1 file changed, 2 insertions(+), 6 deletions(-)
+
+diff --git a/lib/rpc/Makefile.in b/lib/rpc/Makefile.in
+index 39db2d3ce..01265d939 100644
+--- a/lib/rpc/Makefile.in
++++ b/lib/rpc/Makefile.in
+@@ -10,12 +10,8 @@ SUBDIRS=unit-test
+ LIBBASE=gssrpc
+ LIBMAJOR=4
+ LIBMINOR=2
+-SHLIB_EXPDEPS= \
+-	$(TOPLIBD)/libgssapi_krb5$(SHLIBEXT) \
+-	$(TOPLIBD)/libkrb5$(SHLIBEXT) \
+-	$(TOPLIBD)/libk5crypto$(SHLIBEXT) \
+-	$(COM_ERR_DEPLIB)
+-SHLIB_EXPLIBS=-lgssapi_krb5 -lkrb5 -lk5crypto $(COM_ERR_LIB) $(LIBS)
++SHLIB_EXPDEPS=$(GSS_DEPLIB) $(KRB5_BASE_DEPLIBS)
++SHLIB_EXPLIBS=$(GSS_LIBS) $(KRB5_BASE_LIBS)
+ RELDIR=rpc
+ 
+ SRCS = $(srcdir)/auth_none.c \
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index f05e18cf7216..1603c7743838 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -43,21 +43,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/pCvhEGtn6mwZLjlMHfO+3gqlvimgnawMdxUrxeJ/ws=";
   };
 
-  patches =
-    lib.optionals stdenv.hostPlatform.isFreeBSD [
-      (fetchpatch {
-        name = "fix-missing-ENODATA.patch";
-        url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
-        extraPrefix = "";
-        hash = "sha256-l8ev+WrDKbTqwgBRYhfJGELkCCE8mJTqVHFBvvCPvgE=";
-      })
-    ]
-    # Conditional to avoid causing mass rebuilds on Linux. Both glibc and Musl support `secure_getenv`.
-    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-      # krb5 1.22.3 uses `secure_getenv` if available and falls back when it’s not. Unfortunately, this fallback is not
-      # linked everywhere it’s needed in the build. See: https://github.com/krb5/krb5/pull/1564.
-      ./rpc-add-libkrb5support-to-shared-library-dependencies.patch
-    ];
+  patches = [
+    # krb5 1.22.3 uses `secure_getenv` if available and falls back when it’s not. Unfortunately, this fallback is not
+    # linked everywhere it’s needed in the build. See: https://github.com/krb5/krb5/pull/1564.
+    # vendored: https://github.com/krb5/krb5/commit/76d5e90c8a686235b27c6b3934f8295a9c619e5e
+    ./add-libkrb5support-to-gssrpc-library-dependencies.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    (fetchpatch {
+      name = "fix-missing-ENODATA.patch";
+      url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
+      extraPrefix = "";
+      hash = "sha256-l8ev+WrDKbTqwgBRYhfJGELkCCE8mJTqVHFBvvCPvgE=";
+    })
+  ];
 
   outputs = [
     "out"
diff --git a/pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch b/pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch
deleted file mode 100644
index e0cee5b71739..000000000000
--- a/pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 6c872777f0dceaf9f28992cb1c61d771c048cf1a Mon Sep 17 00:00:00 2001
-From: catalin-h <catalin.horghidan@gmail.com>
-Date: Thu, 12 Nov 2026 18:19:17 +0200
-Subject: [PATCH] build: rpc: add libkrb5support to shared library dependencies
-
-After a change in release 1.22.3 the libgssrpc build breaks when linking against an glibc older 2.17 as it requires support for secure_getenv. To compensate for the lack of secure_getenv, libkrb5support exports the in-house function k5_secure_getenv.
-The patch adds libkrb5support as a link dependency for libgssrpc.
----
- lib/rpc/Makefile.in | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/lib/rpc/Makefile.in b/lib/rpc/Makefile.in
-index 39db2d3ce9e..7658f4ff709 100644
---- a/lib/rpc/Makefile.in
-+++ b/lib/rpc/Makefile.in
-@@ -14,8 +14,9 @@ SHLIB_EXPDEPS= \
- 	$(TOPLIBD)/libgssapi_krb5$(SHLIBEXT) \
- 	$(TOPLIBD)/libkrb5$(SHLIBEXT) \
- 	$(TOPLIBD)/libk5crypto$(SHLIBEXT) \
-+	$(TOPLIBD)/libkrb5support$(SHLIBEXT) \
- 	$(COM_ERR_DEPLIB)
--SHLIB_EXPLIBS=-lgssapi_krb5 -lkrb5 -lk5crypto $(COM_ERR_LIB) $(LIBS)
-+SHLIB_EXPLIBS=-lgssapi_krb5 -lkrb5 -lk5crypto -lkrb5support $(COM_ERR_LIB) $(LIBS)
- RELDIR=rpc
- 
- SRCS = $(srcdir)/auth_none.c \
