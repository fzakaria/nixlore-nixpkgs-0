From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wol: Fix build for gcc 15
Date: Thu, 01 Jan 2026 19:19:39 +0000
Message-ID: <475995.patch.e7ed88774398@nixpkgs.nixlore.dev>
In-Reply-To: <475995@nixpkgs.nixlore.dev>
References: <475995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475995/commits/e7ed887743980c4098e80ae5a3ae6554787e51dc
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
---
 pkgs/by-name/wo/wol/gcc-15.patch | 19 +++++++++++++++++++
 pkgs/by-name/wo/wol/package.nix  |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/wo/wol/gcc-15.patch

diff --git a/pkgs/by-name/wo/wol/gcc-15.patch b/pkgs/by-name/wo/wol/gcc-15.patch
new file mode 100644
index 000000000000..9c4ea9e95af3
--- /dev/null
+++ b/pkgs/by-name/wo/wol/gcc-15.patch
@@ -0,0 +1,19 @@
+diff --git a/lib/realloc.c b/lib/realloc.c
+index d0d3e4a..6e9e539 100644
+--- a/lib/realloc.c
++++ b/lib/realloc.c
+@@ -24,8 +24,12 @@
+ 
+ #include <sys/types.h>
+ 
+-char *malloc ();
+-char *realloc ();
++#if STDC_HEADERS
++# include <stdlib.h>
++#else
++void *malloc ();
++void *realloc ();
++#endif
+ 
+ /* Change the size of an allocated block of memory P to N bytes,
+    with error checking.  If N is zero, change it to 1.  If P is NULL,
diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
index 363c9431cfee..af7a0450491a 100644
--- a/pkgs/by-name/wo/wol/package.nix
+++ b/pkgs/by-name/wo/wol/package.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./gcc-14.patch
+    ./gcc-15.patch
     ./macos-10_7-getline.patch
   ];
 
