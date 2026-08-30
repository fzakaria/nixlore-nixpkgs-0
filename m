From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] swiftPackages_ng.swiftc: add static output for LLDB
Date: Sun, 30 Aug 2026 03:42:53 +0000
Message-ID: <557896.patch.b842ad4d1f81@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/b842ad4d1f81c45a6f9682f2d116547e37324f93
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift REPL depends on a highly modified version of LLDB included in
the Swift fork of LLVM. This build of LLDB depends on a number of
internal headers and static libraries from the Swift compiler build. We
don’t want to include these in the dev outputs because they would
unnecessarily increase its size when building Swift programs. Instead,
copy them to a separate output that LLDB will use when building.
---
 .../swift_ng/by-name/sw/swiftc/package.nix    | 151 ++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
index 6791d4a5a96d..3e237e12ae2d 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
@@ -128,6 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
     "doc"
     "man"
+  ]
+  ++ lib.optionals (bootstrapStage == 2) [
+    # Static libs from the compiler build (needed to build LLDB).
+    "static"
   ];
 
   src = fetchFromGitHub {
@@ -403,6 +407,153 @@ stdenv.mkDerivation (finalAttrs: {
       done
       ln -s swift-frontend "''${!outputBin}/bin/swift"
       ln -s swift-frontend "''${!outputBin}/bin/swiftc"
+    ''
+    + lib.optionalString (bootstrapStage == 2) ''
+      mkdir -p "$static/lib"
+
+      # Copy Swift compiler libraries needed by LLDB into $static. The following list should match the ones found at:
+      # - https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/lldb/source/Plugins/ExpressionParser/Swift/CMakeLists.txt
+      # - https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/lldb/source/Plugins/Language/Swift/CMakeLists.txt
+      # - https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/lldb/source/Plugins/LanguageRuntime/Swift/CMakeLists.txt
+      # - https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/lldb/source/Symbol/CMakeLists.txt
+      # - https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/SwiftCompilerSources/CMakeLists.txt
+      declare -a swiftLibs=(
+        libswiftAST
+        libswiftASTSectionImporter
+        libswiftBasic
+        libswiftClangImporter
+        libswiftFrontend
+        libswiftIDE
+        libswiftParse
+        libswiftRemoteAST
+        libswiftRemoteInspection
+        libswiftSIL
+        libswiftSILOptimizer
+        libswiftSerialization
+      )
+      # These are dependencies of the above
+      declare -a swiftLibsDeps=(
+        lib_CompilerRegexParser
+        libswiftAPIDigester
+        libswiftASTGen
+        libswiftCompilerModules
+        libswiftConstExtract
+        libswiftDemangling
+        libswiftDriver
+        libswiftIDEUtilsBridging
+        libswiftIRGen
+        libswiftLLVMPasses
+        libswiftLocalization
+        libswiftMacroEvaluation
+        libswiftMarkup
+        libswiftOption
+        libswiftSILGen
+        libswiftSema
+        libswiftSymbolGraphGen
+        swift/host/compiler/lib_Compiler_SwiftLibraryPluginProviderCShims
+        swift/host/compiler/lib_Compiler_SwiftSyntaxCShims
+        swift/host/lib_SwiftLibraryPluginProviderCShims
+        swift/host/lib_SwiftSyntaxCShims
+      )
+      for swiftLib in "''${swiftLibs[@]}" "''${swiftLibsDeps[@]}"; do
+        src=lib/$swiftLib${stdenv.hostPlatform.extensions.staticLibrary}
+        dest=$static/lib/$swiftLib${stdenv.hostPlatform.extensions.staticLibrary}
+        ninja "$(basename "$src")" # Make sure the static library was built. Some aren’t by default.
+        mkdir -p "$(dirname "$dest")"
+        cp -v "$src" "$dest"
+      done
+      # swiftCompilerStub is actually just an object file
+      cp SwiftCompilerSources/CMakeFiles/swiftCompilerStub.dir/stubs.cpp.o "$static/lib/stubs.cpp.o"
+    '';
+
+  postFixup =
+    # The Swift fork of LLDB needs several internal headers and build artifacts. These are copied in `postFixup` instead
+    # of in `postInstall` to prevent the multiple outputs hook from moving them to $dev. We don’t want them in
+    # $dev to keep the closure size down when using `swiftc` outside of buidling LLDB.
+    lib.optionalString (bootstrapStage == 2) ''
+      staticLibExt=${stdenv.hostPlatform.extensions.staticLibrary}
+      sharedLibExt=${stdenv.hostPlatform.extensions.sharedLibrary}
+
+      stdlibLibPath=${lib.escapeShellArg (lib.getLib stdlib)}
+      stdlibDevPath=${lib.escapeShellArg (lib.getDev stdlib)}
+      stdlibIncPath=${lib.escapeShellArg (lib.getInclude stdlib)}
+
+      swiftcLibPath=''${!outputLib}
+      swiftcDevPath=$static
+      swiftcIncPath=''${!outputInclude}
+
+      swiftBinaryDir=''${!outputBin}
+      swiftIncludeDirs=$swiftcIncPath/include\;$stdlibIncPath/lib\;$stdlibIncPath/include\;$static/include
+      swiftLibraryDirs=$swiftcDevPath/lib\;$swiftcLibPath/lib\;$stdlibLibPath/lib\;$stdlibDevPath/lib
+
+      swiftArch=${stdenv.hostPlatform.swift.arch}
+      swiftPlatform=${stdenv.hostPlatform.swift.platform}
+
+      buildDir=$NIX_BUILD_TOP/$sourceRoot/build
+      buildType=''${cmakeBuildType:-Release}
+
+      # Some headers reference headers from the source tree, so copy all of them. This has to be done in `postFixup`
+      # instead of `postInstall` to prevent the multiple outputs hook from moving them to $dev.
+      cp -rv include "$static" # For generated config headers.
+
+      # When the store is on a case-insensitive filesystem, which is currently the default on Darwin for both the old
+      # and the new installers, this header will conflict with `$static/include/swift/Bridging`.
+      mv "$static/include/swift/bridging" "$static/include/swift/bridging.h"
+
+      while IFS= read -d "" f; do
+        # Don’t copy build products. Only copy headers from the original source tree.
+        if [[ ! "$f" =~ \.\./build ]]; then
+          dest=$static/''${f#../}
+          mkdir -p "$(dirname "$dest")"
+          cp -v "$f" "$dest"
+        fi
+      done < <(find .. \( -name '*.def' -o -name '*.h' \) -print0)
+
+      # Fix up any references to `swift/bridging`, which was renamed above.
+      while IFS= read -d "" f; do
+        substituteInPlace "$f" --replace-fail 'swift/bridging' 'swift/bridging.h'
+      done < <(grep -rlz 'include.*swift/bridging' "$static")
+
+      # Copy the Swift CMake config but fix it up to point to the store instead of to the source folder.
+      # This also has to be done here to avoid having them moved to $dev.
+      mkdir -p "$static/lib/cmake/modules"
+      cp -rv lib/cmake/swift "$static/lib/cmake"
+
+      # Clean up the config paths and drop the main source location (because it references the build folder).
+      # The `find_package` is because our Swift builds against an external swift-cmark, which dependents
+      # need to be able to find and use as well. Otherwise, they try to link liblibcmark-gfm, which is wrong.
+      sed -i "$static/lib/cmake/swift/SwiftConfig.cmake" \
+        -e '1i find_package(cmark-gfm)' \
+        -e "2i set(SWIFT_STDLIB_DIR \"$stdlibLibPath/lib\")" \
+        -e '/SWIFT_MAIN_SRC_DIR/d' \
+        -e "/SWIFT_BINARY_DIR /c set(SWIFT_BINARY_DIR \"$swiftBinaryDir\")" \
+        -e "/SWIFT_INCLUDE_DIR /c set(SWIFT_INCLUDE_DIR \"$swiftIncludeDirs\")" \
+        -e "/SWIFT_INCLUDE_DIRS /c set(SWIFT_INCLUDE_DIRS \"$swiftIncludeDirs\")" \
+        -e "/SWIFT_LIBRARY_DIR /c set(SWIFT_LIBRARY_DIR \"$swiftLibraryDirs\")" \
+        -e "/SWIFT_LIBRARY_DIRS /c set(SWIFT_LIBRARY_DIRS \"$swiftLibraryDirs\")" \
+        -e "/SWIFT_CMAKE_DIR /c set(SWIFT_CMAKE_DIR \"$static/lib/cmake/modules\")" \
+        -e "/include(\"''${NIX_BUILD_TOP//\//\\\/}/c include(\"$static/lib/cmake/swift/SwiftExports.cmake\")"
+
+      # Change exports to point to the locations in the store. This is a ugly because the exports could be in
+      # one of several outputs belong to different derivations.
+      sed -i "$static/lib/cmake/swift/SwiftExports.cmake" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/swift/$swiftPlatform/$swiftArch/\(.*$sharedLibExt\)\"|IMPORTED_LOCATION_''${buildType^^} \"$stdlibLibPath/lib/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/swift/$swiftPlatform/$swiftArch/\(.*$staticLibExt\)\"|IMPORTED_LOCATION_''${buildType^^} \"$stdlibDevPath/lib/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/\(swift-[^/]*\)/$swiftPlatform/$swiftArch/\([^/\"]*\)\"|IMPORTED_LOCATION_''${buildType^^} \"$stdlibLibPath/lib/\1/\2\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/swift/host/\(.*$sharedLibExt\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftcLibPath/lib/swift/host/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/swift/host/\(.*$staticLibExt\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftcDevPath/lib/swift/host/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/\(lib_Internal[^/\"]*\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftcLibPath/lib/swift/host/compiler/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/\(.*$sharedLibExt\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftcLibPath/lib/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/\(.*.framework/[^\"]*\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftcLibPath/lib/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/lib/\(.*$staticLibExt\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftcDevPath/lib/\1\"|g" \
+        -e "s|IMPORTED_LOCATION_''${buildType^^} \"$buildDir/bin/\([^/\"]*\)\"|IMPORTED_LOCATION_''${buildType^^} \"$swiftBinaryDir/bin/\1\"|g" \
+        -e "s|IMPORTED_OBJECTS_''${buildType^^} \"$buildDir/.*/\([^/\"]*.o\)\"|IMPORTED_OBJECTS_''${buildType^^} \"$swiftcDevPath/lib\/\1\"|g" \
+        -e "/INTERFACE_INCLUDE_DIRECTORIES/c INTERFACE_INCLUDE_DIRECTORIES \"$swiftIncludeDirs\"" \
+        -e "/INTERFACE_LINK_DIRECTORIES/c INTERFACE_LINK_DIRECTORIES \"$swiftLibraryDirs\""
+
+      # Copy SwiftAddCustomCommandTarget and its required support module (SwiftUtils), which is needed by LLDB.
+      cp -v ../cmake/modules/SwiftUtils.cmake "$static/lib/cmake/modules/SwiftUtils.cmake"
+      cp -v ../cmake/modules/SwiftAddCustomCommandTarget.cmake "$static/lib/cmake/modules/SwiftAddCustomCommandTarget.cmake"
     '';
 
   passthru.supportsMacros = bootstrapStage >= 1;
