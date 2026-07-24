From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama-cuda
Date: Fri, 24 Jul 2026 16:31:40 +0000
Message-ID: <545286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545286
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Configure ollama like this:
```nix
  services.ollama = {
    enable = true;
    package = unstable-pkgs.ollama-cuda;
    home = "/mnt/disk/path";
    loadModels = [
      "list"
      "of"
      "models"
    ];
    host = "127.0.0.1";
    openFirewall = true;
  };
```
And try to build.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
`nix log /nix/store/55pdhdb436bl3idz4lq5n4zhy37kqgaq-ollama-0.32.1.drv`

Sourcing setup-cuda-hook
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Using versionCheckHook
source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
source: added removeStubsFromRunpathHookRegistration to prePhases
Sourcing fix-elf-files.sh
Running phase: removeStubsFromRunpathHookRegistration
@nix { "action": "setPhase", "phase": "removeStubsFromRunpathHookRegistration" }
removeStubsFromRunpathHookRegistration: discovered 'autoFixElfFiles addDriverRunpath' in postFixupHooks; this hook should be unnecessary when linking against stub files!
removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dxczmq8jwk42rfljhykqqfsj2p44navs-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
-- llama/compat: applied 001-llama-cpp-hooks.patch
-- llama/compat: applied models/003-llama-cpp-laguna.patch
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing setupCUDAToolkitCompilers
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
-- The C compiler identification is GNU 14.4.0
-- The CXX compiler identification is GNU 14.4.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Using llama.cpp source override: /build/llama-cpp-src
-- Configuring done (0.3s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_BUILD_WITH_INSTALL_RPATH
    CMAKE_SKIP_BUILD_RPATH
    CUDA_HOST_COMPILER

[0m
-- Build files have been written to: /build/source/build
[  5%] [1m[34mBuilding Ollama Go binary[0m
[  5%] Built target ollama-llama-cpp-source
[ 10%] [1m[34mCreating directories for 'ollama-llama-server-local'[0m
[ 15%] [1m[34mCreating directories for 'ollama-llama-server-cuda_v12'[0m
go: downloading github.com/spf13/cobra v1.7.0
go: downloading github.com/mattn/go-runewidth v0.0.16
go: downloading github.com/containerd/console v1.0.3
go: downloading github.com/olekukonko/tablewriter v0.0.5
[ 21%] [1m[34mNo download step for 'ollama-llama-server-local'[0m
go: downloading github.com/pkg/browser v0.0.0-20240102092130-5ac0b6a4141c
go: downloading golang.org/x/crypto v0.43.0
go: downloading golang.org/x/sync v0.17.0
go: downloading golang.org/x/term v0.36.0
[ 26%] [1m[34mNo download step for 'ollama-llama-server-cuda_v12'[0m
[ 31%] [1m[34mNo update step for 'ollama-llama-server-local'[0m
go: downloading golang.org/x/mod v0.30.0
go: downloading golang.org/x/text v0.30.0
go: downloading github.com/emirpasic/gods/v2 v2.0.0-alpha
[ 36%] [1m[34mNo update step for 'ollama-llama-server-cuda_v12'[0m
go: downloading github.com/google/uuid v1.6.0
go: downloading golang.org/x/image v0.22.0
go: downloading github.com/d4l3k/go-bfloat16 v0.0.0-20211005043715-690c3bdd05f1
[ 42%] [1m[34mNo patch step for 'ollama-llama-server-local'[0m
go: downloading github.com/x448/float16 v0.8.4
go: downloading github.com/charmbracelet/bubbletea v1.3.10
go: downloading github.com/charmbracelet/lipgloss v1.1.0
[ 47%] [1m[34mNo patch step for 'ollama-llama-server-cuda_v12'[0m
go: downloading github.com/wk8/go-ordered-map/v2 v2.1.8
go: downloading github.com/mattn/go-sqlite3 v1.14.24
go: downloading gopkg.in/yaml.v3 v3.0.1
go: downloading github.com/pelletier/go-toml/v2 v2.2.2
[ 52%] [1m[34mPerforming configure step for 'ollama-llama-server-local'[0m
go: downloading github.com/rivo/uniseg v0.4.7
[ 57%] [1m[34mPerforming configure step for 'ollama-llama-server-cuda_v12'[0m
go: downloading golang.org/x/sys v0.37.0
go: downloading github.com/gin-contrib/cors v1.7.2
go: downloading github.com/gin-gonic/gin v1.10.0
go: downloading github.com/klauspost/compress v1.18.3
go: downloading github.com/agnivade/levenshtein v1.1.1
go: downloading github.com/bahlo/generic-list-go v0.2.0
go: downloading github.com/buger/jsonparser v1.1.1
go: downloading github.com/mailru/easyjson v0.7.7
go: downloading github.com/spf13/pflag v1.0.5
go: downloading github.com/charmbracelet/x/ansi v0.10.1
go: downloading github.com/muesli/ansi v0.0.0-20230316100256-276c6243b2f6
go: downloading github.com/muesli/cancelreader v0.2.2
go: downloading github.com/charmbracelet/x/term v0.2.1
go: downloading github.com/pdevine/tensor v0.0.0-20240510204454-f88f4562727c
go: downloading gonum.org/v1/gonum v0.15.0
go: downloading google.golang.org/protobuf v1.34.1
go: downloading github.com/nlpodyssey/gopickle v0.3.0
go: downloading github.com/muesli/termenv v0.16.0
go: downloading github.com/charmbracelet/x/cellbuf v0.0.13-0.20250311204145-2c3ea96c31dd
go: downloading github.com/charmbracelet/colorprofile v0.2.3-0.20250311203215-f60798e515dc
go: downloading github.com/xo/terminfo v0.0.0-20220910002029-abceb7e1c41e
go: downloading github.com/lucasb-eyer/go-colorful v1.2.0
go: downloading github.com/gin-contrib/sse v0.1.0
go: downloading golang.org/x/net v0.46.0
go: downloading github.com/mattn/go-isatty v0.0.20
go: downloading github.com/ugorji/go/codec v1.2.12
go: downloading github.com/go-playground/validator/v10 v10.20.0
go: downloading github.com/aymanbagabas/go-osc52/v2 v2.0.1
-- The C compiler identification is GNU 14.4.0
-- The C compiler identification is GNU 14.4.0
go: downloading github.com/gabriel-vasile/mimetype v1.4.3
go: downloading github.com/go-playground/universal-translator v0.18.1
go: downloading github.com/leodido/go-urn v1.4.0
go: downloading github.com/pkg/errors v0.9.1
go: downloading github.com/apache/arrow/go/arrow v0.0.0-20211112161151-bc219186db40
go: downloading github.com/chewxy/math32 v1.11.0
go: downloading go4.org/unsafe/assume-no-moving-gc v0.0.0-20231121144256-b99613f794b6
go: downloading github.com/google/flatbuffers v24.3.25+incompatible
go: downloading github.com/chewxy/hm v1.0.0
go: downloading gorgonia.org/vecf32 v0.9.0
go: downloading gorgonia.org/vecf64 v0.9.0
go: downloading github.com/gogo/protobuf v1.3.2
go: downloading github.com/golang/protobuf v1.5.4
go: downloading github.com/go-playground/locales v0.14.1
go: downloading github.com/xtgo/set v1.0.0
go: downloading golang.org/x/xerrors v0.0.0-20200804184101-5ec99f83aff1
-- The CXX compiler identification is GNU 14.4.0
-- The CXX compiler identification is GNU 14.4.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working C compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info
go: downloading golang.org/x/exp v0.0.0-20250218142911-aa4b98e5adaa
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Check for working CXX compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mCMAKE_BUILD_TYPE=Release[0m
-- Found Git: /nix/store/0bc160mx4jqdgv5mpbyp9q3lf2my8y0y-git-minimal-2.55.0/bin/git (found version "2.55.0")
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
[0mCMAKE_BUILD_TYPE=Release[0m
-- Found Git: /nix/store/0bc160mx4jqdgv5mpbyp9q3lf2my8y0y-git-minimal-2.55.0/bin/git (found version "2.55.0")
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/gcc
-- Setting GGML_NATIVE_DEFAULT to OFF
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/gcc
-- Setting GGML_NATIVE_DEFAULT to OFF
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- GGML_SYSTEM_ARCH: x86
-- Including CPU backend
-- x86 detected
-- Adding CPU backend variant ggml-cpu-x64:  
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sse42: -msse4.2 GGML_SSE42
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sandybridge: -msse4.2;-mavx GGML_SSE42;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-ivybridge: -msse4.2;-mf16c;-mavx GGML_SSE42;GGML_F16C;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-piledriver: -msse4.2;-mf16c;-mfma;-mavx GGML_SSE42;GGML_F16C;GGML_FMA;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-haswell: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2
-- x86 detected
-- Adding CPU backend variant ggml-cpu-skylakex: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cannonlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cascadelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-icelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cooperlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vnni;-mavx512bf16 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VNNI;GGML_AVX512_BF16
-- x86 detected
-- Adding CPU backend variant ggml-cpu-zen4: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni;-mavx512bf16 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI;GGML_AVX512_BF16
-- x86 detected
-- Adding CPU backend variant ggml-cpu-alderlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavxvnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sapphirerapids: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni;-mavx512bf16;-mamx-tile;-mamx-int8 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI;GGML_AVX512_BF16;GGML_AMX_TILE;GGML_AMX_INT8
-- ggml version: 0.15.3
-- ggml commit:  unknown
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- GGML_SYSTEM_ARCH: x86
-- Including CPU backend
-- x86 detected
-- Adding CPU backend variant ggml-cpu:  
[33mCMake Warning at /build/llama-cpp-src/common/CMakeLists.txt:33 (message):
  Git repository not found; to enable automatic generation of build info,
  make sure Git is installed and the project is a Git repository.

[0m
-- Could not find `nvcc` executable in path specified by environment variable CUDAToolkit_ROOT=/nix/store/fw4rwa76d1yi770zqwmi39n86lmm6y7c-cuda12.9-libcublas-12.9.1.4-dev/nix/store/fnn12qc51zh7n4i8k4f7fsh2xwdpwqsl-cuda12.9-cuda_cudart-12.9.79/nix/store/0039bybz3cwl61rv72d66jd3v1xxy1ph-cuda12.9-libcublas-12.9.1.4-include/nix/store/j3cy9lngp1pjiszrdy5p7b0h5h3f2qpr-cuda12.9-cuda_cccl-12.9.27/nix/store/siysyl7rhja3p4xi28fdiim60zn1yy8m-cuda12.9-libcublas-12.9.1.4-lib
[31mCMake Error at /build/llama-cpp-src/ggml/src/ggml-cuda/CMakeLists.txt:268 (message):
  CUDA Toolkit not found

[0m
-- Configuring incomplete, errors occurred!
make[2]: *** [CMakeFiles/ollama-llama-server-cuda_v12.dir/build.make:100: ollama-llama-server-cuda_v12-prefix/src/ollama-llama-server-cuda_v12-stamp/ollama-llama-server-cuda_v12-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:230: CMakeFiles/ollama-llama-server-cuda_v12.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[33mCMake Warning (dev) at CMakeLists.txt:523 (install):
  Target ggml has PUBLIC_HEADER files but no PUBLIC_HEADER DESTINATION.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[33mCMake Warning (dev) at CMakeLists.txt:523 (install):
  Target llama has PUBLIC_HEADER files but no PUBLIC_HEADER DESTINATION.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[33mCMake Warning (dev) at CMakeLists.txt:523 (install):
  Target mtmd has PRIVATE_HEADER files but no PRIVATE_HEADER DESTINATION.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[33mCMake Warning (dev) at CMakeLists.txt:523 (install):
  Target mtmd has PUBLIC_HEADER files but no PUBLIC_HEADER DESTINATION.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Configuring done (0.4s)
-- Generating done (0.1s)
-- Build files have been written to: /build/source/build/llama-server-local
[ 63%] [1m[34mPerforming build step for 'ollama-llama-server-local'[0m
[  0%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  0%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  0%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  0%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  0%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o[0m
......
[  3%] [1m[32mLinking CXX executable llama-ui-embed[0m
[  3%] Built target llama-ui-embed
[  3%] [1m[34mProvisioning UI assets[0m
[33mCMake Warning at /build/llama-cpp-src/scripts/ui-assets.cmake:353 (message):
  UI: no assets available - building without an embedded UI.  In a
  disconnected environment, download the pre-built UI from a llama.cpp
  release at https://github.com/ggml-org/llama.cpp/releases and extract to
  tools/ui/dist.

[0m
embed: write output file /build/source/build/llama-server-local/_deps/llama_cpp-build/tools/ui/ui.h
embed: write output file /build/source/build/llama-server-local/_deps/llama_cpp-build/tools/ui/ui.cpp
[  3%] Built target llama-ui-assets
[  3%] [32mBuilding CXX object _deps/llama_cpp-build/tools/ui/CMakeFiles/llama-ui.dir/ui.cpp.o[0m
[  3%] [1m[32mLinking CXX static library libllama-ui.a[0m
[  3%] Built target llama-ui
[  3%] [1m[32mLinking CXX shared library ../../../../bin/libggml-base.so[0m
[  3%] Built target ggml-base
........
[  3%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ggml-cpu.c.o[0m
[  3%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu.c.o[0m
[  3%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ggml-cpu.c.o[0m
[  3%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  3%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  4%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/hbm.cpp.o[0m
[  4%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/repack.cpp.o[0m
[  4%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/quants.c.o[0m
[  4%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/ggml-cpu.c.o[0m
[  4%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/quants.c.o[0m
[  4%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  4%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/quants.c.o[0m
[  4%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ggml-cpu.c.o[0m
[  4%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/traits.cpp.o[0m
[  5%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  5%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/traits.cpp.o[0m
[  5%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/repack.cpp.o[0m
[  5%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/ggml-cpu.c.o[0m
[  5%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/repack.cpp.o[0m
[  5%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/hbm.cpp.o[0m
[  6%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/hbm.cpp.o[0m
[  6%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ggml-cpu.c.o[0m
[  6%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  6%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  6%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  7%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/repack.cpp.o[0m
[  7%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  7%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  7%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[  7%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/repack.cpp.o[0m
[  7%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/repack.cpp.o[0m
[  8%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/hbm.cpp.o[0m
[  8%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 10%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/repack.cpp.o[0m
[ 10%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 10%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/hbm.cpp.o[0m
[ 10%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/traits.cpp.o[0m
[ 10%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 11%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/repack.cpp.o[0m
[ 12%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/repack.cpp.o[0m
[ 12%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/repack.cpp.o[0m
[ 12%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/hbm.cpp.o[0m
[ 12%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 12%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/quants.c.o[0m
[ 12%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/hbm.cpp.o[0m
[ 13%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/hbm.cpp.o[0m
[ 13%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 13%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 14%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/repack.cpp.o[0m
[ 15%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/traits.cpp.o[0m
[ 15%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/repack.cpp.o[0m
[ 15%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 15%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 15%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 16%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/vec.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ops.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 17%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/hbm.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/repack.cpp.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/hbm.cpp.o[0m
[ 17%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/quants.c.o[0m
[ 17%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/traits.cpp.o[0m
[ 19%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/repack.cpp.o[0m
[ 19%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/quants.c.o[0m
[ 19%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/quants.c.o[0m
[ 19%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/quants.c.o[0m
[ 19%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/hbm.cpp.o[0m
[ 20%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 20%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 20%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 20%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 20%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 21%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 21%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/quants.c.o[0m
[ 21%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 22%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 22%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/quants.c.o[0m
[ 22%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/traits.cpp.o[0m
[ 22%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 22%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/hbm.cpp.o[0m
[ 22%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/vec.cpp.o[0m
[ 22%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/traits.cpp.o[0m
[ 23%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/hbm.cpp.o[0m
[ 23%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/traits.cpp.o[0m
[ 24%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/hbm.cpp.o[0m
[ 24%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/quants.c.o[0m
[ 24%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/vec.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/traits.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/traits.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/vec.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/vec.cpp.o[0m
[ 25%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/quants.c.o[0m
[ 25%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/quants.c.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/traits.cpp.o[0m
[ 25%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/quants.c.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/ops.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/traits.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ops.cpp.o[0m
[ 25%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/traits.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/traits.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/ops.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ops.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 26%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 28%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 28%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 28%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 28%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 29%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 30%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 30%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 30%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 30%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 30%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 30%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/vec.cpp.o[0m
[ 31%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 31%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 31%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 31%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 31%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 31%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 32%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 32%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ops.cpp.o[0m
[ 32%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/vec.cpp.o[0m
[ 32%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 32%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 33%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 34%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 35%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 35%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/vec.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 35%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/vec.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 35%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 37%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 38%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 38%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/ops.cpp.o[0m
[ 38%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/vec.cpp.o[0m
[ 38%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/ops.cpp.o[0m
[ 38%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/ops.cpp.o[0m
[ 38%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 38%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 39%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 39%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/vec.cpp.o[0m
[ 39%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ops.cpp.o[0m
[ 39%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/vec.cpp.o[0m
In file included from [01m[K/build/llama-cpp-src/ggml/src/ggml-cpu/ops.cpp:6[m[K:
In function '[01m[Kvoid[01;32m[K simd_gemm[m[K(float*, const float*, const float*, int, int, int)[m[K',
    inlined from '[01m[Kvoid[01;32m[K ggml_compute_forward_flash_attn_ext_tiled[m[K(const ggml_compute_params*, ggml_tensor*, int, int)[m[K' at [01m[K/build/llama-cpp-src/ggml/src/ggml-cpu/ops.cpp:8770:22[m[K:
[01m[K/build/llama-cpp-src/ggml/src/ggml-cpu/simd-gemm.h:79:39:[m[K [01;35m[Kwarning: [m[Kiteration 4611686018427387903 invokes undefined behavior [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.4.0/gcc/Warning-Options.html#index-Waggressive-loop-optimizations-Waggressive-loop-optimizations]8;;[m[K]
   79 |                 float a = C[i * N + jj[01;35m[K][m[K;
      |                                       [01;35m[K^[m[K
[01m[K/build/llama-cpp-src/ggml/src/ggml-cpu/simd-gemm.h:77:19:[m[K [01;36m[Knote: [m[Kwithin this loop
   77 |         for (; [01;36m[Kjj < N[m[K; jj++) {
      |                [01;36m[K~~~^~~[m[K
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ops.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/vec.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 40%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/vec.cpp.o[0m
[ 41%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 42%] [32mBuilding C object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 42%] [32mBuilding CXX object _deps/llama_cpp-build/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/l
........
[ 83%] [32mBuilding CXX object _deps/llama_cpp-build/src/CMakeFiles/llama.dir/build/source/llama/compat/llama-ollama-compat-util.cpp.o[0m
[ 83%] [32mBuilding CXX object _deps/llama_cpp-build/src/CMakeFiles/llama.dir/build/source/llama/compat/llama-ollama-compat.cpp.o[0m
[ 83%] [32mBuilding CXX object _deps/llama_cpp-build/src/CMakeFiles/llama.dir/build/source/llama/compat/models/laguna.cpp.o[0m
[ 83%] [1m[32mLinking CXX shared library ../../../bin/libllama.so[0m
[ 83%] Built target llama
[ 83%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/arg.cpp.o[0m
[ 83%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/chat-auto-parser-generator.cpp.o[0m
[ 83%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/chat-peg-parser.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/mtmd-image.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/chat.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/mtmd-helper.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/chat-auto-parser-helpers.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/common.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/clip.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/mtmd-audio.cpp.o[0m
[ 84%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/mtmd.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/console.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/chat-diff-analyzer.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/cogvlm.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/debug.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/conformer.cpp.o[0m
[ 85%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/download.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/hf-cache.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/exaone4_5.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/dotsocr.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/fit.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/imatrix-loader.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/llguidance.cpp.o[0m
[ 86%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/gemma4a.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/json-schema-to-grammar.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/gemma4v.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/gemma4ua.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/log.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/glm4v.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/gemma4uv.cpp.o[0m
[ 87%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/ngram-cache.cpp.o[0m
[ 88%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/ngram-map.cpp.o[0m
[ 88%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/ngram-mod.cpp.o[0m
[ 88%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/granite-speech.cpp.o[0m
[ 89%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/hunyuanvl.cpp.o[0m
[ 89%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/granite4-vision.cpp.o[0m
[ 89%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/peg-parser.cpp.o[0m
[ 89%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/internvl.cpp.o[0m
[ 89%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/preset.cpp.o[0m
[ 89%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/reasoning-budget.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/sampling.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/kimivl.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/kimik25.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/speculative.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/unicode.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/nemotron-v2-vl.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/jinja/lexer.cpp.o[0m
[ 91%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/jinja/parser.cpp.o[0m
[ 92%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/llama4.cpp.o[0m
[ 92%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/jinja/runtime.cpp.o[0m
[ 92%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/llava.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/jinja/value.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/minicpmv.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/jinja/string.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/common/CMakeFiles/llama-common.dir/jinja/caps.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/paddleocr.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/pixtral.cpp.o[0m
[ 93%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/qwen2vl.cpp.o[0m
[ 94%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/qwen3vl.cpp.o[0m
[ 94%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/mimovl.cpp.o[0m
[ 94%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/qwen3a.cpp.o[0m
[ 94%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/step3vl.cpp.o[0m
[ 94%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/siglip.cpp.o[0m
[ 95%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/whisper-enc.cpp.o[0m
[ 95%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/deepseekocr.cpp.o[0m
[ 95%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/deepseekocr2.cpp.o[0m
[ 95%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/mobilenetv5.cpp.o[0m
[ 95%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/youtuvl.cpp.o[0m
[ 95%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/models/yasa2.cpp.o[0m
[ 96%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/build/source/llama/compat/llama-ollama-compat-util.cpp.o[0m
[ 96%] [32mBuilding CXX object _deps/llama_cpp-build/tools/mtmd/CMakeFiles/mtmd.dir/build/source/llama/compat/llama-ollama-compat.cpp.o[0m
[ 63%] Built target ollama-go
[ 96%] [1m[32mLinking CXX shared library ../../../../bin/libmtmd.so[0m
[ 96%] Built target mtmd
[ 96%] [1m[32mLinking CXX shared library ../../../bin/libllama-common.so[0m
[ 96%] Built target llama-common
[ 96%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-queue.cpp.o[0m
[ 96%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-chat.cpp.o[0m
[ 96%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-task.cpp.o[0m
[ 97%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-common.cpp.o[0m
[ 97%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-context.cpp.o[0m
[ 97%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-tools.cpp.o[0m
[ 97%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-stream.cpp.o[0m
[ 97%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/server-context.dir/server-schema.cpp.o[0m
[ 98%] [1m[32mLinking CXX static library libserver-context.a[0m
[ 98%] Built target server-context
[ 98%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/llama-server-impl.dir/server-http.cpp.o[0m
[100%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/llama-server-impl.dir/server-models.cpp.o[0m
[100%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/llama-server-impl.dir/server.cpp.o[0m
[100%] [1m[32mLinking CXX shared library ../../../../bin/libllama-server-impl.so[0m
[100%] Built target llama-server-impl
[100%] [32mBuilding CXX object _deps/llama_cpp-build/tools/server/CMakeFiles/llama-server.dir/main.cpp.o[0m
[100%] [1m[32mLinking CXX executable ../../../../bin/llama-server[0m
[100%] Built target llama-server
[  0%] Built target ggml-cpu-x64-feats
[  0%] Built target ggml-cpu-sandybridge-feats
[  0%] Built target ggml-cpu-sse42-feats
[  0%] Built target ggml-cpu-piledriver-feats
[  0%] Built target ggml-cpu-icelake-feats
[  0%] Built target llama-common-base
[  0%] Built target ggml-cpu-haswell-feats
[  0%] Built target ggml-cpu-cooperlake-feats
[  0%] Built target ggml-cpu-sapphirerapids-feats
[  0%] Built target ggml-cpu-ivybridge-feats
[  0%] Built target ggml-cpu-cannonlake-feats
[  0%] Built target ggml-cpu-cascadelake-feats
[  0%] Built target ggml-cpu-skylakex-feats
[  0%] Built target ggml-cpu-zen4-feats
[  0%] Built target ggml-cpu-alderlake-feats
[  0%] Built target cpp-httplib
[  2%] Built target ggml-base
[  6%] Built target ggml-cpu-sapphirerapids
[ 10%] Built target ggml-cpu-x64
[ 13%] Built target ggml-cpu-piledriver
[ 21%] Built target ggml-cpu-ivybridge
[ 21%] Built target ggml-cpu-skylakex
[ 25%] Built target ggml-cpu-sse42
[ 29%] Built target ggml-cpu-haswell
[ 35%] Built target ggml-cpu-alderlake
[ 36%] Built target ggml-cpu-cannonlake
[ 41%] Built target ggml-cpu-zen4
[ 46%] Built target ggml-cpu-cascadelake
[ 48%] Built target ggml-cpu-cooperlake
[ 51%] Built target ggml-cpu-sandybridge
[ 55%] Built target ggml-cpu-icelake
[ 55%] Built target ggml
[ 92%] Built target llama
[ 98%] Built target llama-common
[ 98%] [32mBuilding CXX object _deps/llama_cpp-build/tools/quantize/CMakeFiles/llama-quantize-impl.dir/quantize.cpp.o[0m
[ 98%] [1m[32mLinking CXX shared library ../../../../bin/libllama-quantize-impl.so[0m
[ 98%] Built target llama-quantize-impl
[100%] [32mBuilding CXX object _deps/llama_cpp-build/tools/quantize/CMakeFiles/llama-quantize.dir/main.cpp.o[0m
[100%] [1m[32mLinking CXX executable ../../../../bin/llama-quantize[0m
[100%] Built target llama-quantize
[ 68%] [1m[34mPerforming install step for 'ollama-llama-server-local'[0m
-- Install configuration: "Release"
-- Installing: /build/source/build/lib/ollama/llama-server
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/llama-server" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/llama-quantize
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/llama-quantize" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libggml-base.so.0.15.3
-- Installing: /build/source/build/lib/ollama/libggml-base.so.0
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libggml-base.so.0.15.3" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libggml-base.so
-- Installing: /build/source/build/lib/ollama/libggml.so.0.15.3
-- Installing: /build/source/build/lib/ollama/libggml.so.0
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libggml.so.0.15.3" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libggml.so
-- Installing: /build/source/build/lib/ollama/libllama.so.0.0.0
-- Installing: /build/source/build/lib/ollama/libllama.so.0
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama.so.0.0.0" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libllama.so
-- Installing: /build/source/build/lib/ollama/libmtmd.so.0.0.0
-- Installing: /build/source/build/lib/ollama/libmtmd.so.0
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libmtmd.so.0.0.0" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libmtmd.so
-- Installing: /build/source/build/lib/ollama/libllama-common.so.0.0.0
-- Installing: /build/source/build/lib/ollama/libllama-common.so.0
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama-common.so.0.0.0" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libllama-common.so
-- Installing: /build/source/build/lib/ollama/libllama-server-impl.so
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama-server-impl.so" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libllama-quantize-impl.so
-- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama-quantize-impl.so" to "$ORIGIN"
-- Installing: /build/source/build/lib/ollama/libggml-cpu-alderlake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-cannonlake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-cascadelake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-cooperlake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-haswell.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-icelake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-ivybridge.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-piledriver.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-sandybridge.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-sapphirerapids.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-skylakex.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-sse42.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-x64.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-zen4.so
[ 73%] [1m[34mCompleted 'ollama-llama-server-local'[0m
[ 73%] Built target ollama-llama-server-local
make: *** [Makefile:136: all] Error 2

</details>
```
### Additional context

Build fails after this update:
```
❯ nix flake update nixpkgs-unstable
warning: Git tree '/home/ronyu/nix' is dirty
warning: updating lock file "/home/ronyu/nix/flake.lock":
• Updated input 'nixpkgs-unstable':
    'github:nixos/nixpkgs/59682e0069f0ed0a452e2179a7f4c1f247027b9e?narHash=sha256-x8i%2BHYAulduMlM63oxWJj5tAm%2BSc/W756wUzcV5p24w%3D' (2026-07-16)
  → 'github:nixos/nixpkgs/7525d999cd850b9a488817abc89c75dc733acf17?narHash=sha256-4IHyyLgLBdKefkljdKod4IMn023pQiDXAWJA187cmdY%3D' (2026-07-23)
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260716.4382ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/l04zqfll8qf058bcdbmfq1vnlrc24p4l-source`

### Notify maintainers

@prusnak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545286
