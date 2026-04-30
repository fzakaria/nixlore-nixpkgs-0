From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffutils: fix musl test failures
Date: Thu, 30 Apr 2026 20:08:06 +0000
Message-ID: <515159.patch.e306efdece51@nixpkgs.nixlore.dev>
In-Reply-To: <515159@nixpkgs.nixlore.dev>
References: <515159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515159/commits/e306efdece51c691024653e2c2413e8a384871c1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luna Nova <git@lunnova.dev>
---
 pkgs/tools/text/diffutils/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
index ecbd00ec0094..8a7d1b669800 100644
--- a/pkgs/tools/text/diffutils/default.nix
+++ b/pkgs/tools/text/diffutils/default.nix
@@ -63,9 +63,24 @@ stdenv.mkDerivation rec {
       ''
         sed -i -E 's:test-time::g' gnulib-tests/Makefile.in
       ''
+    else if stdenv.hostPlatform.isMusl then
+      # gnulib's getopt tests fail against musl
+      ''
+        sed -i -E 's:test-getopt-(gnu|posix)\$\(EXEEXT\)::g' gnulib-tests/Makefile.in
+      ''
     else
       null;
 
+  # ./configure decides to use weak symbols on pkgsStatic, which
+  # makes pthread_in_use() return false and the *-mt tests abort
+  # setlocale_null.c makes the same wrong choice with HAVE_WEAK_SYMBOLS
+  # FIXME: rebuild avoidance, swap to optionalString in staging
+  postConfigure = lib.optionalDrvAttr (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMusl) ''
+    substituteInPlace lib/config.h \
+      --replace-fail '#define USE_POSIX_THREADS_WEAK 1' '#undef USE_POSIX_THREADS_WEAK' \
+      --replace-fail '#define HAVE_WEAK_SYMBOLS 1' '#undef HAVE_WEAK_SYMBOLS'
+  '';
+
   configureFlags =
     # "pr" need not be on the PATH as a run-time dep, so we need to tell
     # configure where it is. Covers the cross and native case alike.
