From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Thu, 06 Nov 2025 04:44:12 +0000
Message-ID: <458755.rc2497339522@nixpkgs.nixlore.dev>
In-Reply-To: <458755.patch.14ae8ab138cb@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.patch.14ae8ab138cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2497339522
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -72,6 +72,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals enablePython [ python3 ];
>  
> +  postPatch = lib.optionals stdenv.hostPlatform.isDarwin ''

You should be able to split the existing LZ4 patch into pieces using `hunk` and `includes` attributes of `fetchpatch`. Then you can:

1. apply the cmake4 piece to all builds:
```
    # Fix cmake4 build: https://github.com/flann-lib/flann/pull/480
    (fetchpatch {
      name = "fix-cmake4-build.patch";
      url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";
      sha256 = "sha256-wj1z3Z1eTvvKEeWiqPHbNZkF1hsruh4AZ22ALbRWi8M=";
      includes = [ "CMakeLists.txt" ];
      hunks = [ "1" ];
    })

``` 

2. apply the rest only for !clang:
```
    # Fix LZ4 string separator issue, see: https://github.com/flann-lib/flann/pull/480
    (fetchpatch {
      name = "fix-lz4-string-separator.patch";
      url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";
      sha256 = "sha256-iIztL1LtAO427SD12q2TV2HgMiFysQ4di2AEpUoMKfY=";
      hunks = [ "2-" ];
    })
```

Then one can still (attempt to) build `flann` using `gnuStdenv` on Darwin. (It will fail nevertheless...)

```
nix-repl> :b legacyPackages.aarch64-darwin.flann.override { stdenv = legacyPackages.aarch64-darwin.gnuStdenv; }
[...]
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/xwk1sak0kfy54fbsv19wxvyrlbxzg17j-gcc-wrapper-14.3.0/bin/gcc
-- Check for working C compiler: /nix/store/xwk1sak0kfy54fbsv19wxvyrlbxzg17j-gcc-wrapper-14.3.0/bin/gcc - broken
CMake Error at /nix/store/g1ck4iddb7q6f5qm8pa3qqss6dp3gjlm-cmake-4.1.2/share/cmake-4.1/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/xwk1sak0kfy54fbsv19wxvyrlbxzg17j-gcc-wrapper-14.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/nix/var/nix/builds/nix-82760-2975774312/source/build/CMakeFiles/CMakeScratch/TryCompile-uqP4kU'
    
    Run Build Command(s): /nix/store/g1ck4iddb7q6f5qm8pa3qqss6dp3gjlm-cmake-4.1.2/bin/cmake -E env VERBOSE=1 /nix/store/zr6nvq9ama3y1nhjpdhrgacrk9hg0p7m-gnumake-4.4.1/bin/m
ake -f Makefile cmTC_be3bd/fast
    /nix/store/zr6nvq9ama3y1nhjpdhrgacrk9hg0p7m-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_be3bd.dir/build.make CMakeFiles/cmTC_be3bd.dir/build
    make[1]: Entering directory '/nix/var/nix/builds/nix-82760-2975774312/source/build/CMakeFiles/CMakeScratch/TryCompile-uqP4kU'
    Building C object CMakeFiles/cmTC_be3bd.dir/testCCompiler.c.o
    /nix/store/xwk1sak0kfy54fbsv19wxvyrlbxzg17j-gcc-wrapper-14.3.0/bin/gcc   -arch arm64 -o CMakeFiles/cmTC_be3bd.dir/testCCompiler.c.o -c /nix/var/nix/builds/nix-82760-297
5774312/source/build/CMakeFiles/CMakeScratch/TryCompile-uqP4kU/testCCompiler.c
    gcc: fatal error: cannot execute 'as': posix_spawnp: No such file or directory
    compilation terminated.
    make[1]: *** [CMakeFiles/cmTC_be3bd.dir/build.make:81: CMakeFiles/cmTC_be3bd.dir/testCCompiler.c.o] Error 1
    make[1]: Leaving directory '/nix/var/nix/builds/nix-82760-2975774312/source/build/CMakeFiles/CMakeScratch/TryCompile-uqP4kU'
    make: *** [Makefile:134: cmTC_be3bd/fast] Error 2
    
    



  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)


-- Configuring incomplete, errors occurred!

```
