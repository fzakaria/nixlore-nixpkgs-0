From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3-image: 3.2.4 -> 3.2.6
Date: Thu, 01 Jan 2026 11:18:09 +0000
Message-ID: <475844.c3703577328@nixpkgs.nixlore.dev>
In-Reply-To: <475844@nixpkgs.nixlore.dev>
References: <475844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475844#issuecomment-3703577328
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, turns out the tests fail on darwin. Not sure how bad this is, but i won't merge it like this. We should probably figure out why the tests broke and either do a fix, or disable tests on darwin for now.

More complete darwin log:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/38qszy2n9kvy5gzfa688lbykc5a518gg-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/qyd3llm83jrmdyv4r1hsldcpnxqll417-sdl3-image-3.2.6-lib/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/qyd3llm83jrmdyv4r1hsldcpnxqll417-sdl3-image-3.2.6-lib/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/qyd3llm83jrmdyv4r1hsldcpnxqll417-sdl3-image-3.2.6-lib/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p86y745lnzf0plwf38a8jygnry7bqmpp-sdl3-image-3.2.6/share/doc/SDL3_image -DCMAKE_INSTALL_INFODIR=/nix/store/p86y745lnzf0plwf38a8jygnry7bqmpp-sdl3-image-3.2.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p86y745lnzf0plwf38a8jygnry7bqmpp-sdl3-image-3.2.6/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/pp22j3bdknq0zan13cqi91cfx4na6y3b-sdl3-image-3.2.6-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p86y745lnzf0plwf38a8jygnry7bqmpp-sdl3-image-3.2.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p86y745lnzf0plwf38a8jygnry7bqmpp-sdl3-image-3.2.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/qyd3llm83jrmdyv4r1hsldcpnxqll417-sdl3-image-3.2.6-lib/lib -DCMAKE_STRIP=/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/strip -DCMAKE_RANLIB=/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/ranlib -DCMAKE_AR=/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/p86y745lnzf0plwf38a8jygnry7bqmpp-sdl3-image-3.2.6 -DSDLIMAGE_STRICT:BOOL=TRUE -DSDLIMAGE_DEPS_SHARED:BOOL=FALSE -DSDLIMAGE_BACKEND_STB:BOOL=TRUE -DSDLIMAGE_BACKEND_IMAGEIO:BOOL=TRUE -DSDLIMAGE_TESTS:BOOL=TRUE
-- The C compiler identification is Clang 21.1.7
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Configuring SDL3_image 3.2.6
-- Detecting Target CPU Architecture
-- Detecting Target CPU Architecture - ARM64
-- Performing Test LINKER_SUPPORTS_VERSION_SCRIPT
-- Performing Test LINKER_SUPPORTS_VERSION_SCRIPT - Failed
-- Performing Test HAVE_WNO_ERROR_DEPRECATED_DECLARATIONS
-- Performing Test HAVE_WNO_ERROR_DEPRECATED_DECLARATIONS - Success
-- Performing Test HAVE_WL_NO_UNDEFINED
-- Performing Test HAVE_WL_NO_UNDEFINED - Failed
-- The OBJC compiler identification is Clang 21.1.7
-- Detecting OBJC compiler ABI info
-- Detecting OBJC compiler ABI info - done
-- Check for working OBJC compiler: /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang - skipped
-- SDL3_image: Using system libavif
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- SDL3_image: Using system libwebp
-- SDL3_image backends:
-- - enabled:  stb imageio avif bmp gif jpg lbm pcx png pnm qoi svg tga tif webp xcf xpm xv
-- - disabled: wic jxl
-- Configuring done (1.6s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /nix/var/nix/builds/nix-37666-1546321122/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j2 SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash
[  7%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_WIC.c.o[0m
[  7%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG.c.o[0m
[ 10%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_avif.c.o[0m
[ 14%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_bmp.c.o[0m
[ 17%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_gif.c.o[0m
[ 21%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_jpg.c.o[0m
[ 25%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_jxl.c.o[0m
[ 28%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_lbm.c.o[0m
[ 32%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_pcx.c.o[0m
[ 35%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_png.c.o[0m
[ 39%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_pnm.c.o[0m
[ 42%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_qoi.c.o[0m
[ 46%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_stb.c.o[0m
[ 50%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_svg.c.o[0m
[ 53%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_tga.c.o[0m
[ 57%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_tif.c.o[0m
[ 60%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_webp.c.o[0m
[ 64%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_xcf.c.o[0m
[ 67%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_xpm.c.o[0m
[ 71%] [32mBuilding C object CMakeFiles/SDL3_image-shared.dir/src/IMG_xv.c.o[0m
[ 75%] [32mBuilding OBJC object CMakeFiles/SDL3_image-shared.dir/src/IMG_ImageIO.m.o[0m
[1m/nix/var/nix/builds/nix-37666-1546321122/source/src/IMG_ImageIO.m:385:15: [0m[0;1;35mwarning: [0m[1m'UTTypeConformsTo' is deprecated: first deprecated in macOS 12.0 - Use -[UTType conformsToType:] instead. [-Wdeprecated-declarations][0m
  385 |     is_type = UTTypeConformsTo(uti_string_to_test, uti_type);[0m
      | [0;1;32m              ^
[0m[1m/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h:472:1: [0m[0;1;36mnote: [0m'UTTypeConformsTo' has been explicitly marked deprecated here[0m
  472 | UTTypeConformsTo([0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-37666-1546321122/source/src/IMG_ImageIO.m:416:33: [0m[0;1;35mwarning: [0m[1m'kUTTypeGIF' is deprecated: first deprecated in macOS 12.0 - Use UTTypeGIF or UTType.gif (swift) instead. [-Wdeprecated-declarations][0m
  416 |     [0;34mreturn[0m Internal_isType(src, kUTTypeGIF);[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h:729:26: [0m[0;1;36mnote: [0m'kUTTypeGIF' has been explicitly marked deprecated here[0m
  729 | [0;34mextern[0m [0;34mconst[0m CFStringRef kUTTypeGIF                                  API_DEPRECATED([0;32m"Use UTTypeGIF or UTType.gif (swift) instead."[0m, ios([0;32m3.0[0m, [0;32m15.0[0m), macos([0;32m10.4[0m, [0;32m12.0[0m), tvos([0;32m9.0[0m, [0;32m15.0[0m), watchos([0;32m1.0[0m, [0;32m8.0[0m));[0m
      | [0;1;32m                         ^
[0m[1m/nix/var/nix/builds/nix-37666-1546321122/source/src/IMG_ImageIO.m:446:33: [0m[0;1;35mwarning: [0m[1m'kUTTypeTIFF' is deprecated: first deprecated in macOS 12.0 - Use UTTypeTIFF or UTType.tiff (swift) instead. [-Wdeprecated-declarations][0m
  446 |     [0;34mreturn[0m Internal_isType(src, kUTTypeTIFF);[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h:727:26: [0m[0;1;36mnote: [0m'kUTTypeTIFF' has been explicitly marked deprecated here[0m
  727 | [0;34mextern[0m [0;34mconst[0m CFStringRef kUTTypeTIFF                                 API_DEPRECATED([0;32m"Use UTTypeTIFF or UTType.tiff (swift) instead."[0m, ios([0;32m3.0[0m, [0;32m15.0[0m), macos([0;32m10.4[0m, [0;32m12.0[0m), tvos([0;32m9.0[0m, [0;32m15.0[0m), watchos([0;32m1.0[0m, [0;32m8.0[0m));[0m
      | [0;1;32m                         ^
[0m[1m/nix/var/nix/builds/nix-37666-1546321122/source/src/IMG_ImageIO.m:516:40: [0m[0;1;35mwarning: [0m[1m'kUTTypeGIF' is deprecated: first deprecated in macOS 12.0 - Use UTTypeGIF or UTType.gif (swift) instead. [-Wdeprecated-declarations][0m
  516 |     [0;34mreturn[0m LoadImageFromIOStream (src, kUTTypeGIF);[0m
      | [0;1;32m                                       ^
[0m[1m/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h:729:26: [0m[0;1;36mnote: [0m'kUTTypeGIF' has been explicitly marked deprecated here[0m
  729 | [0;34mextern[0m [0;34mconst[0m CFStringRef kUTTypeGIF                                  API_DEPRECATED([0;32m"Use UTTypeGIF or UTType.gif (swift) instead."[0m, ios([0;32m3.0[0m, [0;32m15.0[0m), macos([0;32m10.4[0m, [0;32m12.0[0m), tvos([0;32m9.0[0m, [0;32m15.0[0m), watchos([0;32m1.0[0m, [0;32m8.0[0m));[0m
      | [0;1;32m                         ^
[0m[1m/nix/var/nix/builds/nix-37666-1546321122/source/src/IMG_ImageIO.m:544:39: [0m[0;1;35mwarning: [0m[1m'kUTTypeTIFF' is deprecated: first deprecated in macOS 12.0 - Use UTTypeTIFF or UTType.tiff (swift) instead. [-Wdeprecated-declarations][0m
  544 |     [0;34mreturn[0m LoadImageFromIOStream(src, kUTTypeTIFF);[0m
      | [0;1;32m                                      ^
[0m[1m/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h:727:26: [0m[0;1;36mnote: [0m'kUTTypeTIFF' has been explicitly marked deprecated here[0m
  727 | [0;34mextern[0m [0;34mconst[0m CFStringRef kUTTypeTIFF                                 API_DEPRECATED([0;32m"Use UTTypeTIFF or UTType.tiff (swift) instead."[0m, ios([0;32m3.0[0m, [0;32m15.0[0m), macos([0;32m10.4[0m, [0;32m12.0[0m), tvos([0;32m9.0[0m, [0;32m15.0[0m), watchos([0;32m1.0[0m, [0;32m8.0[0m));[0m
      | [0;1;32m                         ^
[0m5 warnings generated.
[ 78%] [1m[32mLinking C shared library libSDL3_image.dylib[0m
[ 78%] Built target SDL3_image-shared
[ 85%] [32mBuilding C object CMakeFiles/showanim.dir/examples/showanim.c.o[0m
[ 85%] [32mBuilding C object CMakeFiles/showimage.dir/examples/showimage.c.o[0m
[ 89%] [1m[32mLinking C executable showanim[0m
[ 92%] [1m[32mLinking C executable showimage[0m
[ 92%] Built target showimage
[ 92%] Built target showanim
[ 96%] [32mBuilding C object test/CMakeFiles/testimage.dir/main.c.o[0m
[100%] [1m[32mLinking C executable testimage[0m
[100%] Built target testimage
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash VERBOSE=y test
[36mRunning tests...[0m
/nix/store/syg57akx2cvcc8kamsravsxf1gypwvlv-cmake-4.1.2/bin/ctest 
Test project /nix/var/nix/builds/nix-37666-1546321122/source/build
    Start 1: testimage
1/1 Test #1: testimage ........................***Failed    3.63 sec
2026-01-01 11:13:25.542 testimage[38225:10659922]  01/01/26 11:13:25: ::::: Test Run /w seed 'FFV2CM6EQZWNNUAB' started
2026-01-01 11:13:25.542 testimage[38225:10659922]  01/01/26 11:13:25: ===== Test Suite 1: 'img' started
2026-01-01 11:13:25.542 testimage[38225:10659922]  01/01/26 11:13:25: [0;93m----- Test Case 1.1: 'Images' started[0m
2026-01-01 11:13:25.542 testimage[38225:10659922]  01/01/26 11:13:25: Test Description: 'Load and save various image formats'
2026-01-01 11:13:25.542 testimage[38225:10659922]  01/01/26 11:13:25: Test Iteration 1: execKey 1656859794815081542
2026-01-01 11:13:25.543 testimage[38225:10659922]  01/01/26 11:13:25: Testing ability to load format AVIF
2026-01-01 11:13:25.543 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Building filename should succeed ()': [0;32mPassed[0m
2026-01-01 11:13:25.543 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Building ref filename should succeed ()': [0;32mPassed[0m
2026-01-01 11:13:25.543 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'About to call SDL_LoadBMP("/nix/var/nix/builds/nix-37666-1546321122/source/test/sample.bmp")': [0;32mPassed[0m
2026-01-01 11:13:25.543 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Loading reference should succeed ()': [0;32mPassed[0m
2026-01-01 11:13:25.543 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'About to call IMG_Load("/nix/var/nix/builds/nix-37666-1546321122/source/test/sample.avif")': [0;32mPassed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Load /nix/var/nix/builds/nix-37666-1546321122/source/test/sample.avif ()': [0;32mPassed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Expected width 23 px, got 23': [0;32mPassed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Expected height 42 px, got 42': [0;32mPassed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Converting to RGBA should succeed ()': [0;32mPassed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922]  01/01/26 11:13:25: Assert 'Converting to RGBA should succeed ()': [0;32mPassed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Comparison of pixels with allowable error of 300 failed 966 times.
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Reference surface format: SDL_PIXELFORMAT_ABGR8888
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Actual surface format: SDL_PIXELFORMAT_ABGR8888
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: First detected occurrence at position 0,0 with a squared RGB-difference of 63509.
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Reference pixel: R=252 G=2 B=1 A=255
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Actual pixel   : R=0 G=0 B=0 A=255
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Surfaces from failed comparison saved as 'CompareSurfaces0001_TestOutput.bmp' and 'CompareSurfaces0001_Reference.bmp'
2026-01-01 11:13:25.574 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Assert 'Surface differed from reference by at most 300 in 966 pixels': [0;31mFailed[0m
2026-01-01 11:13:25.574 testimage[38225:10659922] /nix/var/nix/builds/nix-37666-1546321122/source/test/sample.avif:
2026-01-01 11:13:25.574 testimage[38225:10659922]   Pixels:
2026-01-01 11:13:25.574 testimage[38225:10659922]     
2026-01-01 11:13:25.574 testimage[38225:10659922] 00
2026-01-01 11:13:25.575 testimage[38225:10659922] 00
2026-01-01 11:13:25.575 testimage[38225:10659922] 00
2026-01-01 11:13:25.575 testimage[38225:10659922] ff
-- ommitted, too long--
```
