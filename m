From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gfortran:_disable_`-Werror`_on_non=E2=80=90GCC_plat?= =?utf-8?q?forms_for_now?=
Date: Fri, 08 Aug 2025 15:28:46 +0000
Message-ID: <432030.patch.0314e8819e27@nixpkgs.nixlore.dev>
In-Reply-To: <432030@nixpkgs.nixlore.dev>
References: <432030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432030/commits/0314e8819e279fc4116f2be83fa2d2e35ce95e39
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/configure-flags.nix  | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 7afc8ca9079f..1b5215115e36 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -299,11 +299,24 @@ let
         [
           "--disable-libsanitizer"
         ]
-    ++ lib.optionals targetPlatform.isAlpha [
-      # Workaround build failures like:
-      #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
-      "--disable-werror"
-    ];
+    ++
+      lib.optionals
+        (
+          # The build extracts `-fmacro-prefix-map` options from
+          # `cc-wrapper` and passes them along to the built Fortran
+          # compiler, which prints warnings about them, which breaks
+          # the build.
+          #
+          # TODO: Someone please fix this to do things that make sense.
+          (!stdenv.cc.isGNU && langFortran)
+
+          # Workaround build failures like:
+          #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
+          || targetPlatform.isAlpha
+        )
+        [
+          "--disable-werror"
+        ];
 
 in
 configureFlags
