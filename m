From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] chickenPackages.chickenEggs: fix cross-compilation
Date: Fri, 09 Oct 2026 04:39:26 +0000
Message-ID: <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984/commits/fc6fcb09e782a97e507c107496cb2b706d1c013f
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bind: upstream builds the egg's components only for the host, for
compiling against, which leaves it empty when cross-compiling, yet the
eggs using it load it at run time, so it is built for the target, too.

crypt: the build script cannot run its probe of the hash types crypt()
supports when cross-compiling, so they are forced to those libxcrypt is
built with, taken from its enabledCryptSchemeIds, which is what the
probe finds natively. This also avoids the build script's fallback for
cross-compiling, which reports providing all of them with pp, which it
does not import. It also compiles the import library for the build
platform, which the compiler for the target cannot do, and which is
built separately anyway.

libyaml: mark broken on ARM outside of Darwin. The bindings pass
pointers for the va_list arguments of libfyaml, which only works where
va_list is one.
---
 .../compilers/chicken/5/overrides.nix         | 49 ++++++++++++++++++-
 .../compilers/chicken/6/overrides.nix         | 13 +++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 0e066f8fc997..585d2c47084e 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -37,6 +37,18 @@ let
   };
 in
 {
+  # Upstream builds its components only for the host, for compiling against,
+  # which leaves it empty when cross-compiling, yet the eggs using it load it
+  # at run time, so it is built for the target, too.
+  bind =
+    old:
+    lib.optionalAttrs (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) {
+      postPatch = (old.postPatch or "") + ''
+        substituteInPlace bind.egg \
+          --replace-fail "(host" "" \
+          --replace-fail "(component-dependencies bind-translator)))))" "(component-dependencies bind-translator))))"
+      '';
+    };
   breadline = addToBuildInputs pkgs.readline;
   blas = addToBuildInputsWithPkgConfig pkgs.blas;
   blosc = addToBuildInputs pkgs.c-blosc;
@@ -49,7 +61,37 @@ in
       srfi-13
     ]) old);
   cmark = addToBuildInputs pkgs.cmark;
-  crypt = addToBuildInputs pkgs.libxcrypt;
+  crypt =
+    old:
+    (addToBuildInputs pkgs.libxcrypt old)
+    # When cross-compiling, the build script cannot run its probe of which hash
+    # types crypt() supports, so they are forced to those libxcrypt is built
+    # with, which the probe would find. The DES ones have no scheme id, so the
+    # egg always provides those.
+    // lib.optionalAttrs (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) {
+      env =
+        let
+          hashTypes = {
+            "2a" = "blowfish";
+            "6" = "sha512";
+            "5" = "sha256";
+            "1" = "md5";
+          };
+        in
+        old.env
+        // {
+          FORCE_CRYPT_HASHTYPES = toString (
+            map (id: hashTypes.${id}) (lib.filter (id: hashTypes ? ${id}) pkgs.libxcrypt.enabledCryptSchemeIds)
+          );
+        };
+      # The build script also compiles the import library for the build
+      # platform, which the compiler for the target cannot do; the one for the
+      # target is built separately anyway.
+      postPatch = (old.postPatch or "") + ''
+        substituteInPlace build-crypt.scm \
+          --replace-fail '(compile-file "crypt.import.scm" #:options `("-s" "-O2"))' ""
+      '';
+    };
   epoxy =
     old:
     (addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy old)
@@ -129,6 +171,11 @@ in
   leveldb = addToBuildInputs pkgs.leveldb;
   libyaml = old: {
     env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
+    # The bindings pass pointers for the va_list arguments of libfyaml, which
+    # only works where va_list is one, unlike on ARM outside of Darwin.
+    meta = old.meta // {
+      broken = stdenv.hostPlatform.isAarch && !stdenv.hostPlatform.isDarwin;
+    };
   };
   lmdb-ht = addToBuildInputs pkgs.lmdb;
   magic = addToBuildInputs pkgs.file;
diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
index 3b855657e157..16d64c96f318 100644
--- a/pkgs/development/compilers/chicken/6/overrides.nix
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -22,6 +22,19 @@ let
   brokenOnDarwin = addMetaAttrs { broken = stdenv.hostPlatform.isDarwin; };
 in
 {
+  # Upstream builds its components only for the host, for compiling against,
+  # which leaves it empty when cross-compiling, yet the eggs using it load it
+  # at run time, so it is built for the target, too.
+  bind =
+    old:
+    lib.optionalAttrs (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) {
+      postPatch = (old.postPatch or "") + ''
+        substituteInPlace bind.egg \
+          --replace-fail "(host" "" \
+          --replace-fail "(component-dependencies bind-translator)))))" "(component-dependencies bind-translator))))"
+      '';
+    };
+
   # Eggs binding to a native library.
   blas = addToBuildInputsWithPkgConfig pkgs.blas;
   breadline = addToBuildInputs pkgs.readline;
