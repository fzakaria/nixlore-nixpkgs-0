From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mkl-gnulibs: restrict to Linux, fix dlopen test, note blas.override limitation
Date: Tue, 07 Jul 2026 14:14:25 +0000
Message-ID: <539283.patch.1eed78e6a8c0@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283/commits/1eed78e6a8c00c72e7b8c35c2e2735765e6898c9
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses remaining review feedback on PR #539283:
- meta.platforms is Linux-only, since the postFixup hardcodes .so
  extensions and works around a libgomp/libiomp5 conflict that doesn't
  exist on Darwin.
- test.c's dlopen probe for libiomp5.so was missing a load mode, so it
  always returned NULL for the wrong reason; add RTLD_LAZY.
- document that libmkl_rt.so.2 is a linker script rather than a real
  ELF .so, so mkl-gnulibs can't be used as a blasProvider for the
  generic blas package.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/mk/mkl-gnulibs/package.nix | 13 +++++++++++++
 pkgs/by-name/mk/mkl-gnulibs/test/test.c |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
index 5039014b5d97..cd4c613bce95 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/package.nix
+++ b/pkgs/by-name/mk/mkl-gnulibs/package.nix
@@ -12,6 +12,12 @@
 # Also, we must delete the libtbb.so in mkl as it ends up being used in rtech,
 # whilst we want the separate version that we compile against which does
 # have headers.
+#
+# Note: libmkl_rt.so.2 here is a GNU ld linker script (see libmkl_rt.so.in),
+# not a real ELF shared object, so it only works for build-time linking
+# (e.g. via -lmkl_rt or the mkl_rt.pc file). This means mkl-gnulibs cannot be
+# used as `blas.override { blasProvider = mkl-gnulibs; }` — that expects a
+# real .so it can `patchelf` at runtime.
 mkl.overrideAttrs (
   finalAttrs: o: {
     strictDeps = true;
@@ -39,6 +45,13 @@ mkl.overrideAttrs (
       substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl_rt.pc
     '';
 
+    # The postFixup above hardcodes .so extensions and relies on a Linux-only
+    # OpenMP conflict (libgomp vs libiomp5), so this only makes sense on Linux,
+    # unlike vanilla mkl which also supports Darwin.
+    meta = (o.meta or { }) // {
+      platforms = [ "x86_64-linux" ];
+    };
+
     passthru = (o.passthru or { }) // {
       isILP64 = false;
       implementation = "mkl";
diff --git a/pkgs/by-name/mk/mkl-gnulibs/test/test.c b/pkgs/by-name/mk/mkl-gnulibs/test/test.c
index 2e594abc62d4..8f930fbe056f 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/test/test.c
+++ b/pkgs/by-name/mk/mkl-gnulibs/test/test.c
@@ -18,7 +18,7 @@ int main()
 
     /* Verify Intel OpenMP is NOT loaded — its presence alongside libgomp causes the conflict
        that mkl-gnulibs exists to prevent */
-    assert(dlopen("libiomp5.so", RTLD_NOLOAD) == NULL);
+    assert(dlopen("libiomp5.so", RTLD_NOLOAD | RTLD_LAZY) == NULL);
 
     return 0;
 }
