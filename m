From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] krb5: fix missing symbol error on non-glibc platforms
Date: Sun, 15 Nov 2026 18:23:34 +0000
Message-ID: <588691.patch.bddef3981e93@nixpkgs.nixlore.dev>
In-Reply-To: <588691@nixpkgs.nixlore.dev>
References: <588691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588691/commits/bddef3981e935f0eba47402c7d3212ebc33aee75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

krb5 1.22.3 uses `secure_getenv` when supported by libc (currently only
glibc 2.17 and newer), falling back when it’s not available.
Unfortunately, the fallback is not linked everywhere it’s needed,
causing build failures on Darwin and most other non-glibc platforms.

(cherry picked from commit 9a21f36133a46cf36a89f8e2ad769653c1def962)
---
 pkgs/by-name/kr/krb5/package.nix              | 23 ++++++++++------
 ...pport-to-shared-library-dependencies.patch | 26 +++++++++++++++++++
 2 files changed, 41 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 5374f285bcc4..ca645833b02b 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -43,14 +43,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/pCvhEGtn6mwZLjlMHfO+3gqlvimgnawMdxUrxeJ/ws=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
-    (fetchpatch {
-      name = "fix-missing-ENODATA.patch";
-      url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
-      extraPrefix = "";
-      hash = "sha256-l8ev+WrDKbTqwgBRYhfJGELkCCE8mJTqVHFBvvCPvgE=";
-    })
-  ];
+  patches =
+    lib.optionals stdenv.hostPlatform.isFreeBSD [
+      (fetchpatch {
+        name = "fix-missing-ENODATA.patch";
+        url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
+        extraPrefix = "";
+        hash = "sha256-l8ev+WrDKbTqwgBRYhfJGELkCCE8mJTqVHFBvvCPvgE=";
+      })
+    ]
+    # Conditional to avoid causing mass rebuilds on Linux. Both glibc and Musl support `secure_getenv`.
+    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+      # krb5 1.22.3 uses `secure_getenv` if available and falls back when it’s not. Unfortunately, this fallback is not
+      # linked everywhere it’s needed in the build. See: https://github.com/krb5/krb5/pull/1564.
+      ./rpc-add-libkrb5support-to-shared-library-dependencies.patch
+    ];
 
   outputs = [
     "out"
diff --git a/pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch b/pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch
new file mode 100644
index 000000000000..e0cee5b71739
--- /dev/null
+++ b/pkgs/by-name/kr/krb5/rpc-add-libkrb5support-to-shared-library-dependencies.patch
@@ -0,0 +1,26 @@
+From 6c872777f0dceaf9f28992cb1c61d771c048cf1a Mon Sep 17 00:00:00 2001
+From: catalin-h <catalin.horghidan@gmail.com>
+Date: Thu, 12 Nov 2026 18:19:17 +0200
+Subject: [PATCH] build: rpc: add libkrb5support to shared library dependencies
+
+After a change in release 1.22.3 the libgssrpc build breaks when linking against an glibc older 2.17 as it requires support for secure_getenv. To compensate for the lack of secure_getenv, libkrb5support exports the in-house function k5_secure_getenv.
+The patch adds libkrb5support as a link dependency for libgssrpc.
+---
+ lib/rpc/Makefile.in | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/lib/rpc/Makefile.in b/lib/rpc/Makefile.in
+index 39db2d3ce9e..7658f4ff709 100644
+--- a/lib/rpc/Makefile.in
++++ b/lib/rpc/Makefile.in
+@@ -14,8 +14,9 @@ SHLIB_EXPDEPS= \
+ 	$(TOPLIBD)/libgssapi_krb5$(SHLIBEXT) \
+ 	$(TOPLIBD)/libkrb5$(SHLIBEXT) \
+ 	$(TOPLIBD)/libk5crypto$(SHLIBEXT) \
++	$(TOPLIBD)/libkrb5support$(SHLIBEXT) \
+ 	$(COM_ERR_DEPLIB)
+-SHLIB_EXPLIBS=-lgssapi_krb5 -lkrb5 -lk5crypto $(COM_ERR_LIB) $(LIBS)
++SHLIB_EXPLIBS=-lgssapi_krb5 -lkrb5 -lk5crypto -lkrb5support $(COM_ERR_LIB) $(LIBS)
+ RELDIR=rpc
+ 
+ SRCS = $(srcdir)/auth_none.c \
