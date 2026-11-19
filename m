From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: migrate mingw aliases to actual mingw platforms
Date: Thu, 19 Nov 2026 15:37:23 +0000
Message-ID: <590502.patch.ba68bdf1737b@nixpkgs.nixlore.dev>
In-Reply-To: <590502@nixpkgs.nixlore.dev>
References: <590502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590502/commits/ba68bdf1737bc2ed21c04aa519e082adf01fb476
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: glm-5.3-flash
---
 doc/stdenv/cross-compilation.chapter.md       |  2 +-
 nixos/tests/wine.nix                          |  4 +--
 .../emulators/wine/llvm-mingw.nix             |  2 +-
 pkgs/applications/emulators/wine/packages.nix | 12 ++++-----
 pkgs/by-name/cl/cloudflared/tests.nix         |  4 +--
 pkgs/by-name/co/comet-gog/package.nix         |  2 +-
 pkgs/by-name/dx/dxvk/package.nix              |  4 +--
 pkgs/by-name/fr/freetype/package.nix          |  2 +-
 .../he/heroic-unwrapped/epic-integration.nix  |  2 +-
 pkgs/by-name/li/ligolo-ng/package.nix         |  2 +-
 pkgs/by-name/me/me3/package.nix               |  2 +-
 pkgs/by-name/vi/virt-v2v/package.nix          |  2 +-
 pkgs/by-name/wi/winboat/package.nix           |  2 +-
 pkgs/by-name/x2/x265/package.nix              |  2 +-
 pkgs/test/cross/default.nix                   | 27 +++++++++++++------
 pkgs/top-level/release-haskell.nix            |  4 +--
 16 files changed, 43 insertions(+), 32 deletions(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index ea707ceba677..8989fb9f9c02 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -179,7 +179,7 @@ $ nix-shell -p qemu --run 'qemu-aarch64 ./result/bin/hello'
 Hello, world!
 ```
 
-The same pattern works for other targets by substituting the `pkgsCross.*` attribute and the emulator package (e.g. `wine` for `pkgsCross.mingwW64`).
+The same pattern works for other targets by substituting the `pkgsCross.*` attribute and the emulator package (e.g. `wine` for `pkgsCross.mingw-msvcrt-x86_64`).
 
 #### My package fails to find a binutils command (`cc`/`ar`/`ld` etc.) {#cross-qa-fails-to-find-binutils}
 Many packages assume that an unprefixed binutils (`cc`/`ar`/`ld` etc.) is available, but Nix doesn't provide one. It only provides a prefixed one, just as it only does for all the other binutils programs. It may be necessary to patch the package to fix the build system to use a prefix. For instance, instead of `cc`, use `${stdenv.cc.targetPrefix}cc`.
diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index dfb6d2fd1f7c..e1b0ebd3feae 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -12,8 +12,8 @@ let
     optionalString
     ;
 
-  hello32 = "${pkgs.pkgsCross.mingw32.hello}/bin/hello.exe";
-  hello64 = "${pkgs.pkgsCross.mingwW64.hello}/bin/hello.exe";
+  hello32 = "${pkgs.pkgsCross.mingw-msvcrt-i686.hello}/bin/hello.exe";
+  hello64 = "${pkgs.pkgsCross.mingw-msvcrt-x86_64.hello}/bin/hello.exe";
 
   makeWineTest = packageSet: exes: variant: rec {
     name = "${packageSet}-${variant}";
diff --git a/pkgs/applications/emulators/wine/llvm-mingw.nix b/pkgs/applications/emulators/wine/llvm-mingw.nix
index 4434c3979900..78ce2530b964 100644
--- a/pkgs/applications/emulators/wine/llvm-mingw.nix
+++ b/pkgs/applications/emulators/wine/llvm-mingw.nix
@@ -7,7 +7,7 @@
   stdenv,
 }:
 
-# Used as a workaround for ucrtAarch64.
+# Used as a workaround for mingw-ucrt-aarch64.
 # compiler-rt due to pthread.h not being found during cross-build.
 
 let
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 918046b464da..160bf7e8536e 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -59,7 +59,7 @@ in
         ;
       pkgArches = [ pkgsi686Linux ];
       geckos = [ gecko32 ];
-      mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
+      mingwGccs = with pkgsCross; [ mingw-msvcrt-i686.buildPackages.gcc ];
       monos = [ mono ];
       platforms = [
         "i686-linux"
@@ -77,7 +77,7 @@ in
         if pkgs.stdenv.hostPlatform.isAarch64 then
           [ llvm-mingw ]
         else
-          with pkgsCross; [ mingwW64.buildPackages.gcc ];
+          with pkgsCross; [ mingw-msvcrt-x86_64.buildPackages.gcc ];
       geckos = [ gecko64 ];
       monos = [ mono ];
       configureFlags =
@@ -104,8 +104,8 @@ in
         gecko64
       ];
       mingwGccs = with pkgsCross; [
-        mingw32.buildPackages.gcc
-        mingwW64.buildPackages.gcc
+        mingw-msvcrt-i686.buildPackages.gcc
+        mingw-msvcrt-x86_64.buildPackages.gcc
       ];
       monos = [ mono ];
       buildScript = replaceVars ./builder-wow.sh {
@@ -132,8 +132,8 @@ in
         else
           with pkgsCross;
           [
-            mingw32.buildPackages.gcc
-            mingwW64.buildPackages.gcc
+            mingw-msvcrt-i686.buildPackages.gcc
+            mingw-msvcrt-x86_64.buildPackages.gcc
           ];
       geckos = [ gecko64 ];
       monos = [ mono ];
diff --git a/pkgs/by-name/cl/cloudflared/tests.nix b/pkgs/by-name/cl/cloudflared/tests.nix
index 7555af2b1f0d..b56370b78412 100644
--- a/pkgs/by-name/cl/cloudflared/tests.nix
+++ b/pkgs/by-name/cl/cloudflared/tests.nix
@@ -39,7 +39,7 @@ in
     runCommand "cloudflared-${version}-runs-through-wine"
       {
         nativeBuildInputs = [ wine ];
-        exe = "${pkgsCross.mingw32.cloudflared}/bin/cloudflared.exe";
+        exe = "${pkgsCross.mingw-msvcrt-i686.cloudflared}/bin/cloudflared.exe";
       }
       ''
         export HOME="$(mktemp -d)"
@@ -52,7 +52,7 @@ in
     runCommand "cloudflared-${version}-runs-through-wine64"
       {
         nativeBuildInputs = [ wine64 ];
-        exe = "${pkgsCross.mingwW64.cloudflared}/bin/cloudflared.exe";
+        exe = "${pkgsCross.mingw-msvcrt-x86_64.cloudflared}/bin/cloudflared.exe";
       }
       ''
         export HOME="$(mktemp -d)"
diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 43a62296b990..5f4bcc1fca56 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nativeBuildInputs = [
       meson
       ninja
-      pkgsCross.mingwW64.buildPackages.gcc
+      pkgsCross.mingw-msvcrt-x86_64.buildPackages.gcc
     ];
 
     mesonFlags = [
diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index fbb0669f9273..65a1a3ebe2cf 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -19,8 +19,8 @@ stdenvNoCC.mkDerivation (
         (final: prev: { threads = null; })
       ];
 
-    pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw32;
-    pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingwW64;
+    pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw-msvcrt-i686;
+    pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingw-msvcrt-x86_64;
 
     dxvk32 =
       if stdenvNoCC.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 1b8d467642f9..0a6c98762ef0 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # pkgsCross.mingwW64.pkg-config doesn't build
+  # pkgsCross.mingw-msvcrt-x86_64.pkg-config doesn't build
   # makeWrapper doesn't cross-compile to windows #120726
   postInstall = ''
     substituteInPlace $dev/bin/freetype-config \
diff --git a/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix b/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
index 396e37c933c1..f48d39f94c0f 100644
--- a/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    pkgsCross.mingwW64.buildPackages.gcc
+    pkgsCross.mingw-msvcrt-x86_64.buildPackages.gcc
   ];
 
   cmakeFlags = [ (lib.cmakeFeature "CMAKE_TOOLCHAIN_FILE" "../windows.cmake") ];
diff --git a/pkgs/by-name/li/ligolo-ng/package.nix b/pkgs/by-name/li/ligolo-ng/package.nix
index bc045c1fd8c5..034802287801 100644
--- a/pkgs/by-name/li/ligolo-ng/package.nix
+++ b/pkgs/by-name/li/ligolo-ng/package.nix
@@ -47,7 +47,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = {
-      win = pkgsCross.mingwW64.ligolo-ng or null;
+      win = pkgsCross.mingw-msvcrt-x86_64.ligolo-ng or null;
       linux64 = pkgsCross.gnu64.ligolo-ng or null;
     };
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
index 85df9b19ab8d..78b1d37d1411 100644
--- a/pkgs/by-name/me/me3/package.nix
+++ b/pkgs/by-name/me/me3/package.nix
@@ -55,7 +55,7 @@ let
     '';
   });
 
-  me3-windows = pkgsCross.mingwW64.rustPlatform.buildRustPackage (final: {
+  me3-windows = pkgsCross.mingw-msvcrt-x86_64.rustPlatform.buildRustPackage (final: {
     inherit cargoHash version src;
     pname = "me3-windows";
 
diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index 642f5e84b83f..051b6c1fa24d 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withWindowsGuestSupport ''
     ln -s "${virtio-win}" $out/share/virtio-win
-    ln -s "${pkgsCross.mingwW64.rhsrvany}/bin/" $out/share/virt-tools
+    ln -s "${pkgsCross.mingw-msvcrt-x86_64.rhsrvany}/bin/" $out/share/virt-tools
   '';
 
   env.PKG_CONFIG_BASH_COMPLETION_COMPLETIONSDIR = "${placeholder "out"}/share/bash-completion/completions";
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index 6136bc2b8b6b..15fd63a34971 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -47,7 +47,7 @@ buildNpmPackage (finalAttrs: {
   npmDepsHash = "sha256-38hDI0z3lrdSvMTUZAotIuT7Kt/NZcl8UdrYpum1i1M=";
   makeCacheWritable = true;
 
-  guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix {
+  guest-server = pkgsCross.mingw-msvcrt-x86_64.callPackage ./guest-server.nix {
     winboat = finalAttrs.finalPackage;
   };
   passthru = {
diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 4a47737d6eaa..9f1cd98a83e5 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "0.0" "${finalAttrs.version}"
   ''
   # There is broken and complicated logic when setting X265_LATEST_TAG for
-  # mingwW64 builds. This bypasses the logic by setting it at the end of the
+  # mingw-msvcrt-x86_64 builds. This bypasses the logic by setting it at the end of the
   # file
   + lib.optionalString stdenv.hostPlatform.isMinGW ''
     echo 'set(X265_LATEST_TAG "${finalAttrs.version}")' >> ./cmake/Version.cmake
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index b4a007fa17e2..07af89c40cb5 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -6,13 +6,24 @@
 
 let
 
-  testedSystems = lib.filterAttrs (
-    name: value:
-    let
-      platform = lib.systems.elaborate value;
-    in
-    platform.isLinux || platform.isWindows
-  ) lib.systems.examples;
+  # TODO(27.05): remove the remove attrs once aliases are deprecated
+  testedSystems =
+    lib.filterAttrs
+      (
+        name: value:
+        let
+          platform = lib.systems.elaborate value;
+        in
+        platform.isLinux || platform.isWindows
+      )
+      (
+        lib.removeAttrs (lib.systems.examples) [
+          "mingw32"
+          "mingwW64"
+          "ucrt64"
+          "ucrtAarch64"
+        ]
+      );
 
   getExecutable =
     pkgs: pkgFun: exec:
@@ -198,7 +209,7 @@ let
     pkgs.pkgsCross.s390.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
-    pkgs.pkgsCross.mingwW64.stdenv
+    pkgs.pkgsCross.mingw-msvcrt-x86_64.stdenv
     # Uses the expression that is used by the most cross-compiled GHCs
     pkgs.pkgsCross.riscv64.haskell.compiler.native-bignum.ghc948
 
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 7f761442f852..7c786506bf66 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -454,8 +454,8 @@ let
               };
             };
 
-        ucrt64.haskell.packages.ghc912 = {
-          inherit (packagePlatforms pkgs.pkgsCross.ucrt64.haskell.packages.ghc912)
+        mingw-ucrt-x86_64.haskell.packages.ghc912 = {
+          inherit (packagePlatforms pkgs.pkgsCross.mingw-ucrt-x86_64.haskell.packages.ghc912)
             ghc
             # hello # executables don't build yet
             microlens
