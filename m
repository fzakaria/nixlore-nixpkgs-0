From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] haskell.compiler.ghc946: remove left-over patch
Date: Sat, 06 Sep 2025 12:41:09 +0000
Message-ID: <440659.patch.b03a4b0b5183@nixpkgs.nixlore.dev>
In-Reply-To: <440659@nixpkgs.nixlore.dev>
References: <440659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440659/commits/b03a4b0b5183ea76c249847c82f241c07d7ce873
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was specific to GHC 9.4.6 and should have been dropped in
95c179f9fbe0178a6d96cf0c1e3e06566d90aa29 as well.

(cherry picked from commit 7edc323045c293ae5e8c22db42bc17771724e8e8)
---
 .../ghc/9.4.6-bytestring-posix-source.patch       | 15 ---------------
 .../compilers/ghc/common-make-native-bignum.nix   |  6 ------
 2 files changed, 21 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.4.6-bytestring-posix-source.patch

diff --git a/pkgs/development/compilers/ghc/9.4.6-bytestring-posix-source.patch b/pkgs/development/compilers/ghc/9.4.6-bytestring-posix-source.patch
deleted file mode 100644
index 644ab295191f..000000000000
--- a/pkgs/development/compilers/ghc/9.4.6-bytestring-posix-source.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Make sure that the appropriate feature flags are set when
-Rts.h is included, so that clockid_t is defined.
-
-diff --git a/cbits/is-valid-utf8.c b/cbits/is-valid-utf8.c
-index 01b3b41..c69596a 100644
---- a/libraries/bytestring/cbits/is-valid-utf8.c
-+++ b/libraries/bytestring/cbits/is-valid-utf8.c
-@@ -29,6 +29,7 @@ SUCH DAMAGE.
- */
- #pragma GCC push_options
- #pragma GCC optimize("-O2")
-+#include "rts/PosixSource.h"
- #include <stdbool.h>
- #include <stddef.h>
- #include <stdint.h>
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 9b9d386ecdb1..b9d0b58832d3 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -410,12 +410,6 @@ stdenv.mkDerivation (
       })
     ]
 
-    ++ lib.optionals (version == "9.4.6") [
-      # Work around a type not being defined when including Rts.h in bytestring's cbits
-      # due to missing feature macros. See https://gitlab.haskell.org/ghc/ghc/-/issues/23810.
-      ./9.4.6-bytestring-posix-source.patch
-    ]
-
     ++ lib.optionals (stdenv.targetPlatform.isDarwin && stdenv.targetPlatform.isAarch64) [
       # Prevent the paths module from emitting symbols that we don't use
       # when building with separate outputs.
