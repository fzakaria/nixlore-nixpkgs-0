From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.hdrhistogram_c
Date: Wed, 05 Aug 2026 16:30:43 +0000
Message-ID: <549561.c5194490578@nixpkgs.nixlore.dev>
In-Reply-To: <549561@nixpkgs.nixlore.dev>
References: <549561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549561#issuecomment-5194490578
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hdrhistogram_c tries to build for both shard and static library by default. https://github.com/HdrHistogram/HdrHistogram_c/blob/df64f85d24fb8fd683e839adf6eec55df0fcde8e/src/CMakeLists.txt#L63-L73

which (partially?) causes above failure. so I added a cmakeFlags below to hdrhistogram_c
```nix
  cmakeFlags = lib.optional stdenv.hostPlatform.isStatic [
    "-DHDR_HISTOGRAM_BUILD_SHARED=OFF"
    "-DHDR_HISTOGRAM_BUILD_STATIC=ON"
    "-DHDR_HISTOGRAM_INSTALL_SHARED=OFF"
    "-DHDR_HISTOGRAM_INSTALL_STATIC=ON"
  ];
```
got new error.
```
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash
[ 20%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_histogram_log.c.o
[ 20%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_interval_recorder.c.o
[ 20%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_thread.c.o
[ 23%] Building C object examples/CMakeFiles/hiccup.dir/hiccup.c.o
[ 20%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_encoding.c.o
[ 23%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_time.c.o
[ 23%] Building C object examples/CMakeFiles/hdr_decoder.dir/hdr_decoder.c.o
[ 26%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_histogram.c.o
[ 30%] Building C object src/CMakeFiles/hdr_histogram_static.dir/hdr_writer_reader_phaser.c.o
/build/source/examples/hdr_decoder.c:14:10: fatal error: hdr/hdr_histogram.h: No such file or directory
   14 | #include <hdr/hdr_histogram.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [examples/CMakeFiles/hdr_decoder.dir/build.make:79: examples/CMakeFiles/hdr_decoder.dir/hdr_decoder.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1341: examples/CMakeFiles/hdr_decoder.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
/build/source/examples/hiccup.c:20:10: fatal error: hdr/hdr_histogram.h: No such file or directory
   20 | #include <hdr/hdr_histogram.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [examples/CMakeFiles/hiccup.dir/build.make:79: examples/CMakeFiles/hiccup.dir/hiccup.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1373: examples/CMakeFiles/hiccup.dir/all] Error 2
[ 33%] Linking C static library libhdr_histogram_static.a
[ 33%] Built target hdr_histogram_static
make: *** [Makefile:166: all] Error 2
```
so I can finally build it by adding `"-DHDR_HISTOGRAM_BUILD_PROGRAMS=OFF"` to `cmakeFlags` but it almost certainly is a hack.
