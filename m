From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lib.systems: warn on usage of mingw aliases"
Date: Wed, 18 Nov 2026 10:22:24 +0000
Message-ID: <589872.patch.3d7d309b208d@nixpkgs.nixlore.dev>
In-Reply-To: <589872@nixpkgs.nixlore.dev>
References: <589872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589872/commits/3d7d309b208d26013937cc843a4f99cdac25f009
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke nixpkgs.release-checks due to abort-on-warn

> evaluation warning: mingw32 has been replaced by mingw-msvcrt-i686
---
 doc/stdenv/cross-compilation.chapter.md              |  2 +-
 lib/systems/examples.nix                             | 10 +++++-----
 nixos/tests/wine.nix                                 |  4 ++--
 pkgs/applications/emulators/wine/llvm-mingw.nix      |  2 +-
 pkgs/applications/emulators/wine/packages.nix        | 12 ++++++------
 pkgs/by-name/cl/cloudflared/tests.nix                |  4 ++--
 pkgs/by-name/co/comet-gog/package.nix                |  2 +-
 pkgs/by-name/dx/dxvk/package.nix                     |  4 ++--
 pkgs/by-name/fr/freetype/package.nix                 |  2 +-
 .../by-name/he/heroic-unwrapped/epic-integration.nix |  2 +-
 pkgs/by-name/li/ligolo-ng/package.nix                |  2 +-
 pkgs/by-name/me/me3/package.nix                      |  2 +-
 pkgs/by-name/vi/virt-v2v/package.nix                 |  2 +-
 pkgs/by-name/wi/winboat/package.nix                  |  2 +-
 pkgs/by-name/x2/x265/package.nix                     |  2 +-
 pkgs/test/cross/default.nix                          |  2 +-
 pkgs/top-level/release-haskell.nix                   |  4 ++--
 17 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 8989fb9f9c02..ea707ceba677 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -179,7 +179,7 @@ $ nix-shell -p qemu --run 'qemu-aarch64 ./result/bin/hello'
 Hello, world!
 ```
 
-The same pattern works for other targets by substituting the `pkgsCross.*` attribute and the emulator package (e.g. `wine` for `pkgsCross.mingw-msvcrt-x86_64`).
+The same pattern works for other targets by substituting the `pkgsCross.*` attribute and the emulator package (e.g. `wine` for `pkgsCross.mingwW64`).
 
 #### My package fails to find a binutils command (`cc`/`ar`/`ld` etc.) {#cross-qa-fails-to-find-binutils}
 Many packages assume that an unprefixed binutils (`cc`/`ar`/`ld` etc.) is available, but Nix doesn't provide one. It only provides a prefixed one, just as it only does for all the other binutils programs. It may be necessary to patch the package to fix the build system to use a prefix. For instance, instead of `cc`, use `${stdenv.cc.targetPrefix}cc`.
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index a5975dbcc044..88207cb845c1 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -368,11 +368,11 @@ rec {
   };
 
   # mingw-64 back compat
-  # TODO: remove in 27.05
-  mingw32 = lib.warnOnInstantiate "mingw32 has been replaced by mingw-msvcrt-i686" mingw-msvcrt-i686;
-  mingwW64 = lib.warnOnInstantiate "mingwW64 has been replaced by mingw-msvcrt-x86_64" mingw-msvcrt-x86_64;
-  ucrt64 = lib.warnOnInstantiate "ucrt64 has been replaced by mingw-ucrt-x86_64" mingw-ucrt-x86_64;
-  ucrtAarch64 = lib.warnOnInstantiate "ucrtAarch64 has been replaced by mingw-ucrt-aarch64" mingw-ucrt-aarch64;
+  # TODO: Warn after 26.05, and remove after 26.11.
+  mingw32 = mingw-msvcrt-i686;
+  mingwW64 = mingw-msvcrt-x86_64;
+  ucrt64 = mingw-ucrt-x86_64;
+  ucrtAarch64 = mingw-ucrt-aarch64;
 
   # Target the MSVC ABI
   x86_64-windows = {
diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index e1b0ebd3feae..dfb6d2fd1f7c 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -12,8 +12,8 @@ let
     optionalString
     ;
 
-  hello32 = "${pkgs.pkgsCross.mingw-msvcrt-i686.hello}/bin/hello.exe";
-  hello64 = "${pkgs.pkgsCross.mingw-msvcrt-x86_64.hello}/bin/hello.exe";
+  hello32 = "${pkgs.pkgsCross.mingw32.hello}/bin/hello.exe";
+  hello64 = "${pkgs.pkgsCross.mingwW64.hello}/bin/hello.exe";
 
   makeWineTest = packageSet: exes: variant: rec {
     name = "${packageSet}-${variant}";
diff --git a/pkgs/applications/emulators/wine/llvm-mingw.nix b/pkgs/applications/emulators/wine/llvm-mingw.nix
index 78ce2530b964..4434c3979900 100644
--- a/pkgs/applications/emulators/wine/llvm-mingw.nix
+++ b/pkgs/applications/emulators/wine/llvm-mingw.nix
@@ -7,7 +7,7 @@
   stdenv,
 }:
 
-# Used as a workaround for mingw-ucrt-aarch64.
+# Used as a workaround for ucrtAarch64.
 # compiler-rt due to pthread.h not being found during cross-build.
 
 let
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 160bf7e8536e..918046b464da 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -59,7 +59,7 @@ in
         ;
       pkgArches = [ pkgsi686Linux ];
       geckos = [ gecko32 ];
-      mingwGccs = with pkgsCross; [ mingw-msvcrt-i686.buildPackages.gcc ];
+      mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
       monos = [ mono ];
       platforms = [
         "i686-linux"
@@ -77,7 +77,7 @@ in
         if pkgs.stdenv.hostPlatform.isAarch64 then
           [ llvm-mingw ]
         else
-          with pkgsCross; [ mingw-msvcrt-x86_64.buildPackages.gcc ];
+          with pkgsCross; [ mingwW64.buildPackages.gcc ];
       geckos = [ gecko64 ];
       monos = [ mono ];
       configureFlags =
@@ -104,8 +104,8 @@ in
         gecko64
       ];
       mingwGccs = with pkgsCross; [
-        mingw-msvcrt-i686.buildPackages.gcc
-        mingw-msvcrt-x86_64.buildPackages.gcc
+        mingw32.buildPackages.gcc
+        mingwW64.buildPackages.gcc
       ];
       monos = [ mono ];
       buildScript = replaceVars ./builder-wow.sh {
@@ -132,8 +132,8 @@ in
         else
           with pkgsCross;
           [
-            mingw-msvcrt-i686.buildPackages.gcc
-            mingw-msvcrt-x86_64.buildPackages.gcc
+            mingw32.buildPackages.gcc
+            mingwW64.buildPackages.gcc
           ];
       geckos = [ gecko64 ];
       monos = [ mono ];
diff --git a/pkgs/by-name/cl/cloudflared/tests.nix b/pkgs/by-name/cl/cloudflared/tests.nix
index b56370b78412..7555af2b1f0d 100644
--- a/pkgs/by-name/cl/cloudflared/tests.nix
+++ b/pkgs/by-name/cl/cloudflared/tests.nix
@@ -39,7 +39,7 @@ in
     runCommand "cloudflared-${version}-runs-through-wine"
       {
         nativeBuildInputs = [ wine ];
-        exe = "${pkgsCross.mingw-msvcrt-i686.cloudflared}/bin/cloudflared.exe";
+        exe = "${pkgsCross.mingw32.cloudflared}/bin/cloudflared.exe";
       }
       ''
         export HOME="$(mktemp -d)"
@@ -52,7 +52,7 @@ in
     runCommand "cloudflared-${version}-runs-through-wine64"
       {
         nativeBuildInputs = [ wine64 ];
-        exe = "${pkgsCross.mingw-msvcrt-x86_64.cloudflared}/bin/cloudflared.exe";
+        exe = "${pkgsCross.mingwW64.cloudflared}/bin/cloudflared.exe";
       }
       ''
         export HOME="$(mktemp -d)"
diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 5f4bcc1fca56..43a62296b990 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nativeBuildInputs = [
       meson
       ninja
-      pkgsCross.mingw-msvcrt-x86_64.buildPackages.gcc
+      pkgsCross.mingwW64.buildPackages.gcc
     ];
 
     mesonFlags = [
diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index 65a1a3ebe2cf..fbb0669f9273 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -19,8 +19,8 @@ stdenvNoCC.mkDerivation (
         (final: prev: { threads = null; })
       ];
 
-    pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw-msvcrt-i686;
-    pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingw-msvcrt-x86_64;
+    pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw32;
+    pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingwW64;
 
     dxvk32 =
       if stdenvNoCC.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 0a6c98762ef0..1b8d467642f9 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # pkgsCross.mingw-msvcrt-x86_64.pkg-config doesn't build
+  # pkgsCross.mingwW64.pkg-config doesn't build
   # makeWrapper doesn't cross-compile to windows #120726
   postInstall = ''
     substituteInPlace $dev/bin/freetype-config \
diff --git a/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix b/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
index f48d39f94c0f..396e37c933c1 100644
--- a/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    pkgsCross.mingw-msvcrt-x86_64.buildPackages.gcc
+    pkgsCross.mingwW64.buildPackages.gcc
   ];
 
   cmakeFlags = [ (lib.cmakeFeature "CMAKE_TOOLCHAIN_FILE" "../windows.cmake") ];
diff --git a/pkgs/by-name/li/ligolo-ng/package.nix b/pkgs/by-name/li/ligolo-ng/package.nix
index 034802287801..bc045c1fd8c5 100644
--- a/pkgs/by-name/li/ligolo-ng/package.nix
+++ b/pkgs/by-name/li/ligolo-ng/package.nix
@@ -47,7 +47,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = {
-      win = pkgsCross.mingw-msvcrt-x86_64.ligolo-ng or null;
+      win = pkgsCross.mingwW64.ligolo-ng or null;
       linux64 = pkgsCross.gnu64.ligolo-ng or null;
     };
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
index 78b1d37d1411..85df9b19ab8d 100644
--- a/pkgs/by-name/me/me3/package.nix
+++ b/pkgs/by-name/me/me3/package.nix
@@ -55,7 +55,7 @@ let
     '';
   });
 
-  me3-windows = pkgsCross.mingw-msvcrt-x86_64.rustPlatform.buildRustPackage (final: {
+  me3-windows = pkgsCross.mingwW64.rustPlatform.buildRustPackage (final: {
     inherit cargoHash version src;
     pname = "me3-windows";
 
diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index 051b6c1fa24d..642f5e84b83f 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withWindowsGuestSupport ''
     ln -s "${virtio-win}" $out/share/virtio-win
-    ln -s "${pkgsCross.mingw-msvcrt-x86_64.rhsrvany}/bin/" $out/share/virt-tools
+    ln -s "${pkgsCross.mingwW64.rhsrvany}/bin/" $out/share/virt-tools
   '';
 
   env.PKG_CONFIG_BASH_COMPLETION_COMPLETIONSDIR = "${placeholder "out"}/share/bash-completion/completions";
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index 15fd63a34971..6136bc2b8b6b 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -47,7 +47,7 @@ buildNpmPackage (finalAttrs: {
   npmDepsHash = "sha256-38hDI0z3lrdSvMTUZAotIuT7Kt/NZcl8UdrYpum1i1M=";
   makeCacheWritable = true;
 
-  guest-server = pkgsCross.mingw-msvcrt-x86_64.callPackage ./guest-server.nix {
+  guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix {
     winboat = finalAttrs.finalPackage;
   };
   passthru = {
diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 9f1cd98a83e5..4a47737d6eaa 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "0.0" "${finalAttrs.version}"
   ''
   # There is broken and complicated logic when setting X265_LATEST_TAG for
-  # mingw-msvcrt-x86_64 builds. This bypasses the logic by setting it at the end of the
+  # mingwW64 builds. This bypasses the logic by setting it at the end of the
   # file
   + lib.optionalString stdenv.hostPlatform.isMinGW ''
     echo 'set(X265_LATEST_TAG "${finalAttrs.version}")' >> ./cmake/Version.cmake
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 9f1fab8a999b..b4a007fa17e2 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -198,7 +198,7 @@ let
     pkgs.pkgsCross.s390.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
-    pkgs.pkgsCross.mingw-msvcrt-x86_64.stdenv
+    pkgs.pkgsCross.mingwW64.stdenv
     # Uses the expression that is used by the most cross-compiled GHCs
     pkgs.pkgsCross.riscv64.haskell.compiler.native-bignum.ghc948
 
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 7c786506bf66..7f761442f852 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -454,8 +454,8 @@ let
               };
             };
 
-        mingw-ucrt-x86_64.haskell.packages.ghc912 = {
-          inherit (packagePlatforms pkgs.pkgsCross.mingw-ucrt-x86_64.haskell.packages.ghc912)
+        ucrt64.haskell.packages.ghc912 = {
+          inherit (packagePlatforms pkgs.pkgsCross.ucrt64.haskell.packages.ghc912)
             ghc
             # hello # executables don't build yet
             microlens
