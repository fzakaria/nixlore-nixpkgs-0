From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/54] swiftPackages.stdlib: migrate to `createToolchainStubsHook`
Date: Tue, 13 Oct 2026 03:50:02 +0000
Message-ID: <573476.patch.b2fd8c7041d1@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/b2fd8c7041d11905227ad02c577670215a5f521e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/st/stdlib/package.nix       | 66 +++++++++++--------
 .../swift/by-name/sw/swift/package.nix        |  1 -
 .../swift/by-name/sw/swiftc/package.nix       |  2 +-
 3 files changed, 39 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
index 84c161e69d31..6be3e83e712f 100644
--- a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
+++ b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  createToolchainStubsHook,
   llvmPackages,
   llvmPackages_upstream,
   stdenv,
@@ -33,6 +34,8 @@ in
       "dev"
     ];
 
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ createToolchainStubsHook ];
+
     cmakeFlags =
       # Only enable LTO for the stdlib. Remove it if it’s enabled for the tools.
       (lib.filter (flag: flag != toolLTO) (old.cmakeFlags or [ ]))
@@ -56,7 +59,7 @@ in
       mv -v "''${!outputLib}/lib/swift/${swiftPlatform}"/*${libraryExtension} "''${!outputLib}/lib"
 
       # Install C++ interop libraries and headers
-      cp -v lib/swift/${swiftPlatform}/libswiftCxx*${stdenv.hostPlatform.extensions.staticLibrary} "''${!outputDev}/lib"
+      cp -v lib/swift/${swiftPlatform}/libswiftCxx*${stdenv.hostPlatform.extensions.staticLibrary} "''${!outputDev}/lib/swift/${swiftPlatform}"
       cp -rv lib/swift/${swiftPlatform}/Cxx*.swiftmodule "''${!outputDev}/lib/swift/${swiftPlatform}"
 
       mkdir -p "''${!outputDev}/include/swiftToCxx"
@@ -79,44 +82,51 @@ in
       CLANG=${lib.escapeShellArg (lib.getExe' llvmPackages.clang.cc "clang")}
       "$LLVM_DIS" stdlib/public/Cxx/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/Cxx.o -o Cxx.ll
       "$CLANG" -c Cxx.ll -o Cxx.o
-      "$AR" Drs "''${!outputDev}/lib/libswiftCxx.a" Cxx.o
+      "$AR" Drs "''${!outputDev}/lib/swift/${swiftPlatform}/libswiftCxx.a" Cxx.o
       "$LLVM_DIS" stdlib/public/Cxx/std/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/CxxStdlib.o -o CxxStdlib.ll
       "$CLANG" -c CxxStdlib.ll -o CxxStdlib.o
-      "$AR" Drs "''${!outputDev}/lib/libswiftCxxStdlib.a" CxxStdlib.o
+      "$AR" Drs "''${!outputDev}/lib/swift/${swiftPlatform}/libswiftCxxStdlib.a" CxxStdlib.o
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Back-deployment libraries are installed as part of the compiler component, so install them manually.
-      cp -rv lib/swift/macosx/libswiftCompatibility*.a "''${!outputDev}/lib"
+      cp -rv lib/swift/${swiftPlatform}/libswiftCompatibility*.a "''${!outputDev}/lib/swift/${swiftPlatform}"
 
       # Install `Span`-compatibility back-deployment library.
-      mkdir -p "''${!outputLib}/lib/swift-6.2/macosx"
-      cp -v lib/swift-6.2/macosx/libswiftCompatibilitySpan.dylib "''${!outputLib}/lib/swift-6.2/macosx/libswiftCompatibilitySpan.dylib"
+      mkdir -p "''${!outputLib}/lib/swift-6.2/${swiftPlatform}"
+      cp -v lib/swift-6.2/${swiftPlatform}/libswiftCompatibilitySpan.dylib "''${!outputLib}/lib/swift-6.2/${swiftPlatform}/libswiftCompatibilitySpan.dylib"
 
       # macOS 26.4 dropped the Swift Differentiation dylibs. Use the one in the store instead of `/usr/lib/swift`.
       install_name_tool "''${!outputLib}/lib/libswift_Differentiation.dylib" -id "''${!outputLib}/lib/libswift_Differentiation.dylib"
+    '';
 
-      # Generate text-based stubs for the stdlib. Darwin links against the system library, so they aren’t necessary.
-      for dylib in "''${!outputLib}/lib/"*.dylib; do
-        dylibName=$(basename "$dylib" .dylib)
-        if [ "$dylibName" = "libswiftCompatibilitySpan" ]; then
-          # Follow the SDK, which symlinks `libswiftCompatibilitySpan.tbd` to `libswiftCore.tbd`.
-          ln -s libswiftCore.tbd "''${!outputDev}/lib/$dylibName.tbd"
-        else
-          ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llvm-readtapi")} --filetype=tbd-v4 \
-            "$dylib" -o "''${!outputDev}/lib/$dylibName.tbd"
-        fi
-        if [ "$dylibName" != "libswift_Differentiation" ]; then
-          rm "$dylib"
-        fi
-      done
-
-      # The linker should be using the stubs in $dev, which will reference the dylibs in $lib.
-      # There’s no need to propagate it on Darwin.
-      rm -rf "''${!outputDev}/nix-support"
+    postFixup =
+      # Remove the dylibs from the stdlib. Darwin links against the system library, so they aren’t necessary.
+      # The exception is `libswift_Differentiation.dylib`, which macOS no longer ships in the dyld cache.
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        for dylib in "''${!outputLib}/lib/"*.dylib; do
+          dylibName=$(basename "$dylib" .dylib)
+          case "$dylibName" in
+            libswift_Differentiation)
+              # Swift Differentiation needs to symlink the dylib to ensure that it can be imported in Swift scripts.
+              rm "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.tbd"
+              ln -s "''${!outputLib}/lib/$dylibName.dylib" "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.dylib"
+              ;;
+            libswiftCompatibilitySpan)
+              # Follow the SDK, which symlinks `libswiftCompatibilitySpan.tbd` to `libswiftCore.tbd`.
+              rm "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.tbd"
+              ln -s libswiftCore.tbd "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.tbd"
+              ;&
+            *)
+              rm "$dylib"
+              ;;
+          esac
+        done
 
-      # Clean up empty folders.
-      rmdir "''${!outputLib}/lib/swift/${swiftPlatform}" "''${!outputLib}/lib/swift"
-    '';
+        # The linker should be using the stubs in $dev, which will reference the dylibs in $lib.
+        # There’s no need to propagate it on Darwin.
+        rm -rf "''${!outputDev}/nix-support"
 
-    postFixup = null;
+        # Clean up empty folders.
+        rmdir "''${!outputLib}/lib/swift/${swiftPlatform}" "''${!outputLib}/lib/swift"
+      '';
   })
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index bc96a9cd7f91..535fbc1d4cd2 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -51,7 +51,6 @@ let
     ]
     ++ lib.optionals (stdlib != null) [
       stdlib.dev
-      stdlib.out
       swiftc.dev
     ]
     ++ lib.optionals (swift-driver != null) [
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 38ad4216e247..10f030e34dfe 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -500,7 +500,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       swiftBinaryDir=''${!outputBin}
       swiftIncludeDirs=$swiftcIncPath/include\;$stdlibIncPath/lib\;$stdlibIncPath/include\;$static/include
-      swiftLibraryDirs=$swiftcDevPath/lib\;$swiftcLibPath/lib\;$stdlibLibPath/lib\;$stdlibDevPath/lib
+      swiftLibraryDirs=$swiftcDevPath/lib\;$swiftcLibPath/lib\;$stdlibLibPath/lib\;$stdlibDevPath/lib/swift/${swiftPlatform}
 
       swiftArch=${stdenv.hostPlatform.swift.arch}
       swiftPlatform=${stdenv.hostPlatform.swift.platform}
