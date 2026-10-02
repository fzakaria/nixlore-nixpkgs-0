From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffutils: fix musl cross and static tests
Date: Fri, 02 Oct 2026 16:27:19 +0000
Message-ID: <569499.patch.84b9d9a696cf@nixpkgs.nixlore.dev>
In-Reply-To: <569499@nixpkgs.nixlore.dev>
References: <569499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569499/commits/84b9d9a696cf51a4d09607db26b026c4ceed2e55
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross configure cannot run the getopt probe, and the existing cache value incorrectly assumes that musl provides GNU-compatible getopt behavior.

The compiler wrapper also hides the static linker flag from configure, causing gnulib to incorrectly enable weak pthread references.

Set the corresponding configure cache values so that gnulib selects its getopt replacement and disables weak references for static musl builds. This keeps the full test suite enabled.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/by-name/di/diffutils/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffutils/package.nix b/pkgs/by-name/di/diffutils/package.nix
index ad36dd91eed9..a3d8d3125bd6 100644
--- a/pkgs/by-name/di/diffutils/package.nix
+++ b/pkgs/by-name/di/diffutils/package.nix
@@ -73,9 +73,12 @@ stdenv.mkDerivation (finalAttrs: {
     # configure where it is. Covers the cross and native case alike.
     lib.optional (coreutils != null) "PR_PROGRAM=${coreutils}/bin/pr"
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      "gl_cv_func_getopt_gnu=yes"
+      # Musl's getopt lacks GNU-compatible behavior, so use gnulib's replacement.
+      "gl_cv_func_getopt_gnu=${if stdenv.hostPlatform.isMusl then "no" else "yes"}"
       "gl_cv_func_strcasecmp_works=yes"
-    ];
+    ]
+    # The compiler wrapper hides its static linker flag from configure.
+    ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMusl) "gl_cv_have_weak=no";
 
   # Test failure on QEMU only (#300550)
   doCheck = !stdenv.buildPlatform.isRiscV64;
