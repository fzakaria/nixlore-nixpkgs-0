From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu7: init
Date: Thu, 15 Jan 2026 04:31:23 +0000
Message-ID: <479283.c3752863120@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283#issuecomment-3752863120
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ipu7x-camera-hal` and `ipu75xa-camera-hal` seem to be broken:

Sorry, I had only tested my build on top of nixos-25.11, didn't expect it would not compile against master.
I backported a patch https://github.com/intel/ipu7-camera-hal/pull/25 to fix the build, reason why not pulling newer revisions of ipu7-camera-hal is it would introduce other build failures.

Make errors
```
error: Cannot build '/nix/store/b3n3l5cwjxv7fjifajsqzs0s54z3l6f0-ipu7x-camera-hal-unstable-2025-01-15.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/50405ylhac2wxmm4p4v5fw4ijiaid0xf-ipu7x-camera-hal-unstable-2025-01-15
       Last 25 log lines:
       >    37 | typedef aic::IaAicUpscalerFragDesc StaticGraphUpscalerFragmentDesc;
       >       |              ^~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [CMakeFiles/camhalipu7x_static.dir/build.make:107: CMakeFiles/camhalipu7x_static.dir/src/3a/intel3a/Intel3AParameter.cpp.o] Error 1
       > In file included from /build/source/src/3a/LensManager.cpp:22:
       > /build/source/src/iutils/CameraLog.h: In constructor 'icamera::ScopedTrace::ScopedTrace(int, const char*)':
       > /build/source/src/iutils/CameraLog.h:196:20: warning: comparison of integer expressions of different signedness: 'int' and 'uint32_t' {aka 'unsigned int'} [-Wsign-compare]
       >   196 |         if (mLevel <= gLogLevel) {
       >       |             ~~~~~~~^~~~~~~~~~~~
       > /build/source/src/iutils/CameraLog.h: In destructor 'icamera::ScopedTrace::~ScopedTrace()':
       > /build/source/src/iutils/CameraLog.h:202:20: warning: comparison of integer expressions of different signedness: 'int' and 'uint32_t' {aka 'unsigned int'} [-Wsign-compare]
       >   202 |         if (mLevel <= gLogLevel) {
       >       |             ~~~~~~~^~~~~~~~~~~~
       > In file included from /build/source/modules/ipu_desc/ipu7x/Ipu7xStaticGraphAutogen.h:34,
       >                  from /build/source/src/platformdata/gc/IGraphType.h:24,
       >                  from /build/source/src/platformdata/gc/GraphConfig.h:27,
       >                  from /build/source/src/platformdata/PlatformData.h:30,
       >                  from /build/source/src/3a/LensManager.cpp:23:
       > /build/source/modules/ipu_desc/ipu7x/Ipu7xStaticGraphTypesAutogen.h: At global scope:
       > /build/source/modules/ipu_desc/ipu7x/Ipu7xStaticGraphTypesAutogen.h:37:14: error: 'IaAicUpscalerFragDesc' in namespace 'aic' does not name a type
       >    37 | typedef aic::IaAicUpscalerFragDesc StaticGraphUpscalerFragmentDesc;
       >       |              ^~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [CMakeFiles/camhalipu7x_static.dir/build.make:149: CMakeFiles/camhalipu7x_static.dir/src/3a/SensorManager.cpp.o] Error 1
       > make[2]: *** [CMakeFiles/camhalipu7x_static.dir/build.make:163: CMakeFiles/camhalipu7x_static.dir/src/3a/LensManager.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:357: CMakeFiles/camhalipu7x_static.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
```
