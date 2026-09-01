From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 04:30:50 +0000
Message-ID: <557896.rc3900785122@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3900785122
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
> @@ -0,0 +1,23 @@
> [...]
> +add_library(FoundationInternationalization @buildType@ IMPORTED)
> +set_target_properties(FoundationInternationalization PROPERTIES
> +        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationInternationalization${CMAKE_@buildType@_LIBRARY_SUFFIX}"
> +        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
> +)
> +
> +target_link_libraries(FoundationEssentials INTERFACE
> +        _FoundationICU

So I've asked a llm to validate these cmake files: generate linux derivations that rely on them and confirm that they build / link. Here's one that fails:

```
{ system ? "x86_64-linux" }:

let
  pkgs = import ../. { inherit system; };
  swiftPackages = pkgs.swiftPackages;

  cmakeLists = pkgs.writeText "CMakeLists.txt" ''
    cmake_minimum_required(VERSION 3.26)
    project(FoundationEssentialsReproducer LANGUAGES Swift)

    find_package(SwiftFoundation CONFIG REQUIRED)

    add_executable(reproducer main.swift)
    target_link_libraries(reproducer PRIVATE FoundationEssentials)
  '';

  swiftSource = pkgs.writeText "main.swift" ''
    import FoundationEssentials

    let url = URL(string: "https://example.invalid/swift-6.2")!
    print(url.absoluteString)
  '';
in
pkgs.stdenv.mkDerivation {
  pname = "foundation-essentials-cmake-reproducer";
  version = "0";

  dontUnpack = true;

  nativeBuildInputs = [
    pkgs.cmake
    pkgs.ninja
    swiftPackages.swift
  ];

  buildInputs = [
    swiftPackages.swift-collections
    swiftPackages.swift-foundation-icu
    swiftPackages.swift-foundation
  ];

  configurePhase = ''
    runHook preConfigure
    mkdir source build
    cp ${cmakeLists} source/CMakeLists.txt
    cp ${swiftSource} source/main.swift
    cmake -S source -B build -G Ninja
    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild
    cmake --build build --verbose
    runHook postBuild
  '';

  installPhase = ''
    mkdir -p "$out/bin"
    cp build/reproducer "$out/bin/"
  '';
}
```

log:

```
Running phase: configurePhase
-- The Swift compiler identification is Apple 6.2.4
-- Check for working Swift compiler: /nix/store/2wixmzgbg0nh5ir6y5ipc86y4cndd8g3-swift-6.2.4/bin/swiftc
-- Check for working Swift compiler: /nix/store/2wixmzgbg0nh5ir6y5ipc86y4cndd8g3-swift-6.2.4/bin/swiftc - works
CMake Warning at /nix/store/bdm8wbfjhd42xxx1r4b133p1i0gq2kky-swift-foundation-6.2.4-dev/lib/cmake/SwiftFoundation/SwiftFoundationConfig.cmake:12 (find_package):
  By not providing "Find_FoundationICU.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "_FoundationICU", but CMake did not find one.

  Could not find a package configuration file provided by "_FoundationICU"
  with any of the following names:

    _FoundationICU.cps
    _foundationicu.cps
    _FoundationICUConfig.cmake
    _foundationicu-config.cmake

  Add the installation prefix of "_FoundationICU" to CMAKE_PREFIX_PATH or set
  "_FoundationICU_DIR" to a directory containing one of the above files.  If
  "_FoundationICU" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:4 (find_package)


-- Configuring done (1.0s)
-- Generating done (0.0s)
-- Build files have been written to: /build/build
Running phase: buildPhase
Change Dir: '/build/build'

Run Build Command(s): /nix/store/6ji6bq0si2j8ibdrxqgcmh1cw0wmdiyk-ninja-1.13.2/bin/ninja -v
[1/1] : && /nix/store/2wixmzgbg0nh5ir6y5ipc86y4cndd8g3-swift-6.2.4/bin/swiftc -j 32 -num-threads 32 -emit-executable -o reproducer -emit-dependencies  -output-file-map CMakeFiles/reproducer.dir//output-file-map.json -I /nix/store/bdm8wbfjhd42xxx1r4b133p1i0gq2kky-swift-foundation-6.2.4-dev/lib/swift -I /nix/store/bdm8wbfjhd42xxx1r4b133p1i0gq2kky-swift-foundation-6.2.4-dev/lib/swift/linux /build/source/main.swift  -L /nix/store/ifrjb0yyk5xfw307k2ij2mzxjxfiz7bj-swift-foundation-6.2.4/lib -Xlinker -rpath -Xlinker /nix/store/ifrjb0yyk5xfw307k2ij2mzxjxfiz7bj-swift-foundation-6.2.4/lib  /nix/store/ifrjb0yyk5xfw307k2ij2mzxjxfiz7bj-swift-foundation-6.2.4/lib/libFoundationEssentials.so  -l_FoundationICU && :
FAILED: [code=1] reproducer CMakeFiles/reproducer.dir/main.swift.o
: && /nix/store/2wixmzgbg0nh5ir6y5ipc86y4cndd8g3-swift-6.2.4/bin/swiftc -j 32 -num-threads 32 -emit-executable -o reproducer -emit-dependencies  -output-file-map CMakeFiles/reproducer.dir//output-file-map.json -I /nix/store/bdm8wbfjhd42xxx1r4b133p1i0gq2kky-swift-foundation-6.2.4-dev/lib/swift -I /nix/store/bdm8wbfjhd42xxx1r4b133p1i0gq2kky-swift-foundation-6.2.4-dev/lib/swift/linux /build/source/main.swift  -L /nix/store/ifrjb0yyk5xfw307k2ij2mzxjxfiz7bj-swift-foundation-6.2.4/lib -Xlinker -rpath -Xlinker /nix/store/ifrjb0yyk5xfw307k2ij2mzxjxfiz7bj-swift-foundation-6.2.4/lib  /nix/store/ifrjb0yyk5xfw307k2ij2mzxjxfiz7bj-swift-foundation-6.2.4/lib/libFoundationEssentials.so  -l_FoundationICU && :
error: link command failed with exit code 1 (use -v to see invocation)
/nix/store/5pa1282x1sasbwhmnah6bny1g9pc2lj1-binutils-2.46/bin/ld.bfd: cannot find -l_FoundationICU: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```

---

How are these files produced? Are they supposed to match some upstream source files? (Wonder if there's a way to sync them.) Perhaps we need some test cases that would build a test program via cmake and confirm the result is legit?
