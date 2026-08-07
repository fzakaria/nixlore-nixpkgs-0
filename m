From: "schnow265" <schnow265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: whisper-cpp
Date: Fri, 07 Aug 2026 14:46:42 +0000
Message-ID: <544635.c5218506454@nixpkgs.nixlore.dev>
In-Reply-To: <544635@nixpkgs.nixlore.dev>
References: <544635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544635#issuecomment-5218506454
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have extracted the same git commit of the remote that nixpkgs is using (even grabbed the tarball to be consistent) and built with my host tools (no nix env). The compile worked.

Here is another (weird) thing: `nix develop` can compile it.

Shell log from `nix develop` build
```shell
$ nix develop nixpkgs#whisper-cpp --unpack
Running phase: unpackPhase
unpacking source archive /nix/store/i0xyc1i8sci4g7ccpmq8xfavgwv9cr1v-source
source root is source

$ cd source
$ nix develop nixpkgs#whisper-cpp --configure
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/Users/scaletto/Projects/clones/source/outputs/out/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/Users/scaletto/Projects/clones/source/outputs/out/libexec -DCMAKE_INSTALL_LIBDIR=/Users/scaletto/Projects/clones/source/outputs/out/lib -DCMAKE_INSTALL_DOCDIR=/Users/scaletto/Projects/clones/source/outputs/out/share/doc/whisper-cpp -DCMAKE_INSTALL_INFODIR=/Users/scaletto/Projects/clones/source/outputs/out/share/info -DCMAKE_INSTALL_MANDIR=/Users/scaletto/Projects/clones/source/outputs/out/share/man -DCMAKE_INSTALL_INCLUDEDIR=/Users/scaletto/Projects/clones/source/outputs/out/include -DCMAKE_INSTALL_SBINDIR=/Users/scaletto/Projects/clones/source/outputs/out/sbin -DCMAKE_INSTALL_BINDIR=/Users/scaletto/Projects/clones/source/outputs/out/bin -DCMAKE_INSTALL_NAME_DIR=/Users/scaletto/Projects/clones/source/outputs/out/lib -DCMAKE_STRIP=/nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/Users/scaletto/Projects/clones/source/outputs/out -DWHISPER_BUILD_EXAMPLES:BOOL=TRUE -DGGML_CUDA:BOOL=FALSE -DGGML_HIPBLAS:BOOL=FALSE -DGGML_VULKAN:BOOL=FALSE -DWHISPER_SDL2:BOOL=TRUE -DGGML_LTO:BOOL=TRUE -DGGML_NATIVE:BOOL=FALSE -DBUILD_SHARED_LIBS:BOOL=TRUE -DWHISPER_COREML:BOOL=TRUE -DWHISPER_COREML_ALLOW_FALLBACK:BOOL=TRUE -DCMAKE_C_FLAGS:STRING=-D__ARM_FEATURE_DOTPROD=1 -DGGML_METAL:BOOL=TRUE -DGGML_METAL_EMBED_LIBRARY:BOOL=TRUE
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Git: /nix/store/rim5n939lwjc8mah63ld1q31i6n7bvf0-git-2.55.0/bin/git (found version "2.55.0")
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
-- The ASM compiler identification is Clang with GNU-like command-line
-- Found assembler: /nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/clang
-- Setting GGML_NATIVE_DEFAULT to OFF
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
CMake Warning at ggml/src/CMakeLists.txt:64 (message):
  IPO is not supported: Change Dir:
  '/Users/scaletto/Projects/clones/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/bin'



  Run Build Command(s):
  /nix/store/7k28pkdms9i9bzm4aia91ykwlc5iv3f4-ninja-1.13.2/bin/ninja -v

  [1/4]
  /nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/clang++
  -g -flto=thin -arch arm64 -isysroot
  /nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
  -mmacosx-version-min=14.0 -MD -MT CMakeFiles/foo.dir/foo.cpp.o -MF
  CMakeFiles/foo.dir/foo.cpp.o.d -o CMakeFiles/foo.dir/foo.cpp.o -c
  /Users/scaletto/Projects/clones/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/src/foo.cpp

  [2/4]
  /nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/clang++
  -g -flto=thin -arch arm64 -isysroot
  /nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
  -mmacosx-version-min=14.0 -MD -MT CMakeFiles/boo.dir/main.cpp.o -MF
  CMakeFiles/boo.dir/main.cpp.o.d -o CMakeFiles/boo.dir/main.cpp.o -c
  /Users/scaletto/Projects/clones/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/src/main.cpp

  [3/4] : &&
  /nix/store/np3zapl48xswin9n42a4823368jrinmm-cmake-4.3.4/bin/cmake -E rm -f
  libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a
  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
  libfoo.a &&
  /nix/store/np3zapl48xswin9n42a4823368jrinmm-cmake-4.3.4/bin/cmake -E touch
  libfoo.a && :

  FAILED: [code=127] libfoo.a

  : && /nix/store/np3zapl48xswin9n42a4823368jrinmm-cmake-4.3.4/bin/cmake -E
  rm -f libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a
  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
  libfoo.a &&
  /nix/store/np3zapl48xswin9n42a4823368jrinmm-cmake-4.3.4/bin/cmake -E touch
  libfoo.a && :

  sh: line 1: CMAKE_CXX_COMPILER_AR-NOTFOUND: command not found

  ninja: build stopped: subcommand failed.





-- ccache found, compilation results will be cached. Disable with GGML_CCACHE=OFF.
-- CMAKE_SYSTEM_PROCESSOR: arm64
-- GGML_SYSTEM_ARCH: ARM
-- Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES)
-- Could NOT find OpenMP_CXX (missing: OpenMP_CXX_FLAGS OpenMP_CXX_LIB_NAMES)
-- Could NOT find OpenMP (missing: OpenMP_C_FOUND OpenMP_CXX_FOUND)
CMake Warning at ggml/src/CMakeLists.txt:231 (message):
  OpenMP not found


-- Including CPU backend
-- Accelerate framework found
-- ARM detected
-- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E
-- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E - Failed
-- Checking for ARM features using flags:
-- Performing Test HAVE_DOTPROD
-- Performing Test HAVE_DOTPROD - Success
-- Performing Test HAVE_SVE
-- Performing Test HAVE_SVE - Failed
-- Performing Test HAVE_MATMUL_INT8
-- Performing Test HAVE_MATMUL_INT8 - Failed
-- Performing Test HAVE_FMA
-- Performing Test HAVE_FMA - Success
-- Performing Test HAVE_FP16_VECTOR_ARITHMETIC
-- Performing Test HAVE_FP16_VECTOR_ARITHMETIC - Success
-- Performing Test HAVE_SME
-- Performing Test HAVE_SME - Failed
-- Adding CPU backend variant ggml-cpu:
-- Looking for dgemm_
-- Looking for dgemm_ - found
-- Found BLAS: /nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Accelerate.framework
-- BLAS found, Libraries: /nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Accelerate.framework
-- BLAS found, Includes:
-- Including BLAS backend
-- Metal framework found
-- Including METAL backend
-- ggml version: 0.15.1
-- ggml commit:  unknown
-- CoreML framework found
-- SDL2_INCLUDE_DIRS = /nix/store/dj7719q7dd9wqqlm0w976sv3pyxa3aq9-sdl2-compat-2.32.70-dev/include;/nix/store/dj7719q7dd9wqqlm0w976sv3pyxa3aq9-sdl2-compat-2.32.70-dev/include/SDL2;/nix/store/dj7719q7dd9wqqlm0w976sv3pyxa3aq9-sdl2-compat-2.32.70-dev/include/SDL2;/nix/store/dj7719q7dd9wqqlm0w976sv3pyxa3aq9-sdl2-compat-2.32.70-dev/include/SDL2
-- SDL2_LIBRARIES    = SDL2::SDL2main;SDL2::SDL2
-- Configuring done (2.1s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /Users/scaletto/Projects/clones/source/build
cmake: enabled parallel building
cmake: enabled parallel installing

$ cd build
$ nix develop nixpkgs#whisper-cpp --build
Running phase: buildPhase
build flags: -j15
[1/256] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml.c.o
[2/256] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o
[3/256] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml-quants.c.o
[4/256] Building C object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.c.o
[5/256] Building C object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/quants.c.o
[6/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/hbm.cpp.o
[7/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-threading.cpp.o
[8/256] Building C object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/arch/arm/quants.c.o
[9/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml.cpp.o
[10/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/traits.cpp.o
[11/256] Building C object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-compat.m.o
/Users/scaletto/Projects/clones/source/src/coreml/whisper-compat.m:8:1: warning: category is implementing a method which will also be implemented by its primary class [-Wobjc-protocol-method-implementation]
    8 | - (void) predictionFromFeatures:(id<MLFeatureProvider>) input
      | ^
/nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h:75:1: note: method 'predictionFromFeatures:completionHandler:' declared here
   75 | - (void)predictionFromFeatures:(id<MLFeatureProvider>)input
      | ^
/Users/scaletto/Projects/clones/source/src/coreml/whisper-compat.m:20:1: warning: category is implementing a method which will also be implemented by its primary class [-Wobjc-protocol-method-implementation]
   20 | - (void) predictionFromFeatures:(id<MLFeatureProvider>) input
      | ^
/nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h:87:1: note: method 'predictionFromFeatures:options:completionHandler:' declared here
   87 | - (void)predictionFromFeatures:(id<MLFeatureProvider>)input
      | ^
2 warnings generated.
[12/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/mmq.cpp.o
[13/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/amx.cpp.o
[14/256] Building C object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder-impl.m.o
[15/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.cpp.o
[16/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-backend.cpp.o
[17/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-opt.cpp.o
[18/256] Building CXX object examples/deprecation-warning/CMakeFiles/main.dir/deprecation-warning.cpp.o
[19/256] Building CXX object examples/deprecation-warning/CMakeFiles/bench.dir/deprecation-warning.cpp.o
[20/256] Linking CXX executable bin/main
[21/256] Linking CXX executable bin/bench
[22/256] Building CXX object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o
[23/256] Building CXX object examples/deprecation-warning/CMakeFiles/command.dir/deprecation-warning.cpp.o
[24/256] Building CXX object examples/CMakeFiles/common-sdl.dir/common-sdl.cpp.o
[25/256] Building CXX object examples/deprecation-warning/CMakeFiles/stream.dir/deprecation-warning.cpp.o
[26/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/arch/arm/repack.cpp.o
[27/256] Linking CXX static library examples/libcommon-sdl.a
[28/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/vec.cpp.o
[29/256] Linking CXX executable bin/command
[30/256] Linking CXX executable bin/stream
[31/256] Linking CXX shared library src/libwhisper.coreml.dylib
[32/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-backend-meta.cpp.o
[33/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/unary-ops.cpp.o
[34/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/gguf.cpp.o
[35/256] Linking CXX shared library ggml/src/libggml-base.0.15.1.dylib
[36/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/binary-ops.cpp.o
[37/256] Creating library symlink ggml/src/libggml-base.0.dylib ggml/src/libggml-base.dylib
[38/256] Generate assembly for embedded Metal library
Embedding Metal library
[39/256] Building C object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/ggml-metal-device.m.o
[40/256] Building C object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/ggml-metal-context.m.o
[41/256] Building CXX object ggml/src/ggml-blas/CMakeFiles/ggml-blas.dir/ggml-blas.cpp.o
[42/256] Building ASM object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/autogenerated/ggml-metal-embed.s.o
[43/256] Linking CXX shared library ggml/src/ggml-blas/libggml-blas.0.15.1.dylib
[44/256] Creating library symlink ggml/src/ggml-blas/libggml-blas.0.dylib ggml/src/ggml-blas/libggml-blas.dylib
[45/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/repack.cpp.o
[46/256] Building CXX object ggml/src/CMakeFiles/ggml.dir/ggml-backend-dl.cpp.o
[47/256] Building CXX object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/ggml-metal.cpp.o
[48/256] Building CXX object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/ggml-metal-common.cpp.o
[49/256] Building CXX object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/ggml-metal-device.cpp.o
[50/256] Building CXX object examples/CMakeFiles/common.dir/grammar-parser.cpp.o
[51/256] Building CXX object tests/CMakeFiles/test-common-utf8.dir/test-common-utf8.cpp.o
[52/256] Building CXX object examples/wchess/libwchess/CMakeFiles/wchess-core.dir/WChess.cpp.o
[53/256] Building CXX object ggml/src/CMakeFiles/ggml.dir/ggml-backend-reg.cpp.o
[54/256] Building CXX object ggml/src/ggml-metal/CMakeFiles/ggml-metal.dir/ggml-metal-ops.cpp.o
[55/256] Building CXX object examples/wchess/libwchess/CMakeFiles/wchess-core.dir/Chessboard.cpp.o
[56/256] Linking CXX shared library ggml/src/ggml-metal/libggml-metal.0.15.1.dylib
[57/256] Creating library symlink ggml/src/ggml-metal/libggml-metal.0.dylib ggml/src/ggml-metal/libggml-metal.dylib
[58/256] Building CXX object tests/CMakeFiles/test-vad.dir/test-vad.cpp.o
[59/256] Building CXX object tests/CMakeFiles/test-vad-full.dir/test-vad-full.cpp.o
[60/256] Building CXX object examples/bench/CMakeFiles/whisper-bench.dir/bench.cpp.o
[61/256] Building CXX object examples/CMakeFiles/common.dir/common-ggml.cpp.o
[62/256] Building CXX object examples/vad-speech-segments/CMakeFiles/whisper-vad-speech-segments.dir/speech.cpp.o
[63/256] Building CXX object examples/quantize/CMakeFiles/whisper-quantize.dir/quantize.cpp.o
[64/256] Building CXX object examples/stream/CMakeFiles/whisper-stream.dir/stream.cpp.o
[65/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama.cpp.o
[66/256] Building CXX object examples/CMakeFiles/common.dir/common.cpp.o
[67/256] Building CXX object examples/cli/CMakeFiles/whisper-cli.dir/cli.cpp.o
[68/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-arch.cpp.o
[69/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ops.cpp.o
[70/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-adapter.cpp.o
[71/256] Linking CXX shared library ggml/src/libggml-cpu.0.15.1.dylib
[72/256] Creating library symlink ggml/src/libggml-cpu.0.dylib ggml/src/libggml-cpu.dylib
[73/256] Building CXX object examples/command/CMakeFiles/whisper-command.dir/command.cpp.o
[74/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-cparams.cpp.o
[75/256] Linking CXX shared library ggml/src/libggml.0.15.1.dylib
[76/256] Creating library symlink ggml/src/libggml.0.dylib ggml/src/libggml.dylib
[77/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-hparams.cpp.o
[78/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-batch.cpp.o
[79/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-chat.cpp.o
[80/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-io.cpp.o
[81/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-impl.cpp.o
[82/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/talk-llama.cpp.o
[83/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-mmap.cpp.o
[84/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-kv-cache-iswa.cpp.o
[85/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-kv-cache-dsa.cpp.o
[86/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-memory.cpp.o
[87/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-memory-hybrid.cpp.o
[88/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-graph.cpp.o
[89/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-context.cpp.o
[90/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-memory-recurrent.cpp.o
[91/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-memory-hybrid-iswa.cpp.o
[92/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-model-saver.cpp.o
[93/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-grammar.cpp.o
[94/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/afmoe.cpp.o
[95/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/unicode-data.cpp.o
[96/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/apertus.cpp.o
[97/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/arcee.cpp.o
[98/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/arctic.cpp.o
[99/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/baichuan.cpp.o
[100/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/arwkv7.cpp.o
[101/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/bailingmoe.cpp.o
[102/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-model-loader.cpp.o
[103/256] Building CXX object src/CMakeFiles/whisper.dir/whisper.cpp.o
[104/256] Linking CXX shared library src/libwhisper.1.8.7.dylib
[105/256] Creating library symlink src/libwhisper.1.dylib src/libwhisper.dylib
[106/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-kv-cache.cpp.o
[107/256] Building CXX object examples/CMakeFiles/common.dir/common-whisper.cpp.o
In file included from /Users/scaletto/Projects/clones/source/examples/common-whisper.cpp:247:
/Users/scaletto/Projects/clones/source/examples/stb_vorbis.c:1404:75: warning: pointer comparison always evaluates to false [-Wtautological-compare]
 1404 |       if (f->stream_start + loc >= f->stream_end || f->stream_start + loc < f->stream_start) {
      |                                                                           ^
1 warning generated.
[108/256] Linking CXX static library examples/libcommon.a
[109/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-quant.cpp.o
[110/256] Building CXX object examples/server/CMakeFiles/whisper-server.dir/server.cpp.o
In file included from /Users/scaletto/Projects/clones/source/examples/server/server.cpp:6:
/Users/scaletto/Projects/clones/source/examples/json.hpp:24314:35: warning: identifier '_json' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24314 | inline nlohmann::json operator "" _json(const char* s, std::size_t n)
       |                       ~~~~~~~~~~~~^~~~~
       |                       operator""_json
/Users/scaletto/Projects/clones/source/examples/json.hpp:24322:49: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24322 | inline nlohmann::json::json_pointer operator "" _json_pointer(const char* s, std::size_t n)
       |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                     operator""_json_pointer
/Users/scaletto/Projects/clones/source/examples/json.hpp:24386:58: warning: identifier '_json' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24386 |     using nlohmann::literals::json_literals::operator "" _json; // NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~
       |                                              operator""_json
/Users/scaletto/Projects/clones/source/examples/json.hpp:24387:58: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24387 |     using nlohmann::literals::json_literals::operator "" _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                              operator""_json_pointer
4 warnings generated.
[111/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-sampler.cpp.o
[112/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/bailingmoe2.cpp.o
[113/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/bert.cpp.o
[114/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/bitnet.cpp.o
[115/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/bloom.cpp.o
[116/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/chatglm.cpp.o
[117/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/chameleon.cpp.o
[118/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-vocab.cpp.o
[119/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/cogvlm.cpp.o
[120/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/codeshell.cpp.o
[121/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/cohere2.cpp.o
[122/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-model.cpp.o
[123/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/command-r.cpp.o
[124/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/dbrx.cpp.o
[125/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/deci.cpp.o
[126/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/deepseek.cpp.o
[127/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/deepseek2.cpp.o
[128/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/unicode.cpp.o
[129/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/deepseek2ocr.cpp.o
[130/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/dots1.cpp.o
[131/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/delta-net-base.cpp.o
[132/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/dream.cpp.o
[133/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/deepseek32.cpp.o
[134/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/ernie4-5-moe.cpp.o
[135/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/eagle3.cpp.o
[136/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/ernie4-5.cpp.o
[137/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/eurobert.cpp.o
[138/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/exaone-moe.cpp.o
[139/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/exaone.cpp.o
[140/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/exaone4.cpp.o
[141/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/falcon-h1.cpp.o
[142/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/falcon.cpp.o
[143/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma-embedding.cpp.o
[144/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma.cpp.o
[145/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma2.cpp.o
[146/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma3.cpp.o
[147/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma4-assistant.cpp.o
[148/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma3n.cpp.o
[149/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/glm-dsa.cpp.o
[150/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gemma4.cpp.o
[151/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/glm4-moe.cpp.o
[152/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/glm4.cpp.o
[153/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gpt2.cpp.o
[154/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/gptneox.cpp.o
[155/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/granite-hybrid.cpp.o
[156/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/granite-moe.cpp.o
[157/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/grok.cpp.o
[158/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/grovemoe.cpp.o
[159/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/hunyuan-dense.cpp.o
[160/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/granite.cpp.o
[161/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/hunyuan-moe.cpp.o
[162/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/internlm2.cpp.o
[163/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/hunyuan-vl.cpp.o
[164/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/jais.cpp.o
[165/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/jais2.cpp.o
[166/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/jamba.cpp.o
[167/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/jina-bert-v2.cpp.o
[168/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/jina-bert-v3.cpp.o
[169/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/kimi-linear.cpp.o
[170/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/lfm2moe.cpp.o
[171/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/llada-moe.cpp.o
[172/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/llada.cpp.o
[173/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/lfm2.cpp.o
[174/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/llama-embed.cpp.o
[175/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/llama.cpp.o
[176/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/llama4.cpp.o
[177/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/maincoder.cpp.o
[178/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mamba-base.cpp.o
[179/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mamba.cpp.o
[180/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mamba2.cpp.o
[181/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mellum.cpp.o
[182/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mimo2.cpp.o
[183/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/minicpm.cpp.o
[184/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/minicpm3.cpp.o
[185/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/minimax-m2.cpp.o
[186/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mistral4.cpp.o
[187/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mistral3.cpp.o
[188/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/modern-bert.cpp.o
[189/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/nemotron-h-moe.cpp.o
[190/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/mpt.cpp.o
[191/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/nemotron-h.cpp.o
[192/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/nemotron.cpp.o
[193/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/neo-bert.cpp.o
[194/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/nomic-bert-moe.cpp.o
[195/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/nomic-bert.cpp.o
[196/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/olmo.cpp.o
[197/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/olmo2.cpp.o
[198/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/olmoe.cpp.o
[199/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/openai-moe.cpp.o
[200/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/openelm.cpp.o
[201/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/paddleocr.cpp.o
[202/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/orion.cpp.o
[203/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/pangu-embed.cpp.o
[204/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/phi2.cpp.o
[205/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/phi3.cpp.o
[206/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/phimoe.cpp.o
[207/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/plamo.cpp.o
[208/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/plamo3.cpp.o
[209/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/plamo2.cpp.o
[210/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/plm.cpp.o
[211/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen.cpp.o
[212/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen2.cpp.o
[213/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen2moe.cpp.o
[214/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen2vl.cpp.o
[215/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen3.cpp.o
[216/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen3moe.cpp.o
[217/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen35moe.cpp.o
[218/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen35.cpp.o
[219/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen3vl.cpp.o
[220/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen3next.cpp.o
[221/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/qwen3vlmoe.cpp.o
[222/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/refact.cpp.o
[223/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/rnd1.cpp.o
[224/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/rwkv6-base.cpp.o
[225/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/rwkv6.cpp.o
[226/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/rwkv6qwen2.cpp.o
[227/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/rwkv7-base.cpp.o
[228/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/rwkv7.cpp.o
[229/256] Linking CXX static library examples/wchess/libwchess/libwchess-core.a
[230/256] Linking CXX executable bin/test-common-utf8
[231/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/seed-oss.cpp.o
[232/256] Linking CXX executable bin/test-vad
[233/256] Linking CXX executable bin/test-vad-full
[234/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/smallthinker.cpp.o
[235/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/smollm3.cpp.o
[236/256] Linking CXX executable bin/whisper-cli
[237/256] Linking CXX executable bin/whisper-bench
[238/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/starcoder.cpp.o
[239/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/stablelm.cpp.o
[240/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/starcoder2.cpp.o
[241/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/t5encoder.cpp.o
[242/256] Linking CXX executable bin/whisper-server
[243/256] Linking CXX executable bin/whisper-quantize
[244/256] Linking CXX executable bin/whisper-vad-speech-segments
[245/256] Linking CXX executable bin/whisper-stream
[246/256] Linking CXX executable bin/whisper-command
[247/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/step35.cpp.o
[248/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/t5.cpp.o
[249/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/talkie.cpp.o
[250/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/wavtokenizer-dec.cpp.o
[251/256] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/models/xverse.cpp.o
[252/256] Linking CXX executable bin/whisper-talk-llama
[253/256] Building CXX object examples/wchess/wchess.cmd/CMakeFiles/wchess.dir/wchess.cmd.cpp.o
[254/256] Linking CXX executable bin/wchess
[255/256] Building CXX object examples/lsp/CMakeFiles/whisper-lsp.dir/lsp.cpp.o
In file included from /Users/scaletto/Projects/clones/source/examples/lsp/lsp.cpp:4:
/Users/scaletto/Projects/clones/source/examples/json.hpp:24314:35: warning: identifier '_json' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24314 | inline nlohmann::json operator "" _json(const char* s, std::size_t n)
       |                       ~~~~~~~~~~~~^~~~~
       |                       operator""_json
/Users/scaletto/Projects/clones/source/examples/json.hpp:24322:49: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24322 | inline nlohmann::json::json_pointer operator "" _json_pointer(const char* s, std::size_t n)
       |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                     operator""_json_pointer
/Users/scaletto/Projects/clones/source/examples/json.hpp:24386:58: warning: identifier '_json' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24386 |     using nlohmann::literals::json_literals::operator "" _json; // NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~
       |                                              operator""_json
/Users/scaletto/Projects/clones/source/examples/json.hpp:24387:58: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24387 |     using nlohmann::literals::json_literals::operator "" _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                              operator""_json_pointer
4 warnings generated.
[256/256] Linking CXX executable bin/whisper-lsp

$ ls -Al bin
.rwxr-xr-x scaletto staff  35 KB Fri Aug  7 16:30:17 2026 bench
.rwxr-xr-x scaletto staff  35 KB Fri Aug  7 16:30:17 2026 command
.rwxr-xr-x scaletto staff  35 KB Fri Aug  7 16:30:17 2026 main
.rwxr-xr-x scaletto staff  35 KB Fri Aug  7 16:30:17 2026 stream
.rwxr-xr-x scaletto staff 626 KB Fri Aug  7 16:30:30 2026 test-common-utf8
.rwxr-xr-x scaletto staff 627 KB Fri Aug  7 16:30:30 2026 test-vad
.rwxr-xr-x scaletto staff 626 KB Fri Aug  7 16:30:30 2026 test-vad-full
.rwxr-xr-x scaletto staff 275 KB Fri Aug  7 16:30:30 2026 wchess
.rwxr-xr-x scaletto staff  36 KB Fri Aug  7 16:30:30 2026 whisper-bench
.rwxr-xr-x scaletto staff 857 KB Fri Aug  7 16:30:30 2026 whisper-cli
.rwxr-xr-x scaletto staff 270 KB Fri Aug  7 16:30:30 2026 whisper-command
.rwxr-xr-x scaletto staff 385 KB Fri Aug  7 16:30:32 2026 whisper-lsp
.rwxr-xr-x scaletto staff 151 KB Fri Aug  7 16:30:30 2026 whisper-quantize
.rwxr-xr-x scaletto staff 1.2 MB Fri Aug  7 16:30:30 2026 whisper-server
.rwxr-xr-x scaletto staff 802 KB Fri Aug  7 16:30:30 2026 whisper-stream
.rwxr-xr-x scaletto staff 3.1 MB Fri Aug  7 16:30:30 2026 whisper-talk-llama
.rwxr-xr-x scaletto staff 645 KB Fri Aug  7 16:30:30 2026 whisper-vad-speech-segments
```
So *I think* the culprit can be found in the difference between the [experimental `nix` commands](https://nix.dev/manual/nix/2.35/command-ref/experimental-commands.html) and `nix-shell`.
