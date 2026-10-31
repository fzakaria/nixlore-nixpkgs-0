From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffutils: fix pkgsStatic build
Date: Sat, 31 Oct 2026 00:41:16 +0000
Message-ID: <581205.patch.565622a14a3d@nixpkgs.nixlore.dev>
In-Reply-To: <581205@nixpkgs.nixlore.dev>
References: <581205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581205/commits/565622a14a3d312ae83a8ef0da3b2c3d424c9b13
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnulib's threadlib only disables weak symbols for static builds when it
sees -static in LDFLAGS. Our cc-wrapper injects -static via
NIX_CFLAGS_LINK, while pkgsStatic is a cross build so the runtime probe
is skipped and gl_cv_have_weak is then assumed to be set as yes. The
weak pthread_create etc. references then resolve to NULL.

Fixes #580949
---
 pkgs/by-name/di/diffutils/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/di/diffutils/package.nix b/pkgs/by-name/di/diffutils/package.nix
index 7fba0dc6df86..09d244beb351 100644
--- a/pkgs/by-name/di/diffutils/package.nix
+++ b/pkgs/by-name/di/diffutils/package.nix
@@ -77,6 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       "gl_cv_func_strcasecmp_works=yes"
+    ]
+    # gnulib only detects static linking via `-static` in LDFLAGS, but our
+    # wrapper injects it through NIX_CFLAGS_LINK. Weak pthread references then
+    # resolve to NULL, breaking the multithreaded gnulib tests.
+    ++ lib.optionals stdenv.hostPlatform.isStatic [
+      "gl_cv_have_weak=no"
     ];
 
   # Test failure on QEMU only (#300550)
