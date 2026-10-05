From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc94: fix `gcc-16 `build
Date: Mon, 05 Oct 2026 06:10:55 +0000
Message-ID: <570397.patch.8b00d3fc50d2@nixpkgs.nixlore.dev>
In-Reply-To: <570397@nixpkgs.nixlore.dev>
References: <570397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570397/commits/8b00d3fc50d2b495edd4412c72156990fd9c8935
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-16` upsets `autoconf` check for `const` and breaks `ghc-9.4` as
https://hydra.nixos.org/build/347114533:

```
libraries/unix/System/Posix/Signals.hsc:382:60: error:
    • Couldn't match type: IO ()
                     with: ForeignPtr Word8 -> IO ()
      Expected: HandlerFun
        Actual: IO ()
    • In the expression: action
      In the first argument of ‘Just’, namely ‘(action, dyn)’
      In the second argument of ‘setHandler’, namely
        ‘(Just (action, dyn))’
```
---
 .../compilers/ghc/common-make-native-bignum.nix  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 80f651a912f2..ad691d9f5247 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -301,6 +301,15 @@ stdenv.mkDerivation (
         stripLen = 1;
         extraPrefix = "libraries/unix/";
       })
+      # Fix build with gcc16 where `const` is not detected.
+      # https://github.com/haskell/unix/pull/371
+      (fetchpatch {
+        name = "unix-AC_C_CONST-drop.patch";
+        url = "https://github.com/haskell/unix/commit/1e4183114d4bde7a343803ae11ebbe6763a81ad2.patch";
+        hash = "sha256-ZeIeX4mX5qO0AwT8ASO25ZQXjcTICPfyy5MYw5CJ9sw=";
+        stripLen = 1;
+        extraPrefix = "libraries/unix/";
+      })
 
       # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129 krank:ignore-line
       ./docs-sphinx-7.patch
@@ -395,6 +404,13 @@ stdenv.mkDerivation (
 
     postPatch = "patchShebangs .";
 
+    # libraries/unix/configure.ac patch requires ./configure refresh
+    postAutoreconf = ''
+      pushd libraries/unix
+      autoconf
+      popd
+    '';
+
     # GHC is a bit confused on its cross terminology.
     # TODO(@sternenseemann): investigate coreutils dependencies and pass absolute paths
     preConfigure = ''
