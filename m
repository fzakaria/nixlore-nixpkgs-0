From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] swiftPackages_ng.stdlib: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:50 +0000
Message-ID: <557896.patch.fc73c0ba797c@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/fc73c0ba797c16776d4de6917738a37c2689c745
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift stdlib is normally built with the compiler, but we build it
separately to keep the closure size down of Swift-using programs and to
support cross-compilation in the future.
---
 .../swift_ng/by-name/st/stdlib/package.nix    | 114 ++++++++++++++++++
 .../swift_ng/by-name/sw/swiftc/package.nix    |   1 +
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/st/stdlib/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift_ng/by-name/st/stdlib/package.nix
new file mode 100644
index 000000000000..be9c1cf8fdd5
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/st/stdlib/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  llvmPackages_upstream,
+  stdenv,
+  swiftc,
+}:
+
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+  libraryExtension = stdenv.hostPlatform.extensions.library;
+
+  toolLTO = lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin";
+in
+(swiftc.override {
+  stdlib = null;
+  swiftComponents = [
+    "back-deployment"
+    "sdk-overlay"
+    "static-mirror-lib"
+    "swift-remote-mirror"
+    "swift-remote-mirror-headers"
+    "stdlib"
+  ];
+}).overrideAttrs
+  (old: {
+    pname = "stdlib";
+
+    outputs = [
+      "out"
+      "dev"
+    ];
+
+    cmakeFlags =
+      # Only enable LTO for the stdlib. Remove it if it’s enabled for the tools.
+      (lib.filter (flag: flag != toolLTO) (old.cmakeFlags or [ ]))
+      # LTO is slow (and pointless due to using system libraries) on Darwin, so only enable it for other platforms.
+      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+        (lib.cmakeFeature "SWIFT_STDLIB_ENABLE_LTO" "thin")
+      ];
+
+    postInstall = ''
+      moveToOutput "lib/swift/${swiftPlatform}" "''${!outputLib}"
+
+      # Static libraries, Swift modules, and shims are only needed for development.
+      moveToOutput "lib/swift/${swiftPlatform}/*.swiftmodule" "''${!outputDev}"
+      moveToOutput "lib/swift/_InternalSwiftStaticMirror" "''${!outputDev}"
+      moveToOutput "lib/swift/embedded" "''${!outputDev}"
+      moveToOutput "lib/swift/module.modulemap" "''${!outputDev}"
+      moveToOutput "lib/swift/shims" "''${!outputDev}"
+      moveToOutput "lib/swift_static" "''${!outputDev}"
+
+      # Move libraries out of `lib/swift/`, so ld-wrapper will find them automatically.
+      mv -v "''${!outputLib}/lib/swift/${swiftPlatform}"/*${libraryExtension} "''${!outputLib}/lib"
+
+      # Install C++ interop libraries and headers
+      cp -v lib/swift/${swiftPlatform}/libswiftCxx*${stdenv.hostPlatform.extensions.staticLibrary} "''${!outputDev}/lib"
+      cp -rv lib/swift/${swiftPlatform}/Cxx*.swiftmodule "''${!outputDev}/lib/swift/${swiftPlatform}"
+
+      mkdir -p "''${!outputDev}/include/swiftToCxx"
+      cp -v ../lib/PrintAsClang/{_SwiftCxxInteroperability.h,_SwiftStdlibCxxOverlay.h,experimental-interoperability-version.json} \
+        "''${!outputDev}/include/swiftToCxx"
+      cp -v lib/swift/${swiftPlatform}/libcxx* "''${!outputDev}/lib/swift/${swiftPlatform}"
+    ''
+    # libstdc++ does not come with a modulemap. It needs one provided by Swift.
+    + lib.optionalString (stdenv.cc.libcxx == null) ''
+      moveToOutput "lib/swift/${swiftPlatform}/libstdcxx.*" "''${!outputDev}"
+    ''
+    # Linux has some extra development files that need moved to $dev
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      moveToOutput lib/swift/${swiftPlatform}/${stdenv.hostPlatform.swift.arch} "''${!outputDev}"
+    ''
+    # Convert LLVM bitcode files into native code to avoid requiring LTO for C++ interop.
+    + lib.optionalString stdenv.hostPlatform.isElf ''
+      ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llc")} stdlib/public/Cxx/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/Cxx.o -o Cxx.o -filetype=obj
+      "$AR" Drs "''${!outputDev}/lib/libswiftCxx.a" Cxx.o
+      ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llc")} stdlib/public/Cxx/std/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/CxxStdlib.o -o CxxStdlib.o -filetype=obj
+      "$AR" Drs "''${!outputDev}/lib/libswiftCxxStdlib.a" CxxStdlib.o
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Back-deployment libraries are installed as part of the compiler component, so install them manually.
+      cp -rv lib/swift/macosx/libswiftCompatibility*.a "''${!outputDev}/lib"
+
+      # Install `Span`-compatibility back-deployment library.
+      mkdir -p "''${!outputLib}/lib/swift-6.2/macosx"
+      cp -v lib/swift-6.2/macosx/libswiftCompatibilitySpan.dylib "''${!outputLib}/lib/swift-6.2/macosx/libswiftCompatibilitySpan.dylib"
+
+      # macOS 26.4 dropped the Swift Differentiation dylibs. Use the one in the store instead of `/usr/lib/swift`.
+      install_name_tool "''${!outputLib}/lib/libswift_Differentiation.dylib" -id "''${!outputLib}/lib/libswift_Differentiation.dylib"
+
+      # Generate text-based stubs for the stdlib. Darwin links against the system library, so they aren’t necessary.
+      for dylib in "''${!outputLib}/lib/"*.dylib; do
+        dylibName=$(basename "$dylib" .dylib)
+        if [ "$dylibName" = "libswiftCompatibilitySpan" ]; then
+          # Follow the SDK, which symlinks `libswiftCompatibilitySpan.tbd` to `libswiftCore.tbd`.
+          ln -s libswiftCore.tbd "''${!outputDev}/lib/$dylibName.tbd"
+        else
+          ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llvm-readtapi")} --filetype=tbd-v4 \
+            "$dylib" -o "''${!outputDev}/lib/$dylibName.tbd"
+        fi
+        if [ "$dylibName" != "libswift_Differentiation" ]; then
+          rm "$dylib"
+        fi
+      done
+
+      # The linker should be using the stubs in $dev, which will reference the dylibs in $lib.
+      # There’s no need to propagate it on Darwin.
+      rm -rf "''${!outputDev}/nix-support"
+
+      # Clean up empty folders.
+      rmdir "''${!outputLib}/lib/swift/${swiftPlatform}" "''${!outputLib}/lib/swift"
+    '';
+
+    postFixup = null;
+  })
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
index 3a2f7d325177..d661cf71fa64 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
@@ -19,6 +19,7 @@
   replaceVars,
   srcOnly,
   stdenv,
+  stdlib,
   swift-cmark,
   swift-corelibs-libdispatch,
   swift-syntax,
