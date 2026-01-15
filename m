From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: 2.28.0 -> 4.8.2
Date: Thu, 15 Jan 2026 00:59:15 +0000
Message-ID: <480216.patch.615afc70d670@nixpkgs.nixlore.dev>
In-Reply-To: <480216@nixpkgs.nixlore.dev>
References: <480216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480216/commits/615afc70d670f2ac1e474b0b74fad557ee54c4a0
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/misc/local-ai.nix |  84 +++++++
 pkgs/by-name/lo/local-ai/module.nix      |  77 -------
 pkgs/by-name/lo/local-ai/package.nix     | 266 ++++++++++++++++++-----
 pkgs/by-name/lo/local-ai/tests.nix       |  18 +-
 pkgs/top-level/all-packages.nix          |   4 +
 6 files changed, 312 insertions(+), 138 deletions(-)
 create mode 100644 nixos/modules/services/misc/local-ai.nix
 delete mode 100644 pkgs/by-name/lo/local-ai/module.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7a7d54a9c6dd..e38797fe6405 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -920,6 +920,7 @@
   ./services/misc/linux-enable-ir-emitter.nix
   ./services/misc/litellm.nix
   ./services/misc/llama-cpp.nix
+  ./services/misc/local-ai.nix
   ./services/misc/local-content-share.nix
   ./services/misc/logkeys.nix
   ./services/misc/mame.nix
diff --git a/nixos/modules/services/misc/local-ai.nix b/nixos/modules/services/misc/local-ai.nix
new file mode 100644
index 000000000000..8c9d90266dd7
--- /dev/null
+++ b/nixos/modules/services/misc/local-ai.nix
@@ -0,0 +1,84 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.local-ai;
+  inherit (lib) mkOption types;
+in
+{
+  options.services.local-ai = {
+    enable = lib.mkEnableOption "Enable service";
+
+    package = lib.mkPackageOption pkgs "local-ai" { };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = "Host address to bind to.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8080;
+      description = "Port to bind to.";
+    };
+
+    threads = mkOption {
+      type = types.int;
+      default = 1;
+    };
+
+    models = mkOption {
+      type = types.either types.package types.str;
+      default = "models";
+    };
+
+    parallelRequests = mkOption {
+      type = types.int;
+      default = 1;
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "error"
+        "warn"
+        "info"
+        "debug"
+        "trace"
+      ];
+      default = "warn";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.local-ai = {
+      wantedBy = [ "multi-user.target" ];
+      environment.LLAMACPP_PARALLEL = toString cfg.parallelRequests;
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = lib.escapeShellArgs (
+          [
+            "${cfg.package}/bin/local-ai"
+            "--address=${cfg.host}:${toString cfg.port}"
+            "--threads=${toString cfg.threads}"
+            "--localai-config-dir=."
+            "--models-path=${cfg.models}"
+            "--log-level=${cfg.logLevel}"
+          ]
+          ++ lib.optional (cfg.parallelRequests > 1) "--parallel-requests"
+          ++ cfg.extraArgs
+        );
+        RuntimeDirectory = "local-ai";
+        WorkingDirectory = "%t/local-ai";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/lo/local-ai/module.nix b/pkgs/by-name/lo/local-ai/module.nix
deleted file mode 100644
index cd82ee7406f2..000000000000
--- a/pkgs/by-name/lo/local-ai/module.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  pkgs,
-  config,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.local-ai;
-  inherit (lib) mkOption types;
-in
-{
-  options.services.local-ai = {
-    enable = lib.mkEnableOption "Enable service";
-
-    package = lib.mkPackageOption pkgs "local-ai" { };
-
-    extraArgs = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-    };
-
-    port = mkOption {
-      type = types.port;
-      default = 8080;
-    };
-
-    threads = mkOption {
-      type = types.int;
-      default = 1;
-    };
-
-    models = mkOption {
-      type = types.either types.package types.str;
-      default = "models";
-    };
-
-    parallelRequests = mkOption {
-      type = types.int;
-      default = 1;
-    };
-
-    logLevel = mkOption {
-      type = types.enum [
-        "error"
-        "warn"
-        "info"
-        "debug"
-        "trace"
-      ];
-      default = "warn";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.local-ai = {
-      wantedBy = [ "multi-user.target" ];
-      environment.LLAMACPP_PARALLEL = toString cfg.parallelRequests;
-      serviceConfig = {
-        DynamicUser = true;
-        ExecStart = lib.escapeShellArgs (
-          [
-            "${cfg.package}/bin/local-ai"
-            "--address=:${toString cfg.port}"
-            "--threads=${toString cfg.threads}"
-            "--localai-config-dir=."
-            "--models-path=${cfg.models}"
-            "--log-level=${cfg.logLevel}"
-          ]
-          ++ lib.optional (cfg.parallelRequests > 1) "--parallel-requests"
-          ++ cfg.extraArgs
-        );
-        RuntimeDirectory = "local-ai";
-        WorkingDirectory = "%t/local-ai";
-      };
-    };
-  };
-}
diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 68c97ea454ca..fc3fcfe07849 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -16,11 +16,15 @@
   cmake,
   pkg-config,
   buildGoModule,
-  makeWrapper,
+  makeBinaryWrapper,
   ncurses,
   which,
   opencv,
   curl,
+  git,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
 
   enable_upx ? true,
   upx,
@@ -77,7 +81,7 @@ let
   inherit (cudaPackages)
     libcublas
     cuda_nvcc
-    cccl
+    cuda_cccl
     cuda_cudart
     libcufft
     ;
@@ -85,6 +89,7 @@ let
   llama-cpp-rpc =
     (llama-cpp-grpc.overrideAttrs (prev: {
       name = "llama-cpp-rpc";
+      postPatch = "";
       cmakeFlags = prev.cmakeFlags ++ [
         (lib.cmakeBool "GGML_AVX" false)
         (lib.cmakeBool "GGML_AVX2" false)
@@ -108,24 +113,66 @@ let
         src = fetchFromGitHub {
           owner = "ggerganov";
           repo = "llama.cpp";
-          rev = "d6d2c2ab8c8865784ba9fef37f2b2de3f2134d33";
-          hash = "sha256-b9B5I3EbBFrkWc6RLXMWcCRKayyWjlGuQrogUcrISrc=";
+          rev = "221f0f6356efe2260023208365705ec5d5a7c8f5";
+          hash = "sha256-MxSoUmCdusWpiXO8/ZvCV2yRGE7JUAm4/rkyPkuxcnY=";
           fetchSubmodules = true;
         };
+        npmDeps = null;
+        npmConfigHook = null;
+        preConfigure = "";
+        postConfigure = "";
+        # Mirror LocalAI backend/cpp/llama-cpp/prepare.sh against this llama.cpp pin.
         postPatch = ''
-          cd examples
-          cp -r --no-preserve=mode ${src}/backend/cpp/llama grpc-server
-          cp llava/clip* llava/llava.* grpc-server
-          printf "\nadd_subdirectory(grpc-server)" >> CMakeLists.txt
-
-          cp ${src}/backend/backend.proto grpc-server
-          sed -i grpc-server/CMakeLists.txt \
+          llamaCppBackend=${src}/backend/cpp/llama-cpp
+          if [ -d "$llamaCppBackend/patches" ]; then
+            for patch in "$llamaCppBackend"/patches/*; do
+              echo "Applying LocalAI llama.cpp patch $patch"
+              patch -p1 < "$patch"
+            done
+          fi
+
+          mkdir -p tools/grpc-server
+          for f in tools/server/*; do
+            cp -r --no-preserve=mode "$f" tools/grpc-server/
+          done
+          cp --no-preserve=mode \
+            "$llamaCppBackend"/CMakeLists.txt \
+            "$llamaCppBackend"/grpc-server.cpp \
+            "$llamaCppBackend"/message_content.h \
+            "$llamaCppBackend"/message_content_test.cpp \
+            "$llamaCppBackend"/passthrough_options.h \
+            "$llamaCppBackend"/passthrough_options_test.cpp \
+            "$llamaCppBackend"/parent_watch.h \
+            "$llamaCppBackend"/parent_watch_test.cpp \
+            tools/grpc-server/
+          cp --no-preserve=mode vendor/nlohmann/json.hpp tools/grpc-server/
+          cp --no-preserve=mode vendor/cpp-httplib/httplib.h tools/grpc-server/
+          cp --no-preserve=mode ${src}/backend/backend.proto tools/grpc-server/
+
+          if grep -q "LLAMA_LOAD_MODE_MMAP" include/llama.h; then
+            legacyLoadMode=0
+          else
+            legacyLoadMode=1
+          fi
+          printf '%s\n' \
+            '// Generated for LocalAI nix packaging. Do not edit.' \
+            '#pragma once' \
+            "#define LOCALAI_LEGACY_LOAD_MODE $legacyLoadMode" \
+            > tools/grpc-server/llama_compat.h
+
+          sed -i tools/grpc-server/CMakeLists.txt \
             -e '/get_filename_component/ s;[.\/]*backend/;;' \
+            -e 's;PRIVATE ../llava;PRIVATE ../mtmd;' \
             -e '$a\install(TARGETS ''${TARGET} RUNTIME)'
-          cd ..
+
+          if ! grep -q "grpc-server" tools/CMakeLists.txt; then
+            echo "add_subdirectory(grpc-server)" >> tools/CMakeLists.txt
+          fi
         '';
         cmakeFlags = prev.cmakeFlags ++ [
           (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+          (lib.cmakeBool "GGML_BACKEND_DL" false)
+          (lib.cmakeBool "GGML_CPU_ALL_VARIANTS" false)
           (lib.cmakeBool "GGML_AVX" enable_avx)
           (lib.cmakeBool "GGML_AVX2" enable_avx2)
           (lib.cmakeBool "GGML_AVX512" enable_avx512)
@@ -138,6 +185,23 @@ let
           openssl
           curl
         ];
+        nativeBuildInputs =
+          lib.filter (x: !(lib.hasPrefix "npm-" (x.name or ""))) (prev.nativeBuildInputs or [ ])
+          ++ [ git ];
+        postInstall = ''
+          if [ -e $out/bin/llama-cli ]; then
+            ln -sf $out/bin/llama-cli $out/bin/llama
+          fi
+          mkdir -p $out/include
+          cp $src/include/llama.h $out/include/
+          if [ -e bin/rpc-server ]; then
+            cp bin/rpc-server $out/bin/llama-rpc-server
+          elif [ -e bin/ggml-rpc-server ]; then
+            cp bin/ggml-rpc-server $out/bin/llama-rpc-server
+          elif [ -e $out/bin/ggml-rpc-server ]; then
+            ln -sf ggml-rpc-server $out/bin/llama-rpc-server
+          fi
+        '';
       }
     )).override
       {
@@ -187,20 +251,46 @@ let
     passthru.espeak-ng = espeak-ng';
   };
 
-  piper-tts' = piper-tts.overrideAttrs (self: {
+  piper-tts' = stdenv.mkDerivation {
     name = "piper-tts'";
     inherit (go-piper) src;
     sourceRoot = "${go-piper.src.name}/piper";
-    installPhase = null;
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+    buildInputs = [
+      espeak-ng'
+      piper-phonemize
+      fmt
+      spdlog
+      onnxruntime
+    ];
+    cmakeFlags = [
+      (lib.cmakeFeature "FMT_DIR" "${fmt}")
+      (lib.cmakeFeature "SPDLOG_DIR" "${spdlog}")
+      (lib.cmakeFeature "PIPER_PHONEMIZE_DIR" "${piper-phonemize}")
+    ];
     postInstall = ''
-      cp CMakeFiles/piper.dir/src/cpp/piper.cpp.o $out/piper.o
+      if [ -f CMakeFiles/piper.dir/src/cpp/piper.cpp.o ]; then
+        cp CMakeFiles/piper.dir/src/cpp/piper.cpp.o $out/piper.o
+      elif [ -f build/CMakeFiles/piper.dir/src/cpp/piper.cpp.o ]; then
+        cp build/CMakeFiles/piper.dir/src/cpp/piper.cpp.o $out/piper.o
+      else
+        echo "piper.cpp.o not found in expected build directories" >&2
+        exit 1
+      fi
       cd $out
-      mkdir bin lib
-      mv lib*so* lib/
-      mv piper piper_phonemize bin/
+      mkdir -p bin lib
+      if ls lib*so* >/dev/null 2>&1; then
+        mv lib*so* lib/
+      fi
+      if [ -e piper ]; then
+        mv piper bin/piper_phonemize
+      fi
       rm -rf cmake pkgconfig espeak-ng-data *.ort
     '';
-  });
+  };
 
   go-piper = stdenv.mkDerivation {
     name = "go-piper";
@@ -240,10 +330,10 @@ let
   whisper-cpp = effectiveStdenv.mkDerivation {
     name = "whisper-cpp";
     src = fetchFromGitHub {
-      owner = "ggerganov";
+      owner = "ggml-org";
       repo = "whisper.cpp";
-      rev = "6266a9f9e56a5b925e9892acf650f3eb1245814d";
-      hash = "sha256-y30ZccpF3SCdRGa+P3ddF1tT1KnvlI4Fexx81wZxfTk=";
+      rev = "306c88f4d1286aec1bf96e544632897886af5501";
+      hash = "sha256-tW3UkERd/4PLpjSObBkZVqJPzue70oGeLDNiQDTDwSU=";
     };
 
     nativeBuildInputs = [
@@ -255,7 +345,7 @@ let
     buildInputs =
       [ ]
       ++ lib.optionals with_cublas [
-        cccl
+        cuda_cccl
         cuda_cudart
         libcublas
         libcufft
@@ -268,13 +358,12 @@ let
       ++ lib.optionals with_openblas [ openblas.dev ];
 
     cmakeFlags = [
-      (lib.cmakeBool "WHISPER_CUDA" with_cublas)
-      (lib.cmakeBool "WHISPER_CLBLAST" with_clblas)
-      (lib.cmakeBool "WHISPER_OPENBLAS" with_openblas)
-      (lib.cmakeBool "WHISPER_NO_AVX" (!enable_avx))
-      (lib.cmakeBool "WHISPER_NO_AVX2" (!enable_avx2))
-      (lib.cmakeBool "WHISPER_NO_FMA" (!enable_fma))
-      (lib.cmakeBool "WHISPER_NO_F16C" (!enable_f16c))
+      (lib.cmakeBool "GGML_CUDA" with_cublas)
+      (lib.cmakeBool "GGML_BLAS" with_openblas)
+      (lib.cmakeBool "GGML_AVX" enable_avx)
+      (lib.cmakeBool "GGML_AVX2" enable_avx2)
+      (lib.cmakeBool "GGML_FMA" enable_fma)
+      (lib.cmakeBool "GGML_F16C" enable_f16c)
       (lib.cmakeBool "BUILD_SHARED_LIBS" false)
     ];
     postInstall = ''
@@ -298,16 +387,19 @@ let
         | tar cf - --null --files-from - \
         | tar xf - -C $out/build
     '';
+    cmakeFlags = [
+      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    ];
     nativeBuildInputs = [ cmake ];
   };
 
   stable-diffusion = stdenv.mkDerivation {
     name = "stable-diffusion";
     src = fetchFromGitHub {
-      owner = "richiejp";
+      owner = "leejet";
       repo = "stable-diffusion.cpp";
-      rev = "53e3b17eb3d0b5760ced06a1f98320b68b34aaae"; # branch cuda-fix
-      hash = "sha256-z56jafOdibpX+XhRsrc7ieGbeug4bf737/UobqkpBV0=";
+      rev = "ea7f0c87cfe4c673263b4c201c596c7f1cbe2528";
+      hash = "sha256-6SbkmYj7h+uCz4oUChr6nh/N3Xvu6E/Yyf2sb6NZn5c=";
       fetchSubmodules = true;
     };
     installPhase = ''
@@ -335,12 +427,12 @@ let
       stdenv;
 
   pname = "local-ai";
-  version = "2.28.0";
+  version = "4.8.2";
   src = fetchFromGitHub {
     owner = "mudler";
     repo = "LocalAI";
     tag = "v${version}";
-    hash = "sha256-Hpz0dGkgasSY/FGO7mDzqsLjXut0LdQ9PUXGaURUOlY=";
+    hash = "sha256-xdqefohG5lW63Ia4c0FcpdQ57vpTeLiXz7cNoyU4hXw=";
   };
 
   prepare-sources =
@@ -351,15 +443,46 @@ let
       mkdir sources
       ${cp} ${if with_tts then go-piper else go-piper.src} sources/go-piper
       ${cp} ${whisper-cpp.src} sources/whisper.cpp
-      cp ${whisper-cpp}/lib/lib*.a sources/whisper.cpp
+      if ls ${whisper-cpp}/lib/lib*.a >/dev/null 2>&1; then
+        cp ${whisper-cpp}/lib/lib*.a sources/whisper.cpp
+      fi
       ${cp} ${bark} sources/bark.cpp
       ${cp} ${stable-diffusion} sources/stablediffusion-ggml.cpp
     '';
 
+  frontend = stdenv.mkDerivation {
+    pname = "${pname}-frontend";
+    inherit version src;
+
+    sourceRoot = "${src.name}/core/http/react-ui";
+
+    npmDeps = fetchNpmDeps {
+      src = "${src}/core/http/react-ui";
+      hash = "sha256-CWG9xlnukGI/9KqyCOslTJtYJ7TireRH4TWI01WVzRo=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      npmHooks.npmConfigHook
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      npm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+  };
+
   self = buildGoModule.override { stdenv = effectiveStdenv; } {
     inherit pname version src;
 
-    vendorHash = "sha256-1OY/y1AeL0K+vOU4Jk/cj7rToVLC9EkkNhgifB+icDM=";
+    vendorHash = "sha256-cCf6C6MgEZyexnr1hYH7CcBHT25cozqMIYEnna1+J/Y=";
 
     env.NIX_CFLAGS_COMPILE = " -isystem ${opencv}/include/opencv4";
 
@@ -371,8 +494,14 @@ let
         -e '/^ALL_GRPC_BACKENDS+=backend-assets\/grpc\/llama-cpp-cuda/ d' \
         -e '/^ALL_GRPC_BACKENDS+=backend-assets\/grpc\/silero-vad/ d' \
 
-      sed -i backend/go/image/stablediffusion-ggml/Makefile \
-        -e '/^libsd/ s,$, $(COMBINED_LIB),'
+      if [ -f backend/go/image/stablediffusion-ggml/Makefile ]; then
+        sed -i backend/go/image/stablediffusion-ggml/Makefile \
+          -e '/^libsd/ s,$, $(COMBINED_LIB),'
+      fi
+      if [ -f backend/go/stablediffusion-ggml/Makefile ]; then
+        sed -i backend/go/stablediffusion-ggml/Makefile \
+          -e '/^libsd/ s,$, $(COMBINED_LIB),'
+      fi
 
     ''
     + lib.optionalString with_cublas ''
@@ -384,14 +513,25 @@ let
       shopt -s extglob
       mkdir -p backend-assets/grpc
       cp ${llama-cpp-grpc}/bin/grpc-server backend-assets/grpc/llama-cpp-fallback
-      cp ${llama-cpp-rpc}/bin/grpc-server backend-assets/grpc/llama-cpp-grpc
+      cp ${llama-cpp-grpc}/bin/grpc-server backend-assets/grpc/llama-cpp-grpc
 
-      mkdir -p backend/cpp/llama/llama.cpp
+      mkdir -p backend/cpp/llama-cpp/llama.cpp
 
       mkdir -p backend-assets/util
       cp ${llama-cpp-rpc}/bin/llama-rpc-server backend-assets/util/llama-cpp-rpc-server
 
-      cp -r --no-preserve=mode,ownership ${stable-diffusion}/build backend/go/image/stablediffusion-ggml/build
+      if [ -d backend/go/image/stablediffusion-ggml ] || [ -d backend/go/stablediffusion-ggml ]; then
+        sd_dir=backend/go/image/stablediffusion-ggml
+        if [ ! -d "$sd_dir" ]; then
+          sd_dir=backend/go/stablediffusion-ggml
+        fi
+        mkdir -p "$sd_dir"
+        cp -r --no-preserve=mode,ownership ${stable-diffusion}/build "$sd_dir/build"
+      fi
+
+      # Inject pre-built React UI
+      mkdir -p core/http/react-ui/dist
+      cp -r --no-preserve=mode,ownership ${frontend}/* core/http/react-ui/dist/
 
       # avoid rebuild of prebuilt make targets
       touch backend-assets/grpc/* backend-assets/util/*
@@ -417,7 +557,7 @@ let
       protobuf
       protoc-gen-go
       protoc-gen-go-grpc
-      makeWrapper
+      makeBinaryWrapper
       ncurses # tput
       which
     ]
@@ -427,7 +567,15 @@ let
     enableParallelBuilding = false;
 
     modBuildPhase = prepare-sources + ''
-      make protogen-go
+      mkdir -p pkg/grpc/proto
+      protoc \
+        --experimental_allow_proto3_optional \
+        -Ibackend/ \
+        --go_out=pkg/grpc/proto/ \
+        --go_opt=paths=source_relative \
+        --go-grpc_out=pkg/grpc/proto/ \
+        --go-grpc_opt=paths=source_relative \
+        backend/backend.proto
       go mod tidy -v
     '';
 
@@ -436,6 +584,7 @@ let
     # should be passed as makeFlags, but build system fails with strings
     # containing spaces
     env.GO_TAGS = builtins.concatStringsSep " " GO_TAGS;
+    env.LD_FLAGS = "-s -w -X github.com/mudler/LocalAI/internal.Version=v${version} -X github.com/mudler/LocalAI/internal.Commit=unknown";
 
     makeFlags = [
       "VERSION=v${version}"
@@ -451,14 +600,25 @@ let
         ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
         SHELL=$SHELL
       )
+      concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
 
-      # copy from Makefile:258
-      make -C backend/go/image/stablediffusion-ggml libsd.a
+      if [ -f backend/go/image/stablediffusion-ggml/Makefile ]; then
+        # copy from Makefile:258
+        make -C backend/go/image/stablediffusion-ggml libsd.a "''${flagsArray[@]}"
+      fi
 
-      concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
-      echoCmd 'build flags' "''${flagsArray[@]}"
-      make build "''${flagsArray[@]}"
-      unset flagsArray
+      mkdir -p pkg/grpc/proto
+      protoc \
+        --experimental_allow_proto3_optional \
+        -Ibackend/ \
+        --go_out=pkg/grpc/proto/ \
+        --go_opt=paths=source_relative \
+        --go-grpc_out=pkg/grpc/proto/ \
+        --go-grpc_opt=paths=source_relative \
+        backend/backend.proto
+
+      CGO_LDFLAGS="$CGO_LDFLAGS" \
+        go build -ldflags "$LD_FLAGS" -tags "$GO_TAGS" -o ${pname} ./cmd/local-ai
 
       runHook postBuild
     '';
@@ -498,7 +658,8 @@ let
       ''
         wrapProgram $out/bin/${pname} \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath LD_LIBRARY_PATH}" \
-        --prefix PATH : "${ffmpeg}/bin"
+        --prefix PATH : "${ffmpeg}/bin" \
+        --set PCIDB_ENABLE_NETWORK_FETCH "1"
       '';
 
     passthru.local-packages = {
@@ -538,9 +699,6 @@ let
         ck3d
       ];
       platforms = lib.platforms.linux;
-      # Doesn't build with >buildGo123Module.
-      # 'cp: cannot stat 'bin/rpc-server': No such file or directory'
-      broken = true;
     };
   };
 in
diff --git a/pkgs/by-name/lo/local-ai/tests.nix b/pkgs/by-name/lo/local-ai/tests.nix
index 517a3d8208b8..d82d480c42e6 100644
--- a/pkgs/by-name/lo/local-ai/tests.nix
+++ b/pkgs/by-name/lo/local-ai/tests.nix
@@ -13,7 +13,7 @@ let
   common-config =
     { config, ... }:
     {
-      imports = [ ./module.nix ];
+      imports = [ ../../../../nixos/modules/services/misc/local-ai.nix ];
       services.local-ai = {
         enable = true;
         package = self;
@@ -46,10 +46,11 @@ in
         machine.succeed("curl -f http://localhost:${port}/readyz")
         machine.succeed("curl -f http://localhost:${port}/v1/models --output models.json")
 
-        machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
-        # check if following issue is still valid
+        machine.succeed("curl -s http://localhost:${port}/metrics > metrics.txt")
+        machine.succeed("${prom2json}/bin/prom2json metrics.txt > metrics.json")
+        # check if following issue is fixed
         # https://github.com/mudler/LocalAI/issues/2207
-        machine.succeed("${jq}/bin/jq --exit-status '.[] | select(.name == \"api_call\").metrics | debug | any(.labels.path == \"/metricsls\" and .count == \"1\")' metrics.json")
+        machine.succeed("${jq}/bin/jq --exit-status '.[] | select(.name == \"api_call\").metrics | debug | any(.labels.path == \"/v1/models\")' metrics.json")
         machine.copy_from_machine("metrics.json")
       '';
   };
@@ -104,7 +105,8 @@ in
               machine.copy_from_machine("embeddings.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .model == \"${model}\"' embeddings.json")
 
-              machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
+              machine.succeed("curl -s http://localhost:${port}/metrics > metrics.txt")
+              machine.succeed("${prom2json}/bin/prom2json metrics.txt > metrics.json")
               machine.copy_from_machine("metrics.json")
             '';
         };
@@ -219,7 +221,8 @@ in
               machine.copy_from_machine("completions.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .object ==\"text_completion\"' completions.json")
 
-              machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
+              machine.succeed("curl -s http://localhost:${port}/metrics > metrics.txt")
+              machine.succeed("${prom2json}/bin/prom2json metrics.txt > metrics.json")
               machine.copy_from_machine("metrics.json")
             '';
         };
@@ -295,7 +298,8 @@ in
               machine.copy_from_machine("transcription.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .segments | first.text == \"${requests.request.input}\"' transcription.json")
 
-              machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
+              machine.succeed("curl -s http://localhost:${port}/metrics > metrics.txt")
+              machine.succeed("${prom2json}/bin/prom2json metrics.txt > metrics.json")
               machine.copy_from_machine("metrics.json")
             '';
         };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5998de12685..790fa0062c04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -376,6 +376,10 @@ with pkgs;
   ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
   ollama-vulkan = callPackage ../by-name/ol/ollama/package.nix { acceleration = "vulkan"; };
 
+  local-ai-cpu = callPackage ../by-name/lo/local-ai/package.nix { with_cublas = false; with_clblas = false; with_vulkan = false; };
+  local-ai-cuda = callPackage ../by-name/lo/local-ai/package.nix { with_cublas = true; with_clblas = false; with_vulkan = false; };
+  local-ai-vulkan = callPackage ../by-name/lo/local-ai/package.nix { with_cublas = false; with_clblas = false; with_vulkan = true; };
+
   diffPlugins = (callPackage ../build-support/plugins.nix { }).diffPlugins;
 
   devShellTools = callPackage ../build-support/dev-shell-tools { };
