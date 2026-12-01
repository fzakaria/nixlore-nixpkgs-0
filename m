From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wine: update Darwin support for Apple Silicon
Date: Tue, 01 Dec 2026 15:42:18 +0000
Message-ID: <596152.patch.73c4cd8071f0@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/73c4cd8071f00e2af013105d47ed725ef2dec734
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit builds Wine for aarch64-darwin. This support has
limitations. You must have a paid developer account or disable AMFI.
---
 pkgs/applications/emulators/wine/base.nix     | 26 ++++++-------
 pkgs/applications/emulators/wine/packages.nix |  2 +
 .../emulators/wine/setup-hook-darwin.sh       | 37 -------------------
 3 files changed, 14 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/emulators/wine/setup-hook-darwin.sh

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index f78d80bb3f2e..9d178293deb2 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -72,19 +72,11 @@ let
 
   toBuildInputs = pkgArches: archPkgs: lib.concatLists (map archPkgs pkgArches);
 
-  setupHookDarwin = makeSetupHook {
-    name = "darwin-mingw-hook";
-    substitutions = {
-      darwinSuffixSalt = stdenv.cc.suffixSalt;
-      mingwGccsSuffixSalts = map (gcc: gcc.suffixSalt) mingwGccs;
-    };
-    meta.license = lib.licenses.mit;
-  } ./setup-hook-darwin.sh;
-
   # Building Wine with these flags isn't supported on Darwin. Using any of them will result in an evaluation failures
   # because they will put Darwin in `meta.badPlatforms`.
   badPlatforms = lib.optional (
     !mingwSupport
+    || lib.versionOlder version "11.23"
     || alsaSupport
     || cairoSupport
     || dbusSupport
@@ -98,7 +90,7 @@ let
     || waylandSupport
     || x11Support
     || xineramaSupport
-  ) "x86_64-darwin";
+  ) "aarch64-darwin";
 
   # Staging patches (from src.staging when useStaging is true)
   stagingPatches = src.staging or null;
@@ -147,9 +139,7 @@ stdenv.mkDerivation (
         pkg-config
       ]
       ++ lib.optional gettextSupport gettext
-      ++ lib.optionals mingwSupport (
-        mingwGccs ++ lib.optional stdenv.hostPlatform.isDarwin setupHookDarwin
-      );
+      ++ lib.optionals mingwSupport mingwGccs;
 
     buildInputs =
       lib.optionals useStaging (
@@ -171,7 +161,12 @@ stdenv.mkDerivation (
           pkgs.libunwind
         ]
         ++ lib.optional stdenv.hostPlatform.isLinux pkgs.libcap
-        ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.libinotify-kqueue
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          pkgs.libinotify-kqueue
+          # Wine for aarch64-darwin requires at least macOS 27.
+          pkgs.apple-sdk_27
+          (pkgs.darwinMinVersionHook "27.0")
+        ]
         ++ lib.optional cupsSupport pkgs.cups
         ++ lib.optional dbusSupport pkgs.dbus
         ++ lib.optional cairoSupport pkgs.cairo
@@ -295,6 +290,9 @@ stdenv.mkDerivation (
           )
         )
       )
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "-lclang_rt.osx" # Make sure `__isPlatformVersionAtLeast` is available for runtime version checks.
+      ]
     );
     # Just here to avoid rebuilds for now.
     env.NIX_CFLAGS_COMPILE = "";
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 62b8988747d5..39114905a904 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -82,6 +82,7 @@ in
       configureFlags =
         if pkgs.stdenv.hostPlatform.isAarch64 then [ "--enable-archs=aarch64" ] else [ "--enable-win64" ];
       platforms = [
+        "aarch64-darwin"
         "x86_64-linux"
         "aarch64-linux"
       ];
@@ -142,6 +143,7 @@ in
         else
           [ "--enable-archs=x86_64,i386" ];
       platforms = [
+        "aarch64-darwin"
         "x86_64-linux"
         "aarch64-linux"
       ];
diff --git a/pkgs/applications/emulators/wine/setup-hook-darwin.sh b/pkgs/applications/emulators/wine/setup-hook-darwin.sh
deleted file mode 100644
index 39eee193ded6..000000000000
--- a/pkgs/applications/emulators/wine/setup-hook-darwin.sh
+++ /dev/null
@@ -1,37 +0,0 @@
-
-fixupCFlagsForDarwin() {
-    # Because it’s getting called from a Darwin stdenv, MinGW will pick up on Darwin-specific
-    # flags, and the ./configure tests will fail to consider it a working cross-compiler.
-    # Strip them out, so Wine can use MinGW to build its DLLs instead of trying to use Clang.
-    # Ideally, it would be possible to build the DLLs on Windows (i.e., as part of `pkgsCross``),
-    # but that is not the case currently with Wine’s build system.
-    cflagsFilter='s|-F[^ ]*||g;s|-iframework [^ ]*||g;s|-isystem [^ ]*||g;s|  *| |g'
-
-    # libiconv and libintl aren’t needed by Wine, and having them causes linking to fail.
-    # The `CoreFoundation` reference is added by `linkSystemCoreFoundationFramework` in the
-    # Apple SDK’s setup hook. Remove that because MingW will fail due to file not found.
-    ldFlagsFilter='s|-lintl||g;s|-liconv||g;s|/nix/store/[^-]*-apple-framework-CoreFoundation[^ ]*||g'
-
-    # `cc-wrapper.sh`` supports getting flags from a system-specific salt. While it is currently a
-    # tuple, that’s not considered a stable interface, so the Wine derivation will provide them:
-    # - for Darwin: The source is `stdenv.cc.suffixSalt`; and
-    # - for MinGW: The source is the `suffixSalt`` attribute of each of the `mingwGccs`.
-    export NIX_CFLAGS_COMPILE_@darwinSuffixSalt@=${NIX_CFLAGS_COMPILE-}
-    export NIX_LDFLAGS_@darwinSuffixSalt@=${NIX_LDFLAGS-}
-    for mingwSalt in @mingwGccsSuffixSalts@; do
-        echo removing @darwinSuffixSalt@-specific flags from NIX_CFLAGS_COMPILE for $mingwSalt
-        export NIX_CFLAGS_COMPILE_$mingwSalt+="$(sed "$cflagsFilter" <<< "$NIX_CFLAGS_COMPILE")"
-        echo removing @darwinSuffixSalt@-specific flags from NIX_LDFLAGS for $mingwSalt
-        export NIX_LDFLAGS_$mingwSalt+="$(sed "$ldFlagsFilter;$cflagsFilter" <<< "$NIX_LDFLAGS")"
-    done
-
-    # Make sure the global flags aren’t accidentally influencing the platform-specific flags.
-    export NIX_CFLAGS_COMPILE=""
-    export NIX_LDFLAGS=""
-}
-
-# This is pretty hacky, but this hook _must_ run after `linkSystemCoreFoundationFramework`.
-function runFixupCFlagsForDarwinLast() {
-    preConfigureHooks+=(fixupCFlagsForDarwin)
-}
-postUnpackHooks+=(runFixupCFlagsForDarwinLast)
