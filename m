From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glib: remove obsolete Darwin patch
Date: Sun, 28 Jun 2026 16:45:02 +0000
Message-ID: <536363.patch.b799c7b11402@nixpkgs.nixlore.dev>
In-Reply-To: <536363@nixpkgs.nixlore.dev>
References: <536363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536363/commits/b799c7b11402caf17f3ad9be53c96ca1f86e69d5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib/darwin-compilation.patch | 24 -------------------
 pkgs/by-name/gl/glib/package.nix              |  5 +---
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glib/darwin-compilation.patch

diff --git a/pkgs/by-name/gl/glib/darwin-compilation.patch b/pkgs/by-name/gl/glib/darwin-compilation.patch
deleted file mode 100644
index f215eef798af..000000000000
--- a/pkgs/by-name/gl/glib/darwin-compilation.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Fix compilation on Mac OS X with gcc 4.8.
-
-diff -ru glib-2.40.0-orig/gio/gdummyfile.c glib-2.40.0/gio/gdummyfile.c
---- glib-2.40.0-orig/gio/gdummyfile.c   2014-02-03 18:40:41.000000000 +0100
-+++ glib-2.40.0/gio/gdummyfile.c        2014-07-15 10:58:31.000000000 +0200
-@@ -454,7 +454,8 @@
-   result = g_malloc (escaped_string_end - escaped_string + 1);
-        
-   out = result;
--  for (in = escaped_string; in < escaped_string_end; in++) 
-+  in = escaped_string;
-+  for (; in < escaped_string_end; in++) 
-     {
-       character = *in;
-       if (*in == '%') 
-@@ -551,6 +552,7 @@
-   
-   decoded->scheme = g_malloc (p - uri);
-   out = decoded->scheme;
--  for (in = uri; in < p - 1; in++)
-+  in = uri;
-+  for (; in < p - 1; in++)
-     *out++ = g_ascii_tolower (*in);
-   *out = 0;
diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index ab72587c7b56..bda3d4a4a09c 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -101,10 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      ./darwin-compilation.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isMusl [
+    lib.optionals stdenv.hostPlatform.isMusl [
       ./quark_init_on_demand.patch
       ./gobject_init_on_demand.patch
     ]
