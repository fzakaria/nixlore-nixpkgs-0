From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Make libsingular loadable on darwin+aarch64
Date: Sun, 12 Jul 2026 04:33:58 +0000
Message-ID: <540947.patch.952d209eafa9@nixpkgs.nixlore.dev>
In-Reply-To: <540947@nixpkgs.nixlore.dev>
References: <540947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540947/commits/952d209eafa9e007147f37f09629346426d8debd
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/singular/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
index 6f0fc2f5cb6f..e8c449cc0f1e 100644
--- a/pkgs/by-name/si/singular/package.nix
+++ b/pkgs/by-name/si/singular/package.nix
@@ -72,7 +72,15 @@ stdenv.mkDerivation rec {
     # ld: file not found: @rpath/libquadmath.0.dylib
     substituteInPlace m4/p-procs.m4 \
       --replace-fail "-flat_namespace" ""
-
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    # In xalloc fallback mode libSingular must record a real dependency on
+    # libomalloc instead of relying on unresolved flat-namespace lookups.
+    substituteInPlace Singular/Makefile.am \
+      --replace-fail 'libSingular_la_LDFLAGS    =$(SINGULAR_LDFLAGS) ''${USEPPROCSDYNAMICLDFLAGS} ''${USEPPROCSDYNAMICLD} -release ''${PACKAGE_VERSION} $(CCLUSTER_LIBS) ''${PTHREAD_LDFLAGS}' 'libSingular_la_LDFLAGS    =$(SINGULAR_LDFLAGS) -release ''${PACKAGE_VERSION} $(CCLUSTER_LIBS) ''${PTHREAD_LDFLAGS}' \
+      --replace-fail 'libSingular_la_LIBADD     =''${USEPPROCSDYNAMICLDFLAGS} ''${USEPPROCSDYNAMICLD} ''${BUILTIN_FLAGS} ''${top_builddir}/kernel/libkernel.la ''${PTHREAD_LIBS}' 'libSingular_la_LIBADD     =''${BUILTIN_FLAGS} ''${top_builddir}/kernel/libkernel.la ''${OMALLOC_LIBS} ''${PTHREAD_LIBS}'
+  ''
+  + ''
     patchShebangs .
   '';
 
@@ -141,7 +149,7 @@ stdenv.mkDerivation rec {
     make install
   ''
   + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-    install -Dm644 ${src}/omalloc/xalloc.h $out/include/omalloc/xalloc.h
+    install -Dm644 omalloc/xalloc.h $out/include/omalloc/xalloc.h
   ''
   + lib.optionalString enableDocs ''
     # Sage uses singular.info, which is not installed by default
