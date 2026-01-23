From: "Luke Channings" <461449+LukeChannings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate 0.17.0-beta2
Date: Fri, 23 Jan 2026 20:53:00 +0000
Message-ID: <483174.patch.a1d8391161ab@nixpkgs.nixlore.dev>
In-Reply-To: <483174@nixpkgs.nixlore.dev>
References: <483174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483174/commits/a1d8391161ab43f9292c4fb8bf9f5c3dddea655c
X-GitHub-Login: LukeChannings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/constants.patch       |  22 --
 pkgs/by-name/fr/frigate/package.nix           |  15 +-
 pkgs/by-name/fr/frigate/web.nix               |   3 +-
 pkgs/by-name/sh/sherpa-onnx/espeak.patch      |  20 ++
 pkgs/by-name/sh/sherpa-onnx/package.nix       | 298 ++++++++++++++++++
 .../python-modules/sherpa-onnx/default.nix    |  55 ++++
 pkgs/top-level/python-packages.nix            |   6 +
 7 files changed, 385 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/fr/frigate/constants.patch
 create mode 100644 pkgs/by-name/sh/sherpa-onnx/espeak.patch
 create mode 100644 pkgs/by-name/sh/sherpa-onnx/package.nix
 create mode 100644 pkgs/development/python-modules/sherpa-onnx/default.nix

diff --git a/pkgs/by-name/fr/frigate/constants.patch b/pkgs/by-name/fr/frigate/constants.patch
deleted file mode 100644
index 943e49353c01..000000000000
--- a/pkgs/by-name/fr/frigate/constants.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/frigate/comms/webpush.py b/frigate/comms/webpush.py
-index c5986d45..b767e19e 100644
---- a/frigate/comms/webpush.py
-+++ b/frigate/comms/webpush.py
-@@ -17,7 +17,7 @@ from titlecase import titlecase
- from frigate.comms.base_communicator import Communicator
- from frigate.comms.config_updater import ConfigSubscriber
- from frigate.config import FrigateConfig
--from frigate.const import CONFIG_DIR
-+from frigate.const import BASE_DIR, CONFIG_DIR
- from frigate.models import User
- 
- logger = logging.getLogger(__name__)
-@@ -333,7 +333,7 @@ class WebPushClient(Communicator):  # type: ignore[misc]
- 
-         title = f"{titlecase(', '.join(sorted_objects).replace('_', ' '))}{' was' if state == 'end' else ''} detected in {titlecase(', '.join(payload['after']['data']['zones']).replace('_', ' '))}"
-         message = f"Detected on {titlecase(camera.replace('_', ' '))}"
--        image = f"{payload['after']['thumb_path'].replace('/media/frigate', '')}"
-+        image = f"{payload['after']['thumb_path'].replace(BASE_DIR, '')}"
- 
-         # if event is ongoing open to live view otherwise open to recordings view
-         direct_url = f"/review?id={reviewId}" if state == "end" else f"/#{camera}"
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 84b51095aa9e..3d2781da2e45 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -9,18 +9,17 @@
   sqlite-vec,
   frigate,
   nixosTests,
-  fetchpatch,
 }:
 
 let
-  version = "0.16.3";
+  version = "0.17.0-beta2";
 
   src = fetchFromGitHub {
     name = "frigate-${version}-source";
     owner = "blakeblackshear";
     repo = "frigate";
     tag = "v${version}";
-    hash = "sha256-gbEUmo28vjYsfIlHSBaLTUh9kK5rM17hkfKBQ9KhiBU=";
+    hash = "sha256-hWTvWS5+JqOd56F0lqYJD39IK/rarbbd6iFaL+GsIPM=";
   };
 
   frigate-web = callPackage ./web.nix {
@@ -77,12 +76,6 @@ python3Packages.buildPythonApplication rec {
   inherit src;
 
   patches = [
-    ./constants.patch
-    # Fixes hardcoded path /media/frigate/clips/faces. Remove in next version.
-    (fetchpatch {
-      url = "https://github.com/blakeblackshear/frigate/commit/b86e6e484f64bd43b64d7adebe78671a7a426edb.patch";
-      hash = "sha256-1+n0n0yCtjfAHkXzsZdIF0iCVdPGmsG7l8/VTqBVEjU=";
-    })
     ./ffmpeg.patch
     ./ai-edge-litert.patch
   ];
@@ -92,7 +85,7 @@ python3Packages.buildPythonApplication rec {
 
     substituteInPlace \
       frigate/app.py \
-      frigate/test/test_{http,storage}.py \
+      frigate/test/test_storage.py \
       frigate/test/http_api/base_http_test.py \
       --replace-fail "Router(migrate_db)" 'Router(migrate_db, "${placeholder "out"}/share/frigate/migrations")'
 
@@ -185,6 +178,8 @@ python3Packages.buildPythonApplication rec {
     verboselogs
     virtualenv
     ws4py
+    tensorflow
+    sherpa-onnx
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/fr/frigate/web.nix b/pkgs/by-name/fr/frigate/web.nix
index 4d355f864cb5..ad191b6c9907 100644
--- a/pkgs/by-name/fr/frigate/web.nix
+++ b/pkgs/by-name/fr/frigate/web.nix
@@ -23,14 +23,13 @@ buildNpmPackage {
       src/components/card/AnimatedEventCard.tsx \
       src/components/player/PreviewThumbnailPlayer.tsx \
       src/views/system/StorageMetrics.tsx \
-      src/components/timeline/EventSegment.tsx \
       --replace-fail "/media/frigate" "/var/lib/frigate" \
 
     substituteInPlace src/views/system/StorageMetrics.tsx \
       --replace-fail "/tmp/cache" "/var/cache/frigate"
   '';
 
-  npmDepsHash = "sha256-CrK/6BaKmKIxlohEZdGEEKJkioszBUupyKQx4nBeLqI=";
+  npmDepsHash = "sha256-jwTge4i24tVEqxoO4sERfVaYgNRsYAU9fOPFz3k7xlg=";
 
   installPhase = ''
     cp -rv dist/ $out
diff --git a/pkgs/by-name/sh/sherpa-onnx/espeak.patch b/pkgs/by-name/sh/sherpa-onnx/espeak.patch
new file mode 100644
index 000000000000..b432b79ad8b7
--- /dev/null
+++ b/pkgs/by-name/sh/sherpa-onnx/espeak.patch
@@ -0,0 +1,20 @@
+diff --git a/cmake/espeak-ng-for-piper.cmake b/cmake/espeak-ng-for-piper.cmake
+index b54a0a6..3576360 100644
+--- a/cmake/espeak-ng-for-piper.cmake
++++ b/cmake/espeak-ng-for-piper.cmake
+@@ -108,11 +108,15 @@ function(download_espeak_ng_for_piper)
+       -Wno-format-truncation
+       -Wno-uninitialized
+       -Wno-format
++      -Wno-error=format-security
++      -Wformat
+     )
+ 
+     if(TARGET espeak-ng-bin)
+       target_compile_options(espeak-ng-bin PRIVATE
+         -Wno-unused-result
++        -Wno-error=format-security
++        -Wformat
+       )
+     endif()
+   endif()
diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
new file mode 100644
index 000000000000..a9dcc9c30513
--- /dev/null
+++ b/pkgs/by-name/sh/sherpa-onnx/package.nix
@@ -0,0 +1,298 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  pkg-config,
+  python3Packages,
+  alsa-lib,
+  espeak-ng,
+  onnxruntime,
+  cudaSupport ? onnxruntime.cudaSupport,
+  cudaPackages ? { },
+  stdenv,
+  alsa-plugins,
+  clang-tools,
+  tree,
+}:
+
+let
+  version = "1.12.23";
+
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
+  cudaCapabilities = cudaPackages.cudaFlags.cudaCapabilities;
+  # E.g. [ "80" "86" "90" ]
+  cudaArchitectures = (map cudaPackages.cudaFlags.dropDot cudaCapabilities);
+  cudaArchitecturesString = lib.strings.concatStringsSep ";" cudaArchitectures;
+
+  espeak-ng-patched = (
+    espeak-ng.overrideAttrs (old: {
+      version = "f6fed6c58b5e0998b8e68c6610125e2d07d595a7";
+      src = fetchFromGitHub {
+        owner = "espeak-ng";
+        repo = "espeak-ng";
+        rev = "f6fed6c58b5e0998b8e68c6610125e2d07d595a7";
+        hash = "sha256-+3JHColf/g/T7zDIGIUmj8hig+uZMN0KqlTVzIXsNTw=";
+      };
+      postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+        wrapProgram $out/bin/espeak-ng-bin \
+          --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib
+      '';
+      patches = [ ];
+    })
+  );
+
+  cache = [
+    {
+      name = "espeak-ng-f6fed6c58b5e0998b8e68c6610125e2d07d595a7.zip";
+      src = fetchurl {
+        url = "https://github.com/csukuangfj/espeak-ng/archive/f6fed6c58b5e0998b8e68c6610125e2d07d595a7.zip";
+        hash = "sha256-cMv0BQ56AUquGRQLBeVySdpHIPVhKEWfvjqTvq+XGuY=";
+      };
+    }
+    {
+      name = "kaldi-native-fbank-1.22.3.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/csukuangfj/kaldi-native-fbank/archive/refs/tags/v1.22.3.tar.gz";
+        hash = "sha256-kXbMZvx84e34XPNVsG4yDFfbYpffdCd/V1GDRoiTz2E=";
+      };
+    }
+    {
+      name = "pybind11-3.0.0.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/pybind/pybind11/archive/refs/tags/v3.0.0.tar.gz";
+        hash = "sha256-RTsaPismbDrp2ockEcrbbWk6wYBjvXMibZbPtwFaIAw=";
+      };
+    }
+    {
+      name = "simple-sentencepiece-0.7.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/pkufool/simple-sentencepiece/archive/refs/tags/v0.7.tar.gz";
+        hash = "sha256-F0ioIgYKNbqp9mCfhO/I61TcDnS57OPYI2e3EZ/cda8=";
+      };
+    }
+    {
+      name = "kaldifst-1.7.17.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/k2-fsa/kaldifst/archive/refs/tags/v1.7.17.tar.gz";
+        hash = "sha256-xLcBojpAC9qAMlhrAsfg1egTp2WDLfYMI+bfnmKwEPQ=";
+      };
+    }
+    {
+      name = "kaldi-decoder-0.2.10.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.2.10.tar.gz";
+        hash = "sha256-o9YC7cH0Iqz+ZjFT+vPwpxYwXsH5W4/PnSjTAdaCcwk=";
+      };
+    }
+    {
+      name = "cargs-1.0.3.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/likle/cargs/archive/refs/tags/v1.0.3.tar.gz";
+        hash = "sha256-3bolvTXpxsdbxwbBJgAbjOjghNQO83BQ5qppY+g264s=";
+      };
+    }
+    {
+      name = "piper-phonemize-78a788e0b719013401572d70fef372e77bff8e43.zip";
+      src = fetchurl {
+        url = "https://github.com/csukuangfj/piper-phonemize/archive/78a788e0b719013401572d70fef372e77bff8e43.zip";
+        hash = "sha256-iWQaRkiaSJh1RkPOV72pybVLTKRkhf3AK/DchLhmZF0=";
+      };
+    }
+    {
+      name = "eigen-3.4.0.tar.gz";
+      src = fetchurl {
+        url = "https://gitlab.com/libeigen/eigen/-/archive/3.4.0/eigen-3.4.0.tar.gz";
+        hash = "sha256-hYYIT3H5veVF7n+m0AKIsmSit6w2B7l05U0T5xYsHHI=";
+      };
+    }
+    {
+      name = "openfst-sherpa-onnx-2024-06-19.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/csukuangfj/openfst/archive/refs/tags/sherpa-onnx-2024-06-19.tar.gz";
+        hash = "sha256-XJjoLMUJxWGFAt3khguOoE2EOFDtV+bWtZC2RLJohT0=";
+      };
+    }
+    {
+      name = "hclust-cpp-2024-09-29.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/csukuangfj/hclust-cpp/archive/refs/tags/2024-09-29.tar.gz";
+        hash = "sha256-q6tRRIo8tUJyquB1IpcDBuCyzGR51Z17Geeu5NbO3TM=";
+      };
+    }
+    {
+      name = "asio-asio-1-24-0.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/chriskohlhoff/asio/archive/refs/tags/asio-1-24-0.tar.gz";
+        hash = "sha256-y8qroPZnInh7Gnwzr+G++zoBK1rzrX2n/w9rjJt6ils=";
+      };
+    }
+    {
+      name = "googletest-1.13.0.tar.gz";
+      src = fetchurl {
+        url = "https://github.com/google/googletest/archive/refs/tags/v1.13.0.tar.gz";
+        hash = "sha256-rX/boR6gEcHZJbMonPSvLGajUuGNTHJkOS/q116Rk2M=";
+      };
+    }
+    {
+      name = "pa_stable_v190700_20210406.tgz";
+      src = fetchurl {
+        url = "http://files.portaudio.com/archives/pa_stable_v190700_20210406.tgz";
+        hash = "sha256-R++/Qsd8GaBdIuYn1Chz6ZHsDBNXIZwNdM5qKUjLLe8=";
+      };
+    }
+    {
+      name = "websocketpp-b9aeec6eaf3d5610503439b4fae3581d9aff08e8.zip";
+      src = fetchurl {
+        url = "https://github.com/zaphoyd/websocketpp/archive/b9aeec6eaf3d5610503439b4fae3581d9aff08e8.zip";
+        hash = "sha256-E4UTXt6Bkaf7757ICZ48Wmc9SN8MFDlYIWzRaQVn9YM=";
+      };
+    }
+    {
+      name = "kissfft-febd4caeed32e33ad8b2e0bb5ea77542c40f18ec.zip";
+      src = fetchurl {
+        url = "https://github.com/mborgerding/kissfft/archive/febd4caeed32e33ad8b2e0bb5ea77542c40f18ec.zip";
+        hash = "sha256-SXED5mQWjr45WAt1etvmFvbPhaFlcq9YHKe8QtCrE/0=";
+      };
+    }
+  ];
+in
+effectiveStdenv.mkDerivation rec {
+  pname = "sherpa-onnx";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "k2-fsa";
+    repo = "sherpa-onnx";
+    rev = "v${version}";
+    hash = "sha256-FZbFhePhQqUow2rXjGVjqo8nvvB43SUymmHR3TMdEas=";
+    fetchSubmodules = true;
+  };
+  separateDebugInfo = true;
+  patches = [
+    ./espeak.patch
+  ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3Packages.python
+    espeak-ng-patched
+  ]
+  ++ (with python3Packages; [
+    pip
+    python
+    build
+    setuptools
+    wheel
+    onnxruntime
+    pybind11
+    numpy
+  ])
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    alsa-lib
+    clang-tools
+  ]
+  ++ (with python3Packages; [
+    packaging
+  ])
+  ++ lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cuda_cccl # cub/cub.cuh
+      libcublas # cublas_v2.h
+      libcurand # curand.h
+      libcusparse # cusparse.h
+      libcufft # cufft.h
+      cudnn # cudnn.h
+      cuda_cudart
+      nccl # cudnn.h
+    ]
+  );
+  outputs = [
+    "out"
+    "python"
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeDir = "cmake";
+
+  # populate dependencies for cmake
+  preConfigure = ''
+    original_ifs="$IFS"
+    for i in ${lib.concatStringsSep " " (map (s: "${s.name},${s.src}") cache)}; do
+      IFS=","
+      set -- $i
+      echo "$1" "$2"
+      cp -r $2 ./$1
+    done
+    IFS="$original_ifs"
+    unset original_ifs
+  '';
+
+  cmakeFlags = [
+    "-S .."
+    "-DFETCHCONTENT_QUIET=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DSHERPA_ONNX_ENABLE_WEBSOCKET=OFF"
+    "-DSHERPA_ONNX_ENABLE_PORTAUDIO=OFF"
+    "-DSHERPA_ONNX_ENABLE_PYTHON=ON"
+    "-DSHERPA_ONNX_BUILD_C_API_EXAMPLES=OFF"
+    "-DSHERPA_ONNX_ENABLE_EPSEAK_NG_EXE=OFF"
+    "-DSHERPA_ONNX_ENABLE_CHECK=OFF"
+    "-DSHERPA_ONNX_ENABLE_C_API=ON"
+    "-Donnxruntime_SOURCE_DIR=${onnxruntime.dev}"
+    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
+    "-DCMAKE_INSTALL_PREFIX=./install"
+    "-DSHERPA_ONNX_ENABLE_GPU=${if cudaSupport then "ON" else "OFF"}"
+    "-Wno-dev"
+  ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "onnxruntime_CUDNN_HOME" "${cudaPackages.cudnn}")
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
+  ];
+
+  env = lib.optionalAttrs effectiveStdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=deprecated-declarations"
+    ];
+  };
+
+  # doCheck = false;
+
+  requiredSystemFeatures = lib.optionals cudaSupport [ "big-parallel" ];
+
+  buildPhase = ''
+    export CMAKE_ARGS="''${cmakeFlags[*]}"
+    python -m build --wheel --no-isolation --skip-dependency-check --outdir "$python/" ..
+  '';
+
+  postInstall = ''
+    ${tree}/bin/tree /build/source/build
+    cp -R /build/source/build/install/bin $out
+    cp -R /build/source/build/install/include $out
+    cp -R /build/source/build/install/lib $out
+  '';
+
+  passthru = {
+    inherit cudaSupport cudaPackages onnxruntime; # for the nugets, wheels etc
+    espeak-ng = espeak-ng-patched;
+  };
+
+  meta = with lib; {
+    description = "Speech-to-text, text-to-speech, and speaker recongition using next-gen Kaldi with onnxruntime without Internet connection.";
+    longDescription = ''
+      Speech-to-text, text-to-speech, and speaker recongition using next-gen Kaldi with onnxruntime without Internet connection.
+    '';
+    homepage = "https://github.com/k2-fsa/sherpa-onnx";
+    changelog = "https://github.com/k2-fsa/sherpa-onnx/releases/tag/v${version}";
+    platforms = platforms.unix;
+    license = licenses.asl20;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/development/python-modules/sherpa-onnx/default.nix b/pkgs/development/python-modules/sherpa-onnx/default.nix
new file mode 100644
index 000000000000..a0759bdd063d
--- /dev/null
+++ b/pkgs/development/python-modules/sherpa-onnx/default.nix
@@ -0,0 +1,55 @@
+{
+  buildPythonPackage,
+  sherpa-onnx,
+  ml-dtypes,
+  numpy,
+  protobuf,
+  typing-extensions,
+}:
+buildPythonPackage {
+  inherit (sherpa-onnx)
+    pname
+    version
+    src
+    ;
+  format = "wheel";
+
+  dontUseWheelUnpack = true;
+
+  buildInputs = [
+    sherpa-onnx
+  ];
+
+  dependencies = [
+    sherpa-onnx
+    ml-dtypes
+    numpy
+    protobuf
+    typing-extensions
+  ];
+
+  postUnpack = ''
+    cp -rv "${sherpa-onnx.python}" "$sourceRoot/dist"
+    chmod +w "$sourceRoot/dist"
+  '';
+
+  # The executables are just utility scripts that aren't too important
+  postInstall = ''
+    rm -rv $out/bin
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "sherpa_onnx" ];
+
+  meta = {
+    # Explicitly inherit from ONNX's meta to avoid pulling in attributes added by stdenv.mkDerivation.
+    inherit (sherpa-onnx.meta)
+      changelog
+      description
+      homepage
+      license
+      maintainers
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f172b404a1..83194a65f184 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17241,6 +17241,12 @@ self: super: with self; {
 
   shellingham = callPackage ../development/python-modules/shellingham { };
 
+  sherpa-onnx = callPackage ../development/python-modules/sherpa-onnx {
+    sherpa-onnx = pkgs.sherpa-onnx.override {
+      python3Packages = self;
+    };
+  };
+
   shiboken2 = toPythonModule (
     callPackage ../development/python-modules/shiboken2 { inherit (pkgs) cmake llvmPackages qt5; }
   );
