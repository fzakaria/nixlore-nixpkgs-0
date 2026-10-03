From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-metal: 0.62.2 -> 0.79.0
Date: Sat, 03 Oct 2026 13:08:08 +0000
Message-ID: <569794.patch.7e1dca371050@nixpkgs.nixlore.dev>
In-Reply-To: <569794@nixpkgs.nixlore.dev>
References: <569794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569794/commits/7e1dca37105052626b80ab5d7a0cd47abbb7b864
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/deps.nix             | 217 ++++--
 pkgs/by-name/tt/tt-metal/elfio-cstdint.patch  |  11 +
 pkgs/by-name/tt/tt-metal/package.nix          |  24 +-
 pkgs/by-name/tt/tt-metal/sfpi.nix             |  16 +-
 .../tt-metal/spsc-marker-decode-simde.patch   | 622 ++++++++++++++++++
 5 files changed, 814 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/tt/tt-metal/elfio-cstdint.patch
 create mode 100644 pkgs/by-name/tt/tt-metal/spsc-marker-decode-simde.patch

diff --git a/pkgs/by-name/tt/tt-metal/deps.nix b/pkgs/by-name/tt/tt-metal/deps.nix
index e447c89c75ad..92addbafdf28 100644
--- a/pkgs/by-name/tt/tt-metal/deps.nix
+++ b/pkgs/by-name/tt/tt-metal/deps.nix
@@ -1,12 +1,39 @@
-{ fetchFromGitHub }:
 {
+  fetchFromGitHub,
+  applyPatches,
+  ttMetalSrc,
+}:
+{
+  # third_party/CMakeLists.txt
+  blake3 = applyPatches {
+    src = fetchFromGitHub {
+      owner = "BLAKE3-team";
+      repo = "BLAKE3";
+      tag = "1.8.4";
+      hash = "sha256-Xz0LH0YpUjDishvXsW6VNK8msFlPXg08wFoSfbgws0g=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/blake3_install_dir.patch"
+    ];
+  };
+  protobuf = applyPatches {
+    src = fetchFromGitHub {
+      owner = "protocolbuffers";
+      repo = "protobuf";
+      tag = "v21.12";
+      hash = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/protobuf_noreturn.patch"
+    ];
+  };
   yaml-cpp = fetchFromGitHub {
     owner = "jbeder";
     repo = "yaml-cpp";
-    tag = "0.8.0";
-    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
+    rev = "2f86d13775d119edbb69af52e5f566fd65c6953b";
+    hash = "sha256-GtUTbEaRR3+GfVkt3t8EsqBHVffVKOl8urtQTaHozIo=";
   };
-  googletest = fetchFromGitHub {
+  gtest = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
     tag = "v1.13.0";
@@ -18,29 +45,35 @@
     tag = "v1.2.6";
     hash = "sha256-qjy5KyAm7/WeCyxMu/5QrBVjDSJPs0q/ZPyQwXp0WLA=";
   };
-  fmt = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    tag = "11.1.4";
-    hash = "sha256-sUbxlYi/Aupaox3JjWFqXIjcaQa0LFjclQAOleT+FRA=";
-  };
   enchantum = fetchFromGitHub {
     owner = "ZXShady";
     repo = "enchantum";
     rev = "8ca5b0eb7e7ebe0252e5bc6915083f1dd1b8294e";
     hash = "sha256-q2bbNAMpNJYedekEDtTQ2qI2+GPdkTsuxAHCBaAnuTA=";
   };
-  range-v3 = fetchFromGitHub {
-    owner = "ericniebler";
-    repo = "range-v3";
-    tag = "0.12.0";
-    hash = "sha256-bRSX91+ROqG1C3nB9HSQaKgLzOHEFy9mrD2WW3PRBWU=";
+  fmt = fetchFromGitHub {
+    owner = "fmtlib";
+    repo = "fmt";
+    tag = "11.1.4";
+    hash = "sha256-sUbxlYi/Aupaox3JjWFqXIjcaQa0LFjclQAOleT+FRA=";
+  };
+  range-v3 = applyPatches {
+    src = fetchFromGitHub {
+      owner = "ericniebler";
+      repo = "range-v3";
+      tag = "0.12.0";
+      hash = "sha256-bRSX91+ROqG1C3nB9HSQaKgLzOHEFy9mrD2WW3PRBWU=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/range-v3.patch"
+    ];
   };
-  pybind11 = fetchFromGitHub {
-    owner = "pybind";
-    repo = "pybind11";
-    tag = "v2.13.6";
-    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
+  nanobind = fetchFromGitHub {
+    owner = "wjakob";
+    repo = "nanobind";
+    rev = "86e5626728fc282637a6c338597120913dded1bb";
+    fetchSubmodules = true;
+    hash = "sha256-jAg/CotM361gc+5Ymsz8jP0ddLBzrFTxCkssJKFe0NY=";
   };
   nlohmann_json = fetchFromGitHub {
     owner = "nlohmann";
@@ -48,23 +81,38 @@
     tag = "v3.11.3";
     hash = "sha256-7F0Jon+1oWL7uqet5i1IgHX0fUw/+z0QwEcA3zs5xHg=";
   };
-  xtl = fetchFromGitHub {
-    owner = "xtensor-stack";
-    repo = "xtl";
-    tag = "0.8.0";
-    hash = "sha256-hhXM2fG3Yl4KeEJlOAcNPVLJjKy9vFlI63lhbmIAsT8=";
-  };
-  xtensor = fetchFromGitHub {
-    owner = "xtensor-stack";
-    repo = "xtensor";
-    tag = "0.26.0";
-    hash = "sha256-gAGLb5NPT4jiIpXONqY+kalxKCFKFXlNqbM79x1lTKE=";
-  };
-  xtensor-blas = fetchFromGitHub {
-    owner = "xtensor-stack";
-    repo = "xtensor-blas";
-    tag = "0.22.0";
-    hash = "sha256-Lg6MjJbZUCMqv4eSiZQrLfJy/86RWQ9P85UfeIQJ6bk=";
+  xtl = applyPatches {
+    src = fetchFromGitHub {
+      owner = "xtensor-stack";
+      repo = "xtl";
+      tag = "0.8.0";
+      hash = "sha256-hhXM2fG3Yl4KeEJlOAcNPVLJjKy9vFlI63lhbmIAsT8=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/xtl.patch"
+    ];
+  };
+  xtensor = applyPatches {
+    src = fetchFromGitHub {
+      owner = "xtensor-stack";
+      repo = "xtensor";
+      tag = "0.26.0";
+      hash = "sha256-gAGLb5NPT4jiIpXONqY+kalxKCFKFXlNqbM79x1lTKE=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/xtensor.patch"
+    ];
+  };
+  xtensor-blas = applyPatches {
+    src = fetchFromGitHub {
+      owner = "xtensor-stack";
+      repo = "xtensor-blas";
+      tag = "0.22.0";
+      hash = "sha256-Lg6MjJbZUCMqv4eSiZQrLfJy/86RWQ9P85UfeIQJ6bk=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/xtensor-blas.patch"
+    ];
   };
   benchmark = fetchFromGitHub {
     owner = "google";
@@ -78,24 +126,18 @@
     tag = "v3.7.0";
     hash = "sha256-q2IYhG84hPIZhuogWf6ojDG9S9ZyuJz9s14kQyIc6t0=";
   };
+  flatbuffers = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    tag = "v24.3.25";
+    hash = "sha256-uE9CQnhzVgOweYLhWPn2hvzXHyBbFiFVESJ1AEM3BmA=";
+  };
   simd-everywhere = fetchFromGitHub {
     owner = "simd-everywhere";
     repo = "simde";
     tag = "v0.8.2";
     hash = "sha256-igjDHCpKXy6EbA9Mf6peL4OTVRPYTV0Y2jbgYQuWMT4=";
   };
-  msgpack = fetchFromGitHub {
-    owner = "msgpack";
-    repo = "msgpack-c";
-    tag = "cpp-6.1.0";
-    hash = "sha256-VqzFmm3MmMhWyooOsz1d9gwwbn/fnnxpkCFwqKR6los=";
-  };
-  tokenizers-cpp = fetchFromGitHub {
-    owner = "mlc-ai";
-    repo = "tokenizers-cpp";
-    rev = "55d53aa38dc8df7d9c8bd9ed50907e82ae83ce66";
-    hash = "sha256-CkW8S6LHHOY+tz3hHoWBzwGb3f25LFp41F/jH4pdKI4=";
-  };
   spdlog = fetchFromGitHub {
     owner = "gabime";
     repo = "spdlog";
@@ -105,26 +147,70 @@
   tt-logger = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-logger";
-    tag = "v1.1.5";
-    hash = "sha256-lw8L4pCAGObCkiuF/JFC9PmcQgwmJZOOo1cbaUMvo+I=";
-  };
+    tag = "v1.1.8";
+    hash = "sha256-cAQLxxwxRkRh1hwDVyDPOr3wsiC2DStUP0UMSiY0vHg=";
+  };
+  cadical = applyPatches {
+    src = fetchFromGitHub {
+      owner = "arminbiere";
+      repo = "cadical";
+      tag = "rel-2.2.1";
+      hash = "sha256-dYRaw9DI63Nqz0IJkfQYU4y00KSfq1Xv0xZuL1G15CY=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/cadical_vivify_include_tuple.patch"
+    ];
+  };
+  capnproto = applyPatches {
+    src = fetchFromGitHub {
+      owner = "capnproto";
+      repo = "capnproto";
+      rev = "d135c9ca5e15219eaf131dfce1a41afdbaea9aab";
+      hash = "sha256-aDcn4bLZGq8915/NPPQsN5Jv8FRWd8cAspkG3078psc=";
+    };
+    patches = [
+      "${ttMetalSrc}/third_party/capnproto_capture_this.patch"
+      "${ttMetalSrc}/third_party/capnproto_pthread.patch"
+    ];
+  };
+  ttexalens = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-exalens";
+    rev = "6f5720240b7254b25cb3d78aef81769fc12a30f9";
+    hash = "sha256-QX9fh4KPJEj4AQjDViPQgVW1JxOADWJk0SlASLJTUCY=";
+  };
+
+  # tt-exalens: cmake/native_elf.cmake
+  libdwarf = fetchFromGitHub {
+    owner = "davea42";
+    repo = "libdwarf-code";
+    tag = "v2.3.1";
+    hash = "sha256-azVCzQt9oA40YACa9PkdNt0D8vWRNHXXGoSFOYNJxgA=";
+  };
+  elfio = applyPatches {
+    src = fetchFromGitHub {
+      owner = "serge1";
+      repo = "ELFIO";
+      tag = "Release_3.12";
+      hash = "sha256-tDRBscs2L/3gYgLQvb1+8nNxqkr8v1xBkeDXuOqShX4=";
+    };
+    patches = [
+      ./elfio-cstdint.patch
+    ];
+  };
+
+  # tt_metal/third_party/umd/third_party/CMakeLists.txt
   nanomsg = fetchFromGitHub {
     owner = "nanomsg";
     repo = "nng";
     tag = "v1.8.0";
     hash = "sha256-E2uosZrmxO3fqwlLuu5e36P70iGj5xUlvhEb+1aSvOA=";
   };
-  flatbuffers = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    tag = "v24.3.25";
-    hash = "sha256-uE9CQnhzVgOweYLhWPn2hvzXHyBbFiFVESJ1AEM3BmA=";
-  };
   libuv = fetchFromGitHub {
     owner = "libuv";
     repo = "libuv";
-    tag = "v1.48.0";
-    hash = "sha256-U68BmIQNpmIy3prS7LkYl+wvDJQNikoeFiKh50yQFoA=";
+    tag = "v1.51.0";
+    hash = "sha256-ayTk3qkeeAjrGj5ab7wF7vpWI8XWS1EeKKUqzaD/LY0=";
   };
   cxxopts = fetchFromGitHub {
     owner = "jarro2783";
@@ -132,11 +218,10 @@
     rev = "dbf4c6a66816f6c3872b46cc6af119ad227e04e1";
     hash = "sha256-2Z8DT9ihlmbiqCi8gcNzW4C5AUh4xCrpCKrGbRYcreQ=";
   };
-  nanobind = fetchFromGitHub {
-    owner = "wjakob";
-    repo = "nanobind";
-    tag = "v2.7.0";
-    fetchSubmodules = true;
-    hash = "sha256-ex5svqDp9XJtiNCxu0249ORL6LbG679U6PvKQaWANmE=";
+  umd_asio = fetchFromGitHub {
+    owner = "chriskohlhoff";
+    repo = "asio";
+    tag = "asio-1-30-2";
+    hash = "sha256-g+ZPKBUhBGlgvce8uTkuR983unD2kbQKgoddko7x+fk=";
   };
 }
diff --git a/pkgs/by-name/tt/tt-metal/elfio-cstdint.patch b/pkgs/by-name/tt/tt-metal/elfio-cstdint.patch
new file mode 100644
index 000000000000..019878aa0563
--- /dev/null
+++ b/pkgs/by-name/tt/tt-metal/elfio-cstdint.patch
@@ -0,0 +1,11 @@
+--- a/elfio/elf_types.hpp
++++ b/elfio/elf_types.hpp
+@@ -23,6 +23,8 @@ THE SOFTWARE.
+ #ifndef ELFTYPES_H
+ #define ELFTYPES_H
+ 
++#include <cstdint>
++
+ #ifdef __cplusplus
+ namespace ELFIO {
+ #endif
diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index 1647b5053f9f..4372e08d0058 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
+  applyPatches,
   callPackage,
   pkg-config,
   cmake,
@@ -15,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tt-metal";
-  version = "0.62.2";
+  version = "0.79.0";
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-metal";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ZIUjZLifRVmpWpG8Ty+I+pwgpIf5r9gJkI8ULTau4OE=";
+    hash = "sha256-sA9ryiVDBF9yJUfQ2cQDvphEC0nVQx6X2F91s2BA8Qo=";
   };
 
   cpm = fetchurl {
@@ -32,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   sfpi = callPackage ./sfpi.nix { };
 
+  patches = [
+    # Remove in next release 0.80.0
+    ./spsc-marker-decode-simde.patch
+  ];
+
   postUnpack = ''
     mkdir -p "$sourceRoot/runtime"
     ln -s "$sfpi" "$sourceRoot/runtime/sfpi"
@@ -40,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     cp $cpm cmake/CPM.cmake
     cp $cpm tt_metal/third_party/umd/cmake/CPM.cmake
+
+    patchShebangs tt_metal/sfpi-info.sh tt_metal/llrt/hal/codegen
+    substituteInPlace tt_metal/sfpi-info.sh \
+      --replace-fail 'sfpi_arch=$(uname -m)' $'sfpi_dist=debian\nsfpi_arch=$(uname -m)'
   '';
 
   cmakeFlags = [
@@ -47,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
     (lib.cmakeFeature "VERSION_NUMERIC" finalAttrs.version)
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+    (lib.cmakeBool "ENABLE_TRACY" false)
   ];
 
   preConfigure = ''
@@ -55,11 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
       (name: src: "cp -r --no-preserve=ownership,mode ${src} build/_deps/${name}-src")
       (
         import ./deps.nix {
-          inherit fetchFromGitHub;
+          inherit fetchFromGitHub applyPatches;
+          ttMetalSrc = finalAttrs.src;
         }
       )
     }
     cp $cpm build/_deps/tt-logger-src/cmake/CPM.cmake
+
+    appendToVar cmakeFlags "-Dcadical_SOURCE_DIR=$PWD/build/_deps/cadical-src"
+    appendToVar cmakeFlags "-DCPM_umd_asio_SOURCE=$PWD/build/_deps/umd_asio-src"
+    appendToVar cmakeFlags "-DCPM_ELFIO_SOURCE=$PWD/build/_deps/elfio-src"
   '';
 
   # CMake install fails because "$out/include/tt-logger" tree does not exist.
@@ -87,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Fixes the parallel hook crashing in the fixupPhase with no error.
   noAuditTmpdir = true;
 
+  passthru.sfpi = finalAttrs.sfpi;
+
   meta = {
     description = "TT-NN operator library, and TT-Metalium low level kernel programming model";
     homepage = "https://github.com/tenstorrent/tt-metal";
diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
index d00f3c0c9179..af4c3c69cfba 100644
--- a/pkgs/by-name/tt/tt-metal/sfpi.nix
+++ b/pkgs/by-name/tt/tt-metal/sfpi.nix
@@ -5,13 +5,14 @@
   runCommand,
   autoPatchelfHook,
   ncurses,
-  isl_0_23,
   mpfr,
   libmpc,
   xz,
+  zstd,
+  expat,
 }:
 let
-  version = "7.1.0";
+  version = "7.78.0";
 in
 runCommand "sfpi-${version}"
   {
@@ -23,21 +24,22 @@ runCommand "sfpi-${version}"
 
     buildInputs = [
       ncurses
-      isl_0_23
       mpfr
       libmpc
       xz
+      zstd
+      expat
     ];
 
     src =
       {
         aarch64-linux = fetchurl {
-          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_aarch64.txz";
-          hash = "sha256-MzI159hiitk1iyeGfQaDOQZhqGjfafpCMz6zmM3HrYs=";
+          url = "https://github.com/tenstorrent/sfpi/releases/download/${version}/sfpi_${version}_aarch64_debian.txz";
+          hash = "sha256-ATcNRyNZ6c3DOb+s5k7ATpMafr6k3+DoZJYTgd0rdHI=";
         };
         x86_64-linux = fetchurl {
-          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_x86_64.txz";
-          hash = "sha256-rQfFveg1ht+jLfk3ZOJadX26+ODE3WW5E0/18eIl7RQ=";
+          url = "https://github.com/tenstorrent/sfpi/releases/download/${version}/sfpi_${version}_x86_64_debian.txz";
+          hash = "sha256-RkxkdZ5EG4Qda8BiFtvUcNeg8Yjg/6msjrsuQEzyRNs=";
         };
       }
       ."${stdenv.hostPlatform.system}" or (throw "SFPI does not support ${stdenv.hostPlatform.system}");
diff --git a/pkgs/by-name/tt/tt-metal/spsc-marker-decode-simde.patch b/pkgs/by-name/tt/tt-metal/spsc-marker-decode-simde.patch
new file mode 100644
index 000000000000..5cb24fe1c837
--- /dev/null
+++ b/pkgs/by-name/tt/tt-metal/spsc-marker-decode-simde.patch
@@ -0,0 +1,622 @@
+--- a/tt_metal/impl/streaming_profiler/spsc_marker_decode.hpp
++++ b/tt_metal/impl/streaming_profiler/spsc_marker_decode.hpp
+@@ -17,11 +17,8 @@
+ #include <span>
+ #include <vector>
+ 
+-#include <immintrin.h>
+-
+-#if !defined(__AVX2__)
+-#error "the streaming profiler decode is AVX2 code; build for x86-64-v3 or newer"
+-#endif
++// SIMDe uses native AVX2 where available and supported host instructions otherwise.
++#include <simde/x86/avx2.h>
+ 
+ #include "hostdev/streaming_profiler_common.h"
+ #include "spsc_packet.h"
+@@ -284,6 +281,7 @@
+ // false when there is none. The chain unrolls in table order. always_inline, like the handlers it takes: a handler
+ // left out of line captures the walk's locals by address and pushes them all out of registers.
+ template <bool (*Pred)(Kind), size_t I = 0, typename H>
++// NOLINTNEXTLINE(cppcoreguidelines-missing-std-forward) -- Reuse the callback as an lvalue through recursive calls.
+ __attribute__((always_inline)) inline bool spsc_for_format(uint32_t t, H&& handle) {
+     if constexpr (I == kFormats.size()) {
+         return false;
+@@ -299,6 +297,7 @@
+ }
+ // Runs handle.template operator()<F>() for every row whose kind Pred accepts, in table order.
+ template <bool (*Pred)(Kind), size_t I = 0, typename H>
++// NOLINTNEXTLINE(cppcoreguidelines-missing-std-forward) -- Reuse the callback as an lvalue through recursive calls.
+ __attribute__((always_inline)) inline void spsc_for_each_format(H&& handle) {
+     if constexpr (I < kFormats.size()) {
+         if constexpr (Pred(kFormats[I].kind)) {
+@@ -324,37 +323,38 @@
+ // Built at lane entry; a STICKY_TIMER re-blends only the th lanes, a STICKY_PROG only the prog lanes.
+ struct SpscLaneConsts {
+     uint64_t th_hi;
+-    __m256i tv, mv, coords_v;  // th << 32 / prog << 32 / the coordinates, per qword
+-    __m256i zone_half, zone_half64, point_half, point_half64;
+-    __m128i tail;
++    simde__m256i tv, mv, coords_v;  // th << 32 / prog << 32 / the coordinates, per qword
++    simde__m256i zone_half, zone_half64, point_half, point_half64;
++    simde__m128i tail;
+ };
+ inline void spsc_lane_consts_th(SpscLaneConsts& c, uint32_t th) {
+     c.th_hi = static_cast<uint64_t>(th) << 32;
+-    c.tv = _mm256_set1_epi64x(static_cast<long long>(c.th_hi));
+-    const __m256i thv = _mm256_set1_epi32(static_cast<int>(th));
+-    c.zone_half = _mm256_blend_epi32(c.zone_half, thv, 0x02);
+-    c.point_half = _mm256_blend_epi32(c.point_half, thv, 0x02);
++    c.tv = simde_mm256_set1_epi64x(static_cast<long long>(c.th_hi));
++    const simde__m256i thv = simde_mm256_set1_epi32(static_cast<int>(th));
++    c.zone_half = simde_mm256_blend_epi32(c.zone_half, thv, 0x02);
++    c.point_half = simde_mm256_blend_epi32(c.point_half, thv, 0x02);
+ }
+ inline void spsc_lane_consts_prog(SpscLaneConsts& c, uint32_t prog) {
+-    c.mv = _mm256_set1_epi64x(static_cast<long long>(static_cast<uint64_t>(prog) << 32));
+-    const __m256i pgv = _mm256_set1_epi32(static_cast<int>(prog));
+-    for (__m256i* h : {&c.zone_half, &c.zone_half64, &c.point_half, &c.point_half64}) {
+-        *h = _mm256_blend_epi32(*h, pgv, 0x20);
++    c.mv = simde_mm256_set1_epi64x(static_cast<long long>(static_cast<uint64_t>(prog) << 32));
++    const simde__m256i pgv = simde_mm256_set1_epi32(static_cast<int>(prog));
++    for (simde__m256i* h : {&c.zone_half, &c.zone_half64, &c.point_half, &c.point_half64}) {
++        *h = simde_mm256_blend_epi32(*h, pgv, 0x20);
+     }
+ }
+ inline void spsc_lane_consts(SpscLaneConsts& c, const SpscRecConsts& r, uint32_t th, uint32_t prog) {
+-    const __m256i half =
+-        _mm256_setr_epi32(0, 0, 0, 0, 0, 0, static_cast<int>(r.coords[0]), static_cast<int>(r.coords[1]));
++    const simde__m256i half =
++        simde_mm256_setr_epi32(0, 0, 0, 0, 0, 0, static_cast<int>(r.coords[0]), static_cast<int>(r.coords[1]));
+     c.zone_half = c.zone_half64 = c.point_half = c.point_half64 = half;
+-    c.coords_v = _mm256_set1_epi64x(static_cast<long long>(r.coords[0] | (static_cast<uint64_t>(r.coords[1]) << 32)));
+-    c.tail = _mm_loadu_si128(reinterpret_cast<const __m128i*>(r.tail));
++    c.coords_v =
++        simde_mm256_set1_epi64x(static_cast<long long>(r.coords[0] | (static_cast<uint64_t>(r.coords[1]) << 32)));
++    c.tail = simde_mm_loadu_si128(reinterpret_cast<const simde__m128i*>(r.tail));
+     spsc_lane_consts_th(c, th);
+     spsc_lane_consts_prog(c, prog);
+ }
+ // The constant half of an F record: its th lane is blended in only when the timestamp's high half comes from the
+ // lane's sticky.
+ template <PacketFormat F>
+-inline __m256i spsc_half(const SpscLaneConsts& c) {
++inline simde__m256i spsc_half(const SpscLaneConsts& c) {
+     if constexpr (F.kind == Kind::Zone) {
+         return F.has_ts_hi() ? c.zone_half64 : c.zone_half;
+     } else {
+@@ -363,33 +363,35 @@
+ }
+ 
+ // The vector constants the kernels share; all fold to immediates once inlined.
+-inline __m256i spsc_dw_type_mask() {
+-    return _mm256_set1_epi32(static_cast<int>((0xFFFFFFFFu >> PP_TYPE_SHIFT) << PP_TYPE_SHIFT));
++inline simde__m256i spsc_dw_type_mask() {
++    return simde_mm256_set1_epi32(static_cast<int>((0xFFFFFFFFu >> PP_TYPE_SHIFT) << PP_TYPE_SHIFT));
++}
++inline simde__m256i spsc_dw_type(uint32_t type) {
++    return simde_mm256_set1_epi32(static_cast<int>(type << PP_TYPE_SHIFT));
+ }
+-inline __m256i spsc_dw_type(uint32_t type) { return _mm256_set1_epi32(static_cast<int>(type << PP_TYPE_SHIFT)); }
+-inline __m256i spsc_qw_type_mask() {
+-    return _mm256_set1_epi64x(static_cast<long long>((0xFFFFFFFFull >> PP_TYPE_SHIFT) << PP_TYPE_SHIFT));
++inline simde__m256i spsc_qw_type_mask() {
++    return simde_mm256_set1_epi64x(static_cast<long long>((0xFFFFFFFFull >> PP_TYPE_SHIFT) << PP_TYPE_SHIFT));
+ }
+-inline __m256i spsc_qw_type(uint32_t type) {
+-    return _mm256_set1_epi64x(static_cast<long long>(static_cast<uint64_t>(type) << PP_TYPE_SHIFT));
++inline simde__m256i spsc_qw_type(uint32_t type) {
++    return simde_mm256_set1_epi64x(static_cast<long long>(static_cast<uint64_t>(type) << PP_TYPE_SHIFT));
+ }
+-inline __m256i spsc_lane_idx() { return _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7); }
+-inline __m256i spsc_lane0() { return _mm256_setr_epi32(-1, 0, 0, 0, 0, 0, 0, 0); }
++inline simde__m256i spsc_lane_idx() { return simde_mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7); }
++inline simde__m256i spsc_lane0() { return simde_mm256_setr_epi32(-1, 0, 0, 0, 0, 0, 0, 0); }
+ 
+ // A 32 B load holds spsc_recs_per_load<F> whole F packets at word stride F.words; these are its lane constants.
+ template <PacketFormat F>
+ inline constexpr uint32_t spsc_recs_per_load = 8 / F.words;
+ // -1 at word `w` of each whole packet in the load.
+ template <PacketFormat F, uint8_t w>
+-inline __m256i spsc_lanes_at() {
++inline simde__m256i spsc_lanes_at() {
+     constexpr auto L = [](int k) { return (k % F.words == w && k / F.words < 8 / F.words) ? -1 : 0; };
+-    return _mm256_setr_epi32(L(0), L(1), L(2), L(3), L(4), L(5), L(6), L(7));
++    return simde_mm256_setr_epi32(L(0), L(1), L(2), L(3), L(4), L(5), L(6), L(7));
+ }
+ // Word 0 of each whole packet down to its 27-bit id, every other lane kept.
+ template <PacketFormat F>
+-inline __m256i spsc_w0_mask() {
++inline simde__m256i spsc_w0_mask() {
+     constexpr auto L = [](int k) { return (k % F.words == 0 && k / F.words < 8 / F.words) ? 0x07FFFFFF : -1; };
+-    return _mm256_setr_epi32(L(0), L(1), L(2), L(3), L(4), L(5), L(6), L(7));
++    return simde_mm256_setr_epi32(L(0), L(1), L(2), L(3), L(4), L(5), L(6), L(7));
+ }
+ // The lanes of a composed record that come from the constant half rather than the packet: the prog and coordinate
+ // lanes always, plus each field the format lacks.
+@@ -407,68 +409,72 @@
+ // {dur, 0, ...} leaves {start, dur, id | prog << 32, coords} with the borrow in the high half; the lane's tail
+ // follows.
+ template <PacketFormat F, uint32_t r>
+-inline __m256i spsc_compose(__m256i l, __m256i half, __m128i tail, uint8_t* o) {
++inline simde__m256i spsc_compose(simde__m256i l, simde__m256i half, simde__m128i tail, uint8_t* o) {
+     constexpr int b = static_cast<int>(r * F.words);
+     constexpr auto at = [](uint8_t f) { return f == kAbsent ? 0 : b + f; };
+-    const __m256i s = _mm256_blend_epi32(
+-        _mm256_permutevar8x32_epi32(
+-            l, _mm256_setr_epi32(at(F.ts_lo), at(F.ts_hi), at(F.dur_lo), at(F.dur_hi), b, 0, 0, 0)),
++    const simde__m256i s = simde_mm256_blend_epi32(
++        simde_mm256_permutevar8x32_epi32(
++            l, simde_mm256_setr_epi32(at(F.ts_lo), at(F.ts_hi), at(F.dur_lo), at(F.dur_hi), b, 0, 0, 0)),
+         half,
+         spsc_blend_s<F>());
+     if constexpr (F.has_dur()) {
+-        const __m256i d = _mm256_blend_epi32(
+-            _mm256_permutevar8x32_epi32(l, _mm256_setr_epi32(at(F.dur_lo), at(F.dur_hi), 0, 0, 0, 0, 0, 0)),
+-            _mm256_setzero_si256(),
++        const simde__m256i d = simde_mm256_blend_epi32(
++            simde_mm256_permutevar8x32_epi32(l, simde_mm256_setr_epi32(at(F.dur_lo), at(F.dur_hi), 0, 0, 0, 0, 0, 0)),
++            simde_mm256_setzero_si256(),
+             spsc_blend_d<F>());
+-        _mm256_storeu_si256(reinterpret_cast<__m256i*>(o), _mm256_sub_epi64(s, d));
++        simde_mm256_storeu_si256(reinterpret_cast<simde__m256i*>(o), simde_mm256_sub_epi64(s, d));
+     } else {
+-        _mm256_storeu_si256(reinterpret_cast<__m256i*>(o), s);
++        simde_mm256_storeu_si256(reinterpret_cast<simde__m256i*>(o), s);
+     }
+-    _mm_storeu_si128(reinterpret_cast<__m128i*>(o + 32), tail);
++    simde_mm_storeu_si128(reinterpret_cast<simde__m128i*>(o + 32), tail);
+     return s;
+ }
+ 
+ // Eight words from p with the lanes past `readable` zero; a count of zero or less loads nothing. A record's words
+ // are always in range, the load's tail may not be.
+-inline __m256i spsc_words(const uint32_t* p, int32_t readable) {
++inline simde__m256i spsc_words(const uint32_t* p, int32_t readable) {
+     if (readable >= 8) {
+-        return _mm256_loadu_si256(reinterpret_cast<const __m256i*>(p));
++        return simde_mm256_loadu_si256(reinterpret_cast<const simde__m256i*>(p));
+     }
+-    return _mm256_maskload_epi32(
+-        reinterpret_cast<const int*>(p), _mm256_cmpgt_epi32(_mm256_set1_epi32(readable), spsc_lane_idx()));
++    return simde_mm256_maskload_epi32(
++        reinterpret_cast<const int*>(p), simde_mm256_cmpgt_epi32(simde_mm256_set1_epi32(readable), spsc_lane_idx()));
+ }
+ // Four qword records from p, whole records only: a trailing odd word is never one, so its lane reads as zero.
+-inline __m256i spsc_qwords(const uint32_t* p, int32_t readable) {
++inline simde__m256i spsc_qwords(const uint32_t* p, int32_t readable) {
+     if (readable >= 8) {
+-        return _mm256_loadu_si256(reinterpret_cast<const __m256i*>(p));
++        return simde_mm256_loadu_si256(reinterpret_cast<const simde__m256i*>(p));
+     }
+-    return _mm256_maskload_epi64(
+-        reinterpret_cast<const long long*>(p),
+-        _mm256_cmpgt_epi64(_mm256_set1_epi64x(readable / 2), _mm256_setr_epi64x(0, 1, 2, 3)));
++    return simde_mm256_maskload_epi64(
++        reinterpret_cast<const int64_t*>(p),
++        simde_mm256_cmpgt_epi64(simde_mm256_set1_epi64x(readable / 2), simde_mm256_setr_epi64x(0, 1, 2, 3)));
+ }
+ // Records of the type in a quad's compare result, counted from lane 0 to the first miss. A full quad is one test;
+ // only a partial one extracts its mask.
+-inline uint32_t spsc_quad_count(__m256i c) {
+-    if (_mm256_testc_si256(c, _mm256_cmpeq_epi64(c, c))) {
++inline uint32_t spsc_quad_count(simde__m256i c) {
++    if (simde_mm256_testc_si256(c, simde_mm256_cmpeq_epi64(c, c))) {
+         return 4;
+     }
+-    return std::countr_zero(~static_cast<uint32_t>(_mm256_movemask_pd(_mm256_castsi256_pd(c))) & 0x1Fu);
++    return std::countr_zero(~static_cast<uint32_t>(simde_mm256_movemask_pd(simde_mm256_castsi256_pd(c))) & 0x1Fu);
+ }
+ // Four records from per-qword-lane halves: {a, b} is a record's first 16 bytes (start|ts, duration), {m, coords}
+ // its next 16 (id | prog << 32, the coordinates) and `tail` its last. Written whole; a partial quad's spare records
+ // land in the sink's slack.
+-inline void spsc_store_quad(uint8_t* o, __m256i a, __m256i b, __m256i m, __m256i coords, __m128i tail) {
+-    const __m256i ab_lo = _mm256_unpacklo_epi64(a, b);
+-    const __m256i ab_hi = _mm256_unpackhi_epi64(a, b);
+-    const __m256i mc_lo = _mm256_unpacklo_epi64(m, coords);
+-    const __m256i mc_hi = _mm256_unpackhi_epi64(m, coords);
++inline void spsc_store_quad(
++    uint8_t* o, simde__m256i a, simde__m256i b, simde__m256i m, simde__m256i coords, simde__m128i tail) {
++    const simde__m256i ab_lo = simde_mm256_unpacklo_epi64(a, b);
++    const simde__m256i ab_hi = simde_mm256_unpackhi_epi64(a, b);
++    const simde__m256i mc_lo = simde_mm256_unpacklo_epi64(m, coords);
++    const simde__m256i mc_hi = simde_mm256_unpackhi_epi64(m, coords);
+     constexpr uint32_t R = kSpscRecBytes;
+-    _mm256_storeu_si256(reinterpret_cast<__m256i*>(o), _mm256_permute2x128_si256(ab_lo, mc_lo, 0x20));
+-    _mm256_storeu_si256(reinterpret_cast<__m256i*>(o + R), _mm256_permute2x128_si256(ab_hi, mc_hi, 0x20));
+-    _mm256_storeu_si256(reinterpret_cast<__m256i*>(o + 2 * R), _mm256_permute2x128_si256(ab_lo, mc_lo, 0x31));
+-    _mm256_storeu_si256(reinterpret_cast<__m256i*>(o + 3 * R), _mm256_permute2x128_si256(ab_hi, mc_hi, 0x31));
++    simde_mm256_storeu_si256(reinterpret_cast<simde__m256i*>(o), simde_mm256_permute2x128_si256(ab_lo, mc_lo, 0x20));
++    simde_mm256_storeu_si256(
++        reinterpret_cast<simde__m256i*>(o + R), simde_mm256_permute2x128_si256(ab_hi, mc_hi, 0x20));
++    simde_mm256_storeu_si256(
++        reinterpret_cast<simde__m256i*>(o + 2 * R), simde_mm256_permute2x128_si256(ab_lo, mc_lo, 0x31));
++    simde_mm256_storeu_si256(
++        reinterpret_cast<simde__m256i*>(o + 3 * R), simde_mm256_permute2x128_si256(ab_hi, mc_hi, 0x31));
+     for (uint32_t k = 0; k < 4; k++) {
+-        _mm_storeu_si128(reinterpret_cast<__m128i*>(o + k * R + 32), tail);
++        simde_mm_storeu_si128(reinterpret_cast<simde__m128i*>(o + k * R + 32), tail);
+     }
+ }
+ 
+@@ -476,7 +482,7 @@
+ template <PacketFormat F>
+ inline SpscBlockResult spsc_one(const uint32_t* p, uint32_t readable, const SpscLaneConsts& c, uint8_t* dst) {
+     spsc_compose<F, 0>(
+-        _mm256_and_si256(spsc_words(p, static_cast<int32_t>(readable)), spsc_w0_mask<F>()),
++        simde_mm256_and_si256(spsc_words(p, static_cast<int32_t>(readable)), spsc_w0_mask<F>()),
+         spsc_half<F>(c),
+         c.tail,
+         dst);
+@@ -495,9 +501,9 @@
+ template <PacketFormat F>
+ inline bool spsc_run4(const uint32_t* p) {
+     static_assert(F.words == 2);
+-    const __m256i v = _mm256_loadu_si256(reinterpret_cast<const __m256i*>(p));
+-    const __m256i c = _mm256_cmpeq_epi64(_mm256_and_si256(v, spsc_qw_type_mask()), spsc_qw_type(F.type));
+-    return _mm256_testc_si256(c, _mm256_cmpeq_epi64(c, c));
++    const simde__m256i v = simde_mm256_loadu_si256(reinterpret_cast<const simde__m256i*>(p));
++    const simde__m256i c = simde_mm256_cmpeq_epi64(simde_mm256_and_si256(v, spsc_qw_type_mask()), spsc_qw_type(F.type));
++    return simde_mm256_testc_si256(c, simde_mm256_cmpeq_epi64(c, c));
+ }
+ 
+ // noinline on both block kernels: called once per run, and inlined into the walk they share its register file and
+@@ -521,45 +527,43 @@
+     constexpr uint32_t kBlockRecs = kLoads * R;
+     constexpr uint32_t kFullAvail = kBlockWords - kStride + 8;  // every load of the block whole
+     SpscBlockResult out{0, 0, 0, 0, 0};
+-    const __m256i type_mask = spsc_dw_type_mask();
+-    const __m256i ftype = spsc_dw_type(F.type);
+-    const __m256i lanes_w0 = spsc_lanes_at<F, 0>();
+-    const __m256i lane_0 = spsc_lane0();
+-    const __m256i lane_3 = _mm256_setr_epi32(0, 0, 0, -1, 0, 0, 0, 0);
+-    const __m256i w0_mask = spsc_w0_mask<F>();
+-    const __m256i ones = _mm256_set1_epi32(-1);
+-    const __m256i half = spsc_half<F>(c);
+-    const __m128i tail = c.tail;
+-    const __m256i z = _mm256_setzero_si256();
++    const simde__m256i type_mask = spsc_dw_type_mask();
++    const simde__m256i ftype = spsc_dw_type(F.type);
++    const simde__m256i lanes_w0 = spsc_lanes_at<F, 0>();
++    const simde__m256i lane_0 = spsc_lane0();
++    const simde__m256i lane_3 = simde_mm256_setr_epi32(0, 0, 0, -1, 0, 0, 0, 0);
++    const simde__m256i w0_mask = spsc_w0_mask<F>();
++    const simde__m256i ones = simde_mm256_set1_epi32(-1);
++    const simde__m256i half = spsc_half<F>(c);
++    const simde__m128i tail = c.tail;
++    const simde__m256i z = simde_mm256_setzero_si256();
+     const uint64_t th_hi = c.th_hi;
+     const uint32_t* const p0 = p;
+-    const __m256i stall = _mm256_set1_epi32(static_cast<int>(kSpscStallZoneId));
+-    __m256i prev = z, back = z, stall_hit = z, wrap_hit = z;
++    const simde__m256i stall = simde_mm256_set1_epi32(static_cast<int>(kSpscStallZoneId));
++    simde__m256i prev = z, back = z, stall_hit = z, wrap_hit = z;
+     uint32_t total = 0;
+     while (max_recs != 0 && avail >= W) {
+         // One load at a time, stopping at the first whose records are not all F: a lone record costs one load.
+-        __m256i v[kLoads];
++        simde__m256i v[kLoads];
+         uint32_t n = 0;
+         for (uint32_t i = 0; i < kLoads; i++) {
+             if (avail >= kFullAvail) {
+-                v[i] = _mm256_loadu_si256(reinterpret_cast<const __m256i*>(p + i * kStride));
++                v[i] = simde_mm256_loadu_si256(reinterpret_cast<const simde__m256i*>(p + i * kStride));
+             } else {
+-                const __m256i mk = _mm256_cmpgt_epi32(
+-                    _mm256_set1_epi32(static_cast<int>(avail) - static_cast<int>(i * kStride)), spsc_lane_idx());
+-                v[i] = _mm256_maskload_epi32(reinterpret_cast<const int*>(p + i * kStride), mk);
++                const simde__m256i mk = simde_mm256_cmpgt_epi32(
++                    simde_mm256_set1_epi32(static_cast<int>(avail) - static_cast<int>(i * kStride)), spsc_lane_idx());
++                v[i] = simde_mm256_maskload_epi32(reinterpret_cast<const int*>(p + i * kStride), mk);
+             }
+-            const __m256i cm = _mm256_cmpeq_epi32(_mm256_and_si256(v[i], type_mask), ftype);
+-            if (!_mm256_testc_si256(cm, lanes_w0)) {
++            const simde__m256i cm = simde_mm256_cmpeq_epi32(simde_mm256_and_si256(v[i], type_mask), ftype);
++            if (!simde_mm256_testc_si256(cm, lanes_w0)) {
+                 if constexpr (R == 2) {
+-                    n += _mm256_testc_si256(cm, lane_0) ? 1u : 0u;
++                    n += simde_mm256_testc_si256(cm, lane_0) ? 1u : 0u;
+                 }
+                 break;
+             }
+             n += R;
+         }
+-        if (n > max_recs) {
+-            n = max_recs;
+-        }
++        n = std::min(n, max_recs);
+         if (n == 0) {
+             break;
+         }
+@@ -567,36 +571,39 @@
+         // across loads and blocks. Lane 3 is the duration's high word when the format has one.
+         uint32_t i = 0;
+         for (; (i + 1) * R <= n; i++) {
+-            const __m256i l = _mm256_and_si256(v[i], w0_mask);
++            const simde__m256i l = simde_mm256_and_si256(v[i], w0_mask);
+             uint8_t* const o = dst + kSpscRecBytes * R * i;
+-            const __m256i s0 = spsc_compose<F, 0>(l, half, tail, o);
++            const simde__m256i s0 = spsc_compose<F, 0>(l, half, tail, o);
+             if constexpr (R == 2) {
+-                const __m256i s1 = spsc_compose<F, 1>(l, half, tail, o + kSpscRecBytes);
+-                back = _mm256_or_si256(back, _mm256_or_si256(_mm256_cmpgt_epi64(prev, s0), _mm256_cmpgt_epi64(s0, s1)));
++                const simde__m256i s1 = spsc_compose<F, 1>(l, half, tail, o + kSpscRecBytes);
++                back = simde_mm256_or_si256(
++                    back, simde_mm256_or_si256(simde_mm256_cmpgt_epi64(prev, s0), simde_mm256_cmpgt_epi64(s0, s1)));
+                 prev = s1;
+                 if constexpr (F.has_dur_hi()) {
+-                    wrap_hit = _mm256_or_si256(
+-                        wrap_hit, _mm256_or_si256(_mm256_cmpeq_epi32(s0, ones), _mm256_cmpeq_epi32(s1, ones)));
++                    wrap_hit = simde_mm256_or_si256(
++                        wrap_hit,
++                        simde_mm256_or_si256(simde_mm256_cmpeq_epi32(s0, ones), simde_mm256_cmpeq_epi32(s1, ones)));
+                 }
+             } else {
+-                back = _mm256_or_si256(back, _mm256_cmpgt_epi64(prev, s0));
++                back = simde_mm256_or_si256(back, simde_mm256_cmpgt_epi64(prev, s0));
+                 prev = s0;
+                 if constexpr (F.has_dur_hi()) {
+-                    wrap_hit = _mm256_or_si256(wrap_hit, _mm256_cmpeq_epi32(s0, ones));
++                    wrap_hit = simde_mm256_or_si256(wrap_hit, simde_mm256_cmpeq_epi32(s0, ones));
+                 }
+             }
+-            stall_hit = _mm256_or_si256(stall_hit, _mm256_cmpeq_epi32(l, stall));
++            stall_hit = simde_mm256_or_si256(stall_hit, simde_mm256_cmpeq_epi32(l, stall));
+         }
+         if constexpr (R == 2) {
+             if (2 * i < n) {  // an odd last record: the load's second record is not ours
+-                const __m256i l = _mm256_and_si256(v[i], w0_mask);
+-                const __m256i s0 = spsc_compose<F, 0>(l, half, tail, dst + kSpscRecBytes * 2 * i);
+-                back = _mm256_or_si256(back, _mm256_cmpgt_epi64(prev, s0));
++                const simde__m256i l = simde_mm256_and_si256(v[i], w0_mask);
++                const simde__m256i s0 = spsc_compose<F, 0>(l, half, tail, dst + kSpscRecBytes * 2 * i);
++                back = simde_mm256_or_si256(back, simde_mm256_cmpgt_epi64(prev, s0));
+                 prev = s0;
+                 if constexpr (F.has_dur_hi()) {
+-                    wrap_hit = _mm256_or_si256(wrap_hit, _mm256_cmpeq_epi32(s0, ones));
++                    wrap_hit = simde_mm256_or_si256(wrap_hit, simde_mm256_cmpeq_epi32(s0, ones));
+                 }
+-                stall_hit = _mm256_or_si256(stall_hit, _mm256_and_si256(_mm256_cmpeq_epi32(l, stall), lane_0));
++                stall_hit =
++                    simde_mm256_or_si256(stall_hit, simde_mm256_and_si256(simde_mm256_cmpeq_epi32(l, stall), lane_0));
+             }
+         }
+         total += n;
+@@ -612,11 +619,11 @@
+     if (total != 0) {
+         out.ts_last = spsc_ts_at<F>(p0, total - 1u, th_hi);
+     }
+-    out.regress = _mm256_testz_si256(back, lane_0) ? 0u : 1u;
++    out.regress = simde_mm256_testz_si256(back, lane_0) ? 0u : 1u;
+     if constexpr (F.has_dur_hi()) {
+-        out.wrapped = _mm256_testz_si256(wrap_hit, lane_3) ? 0u : 1u;
++        out.wrapped = simde_mm256_testz_si256(wrap_hit, lane_3) ? 0u : 1u;
+     }
+-    if (__builtin_expect(!_mm256_testz_si256(stall_hit, lanes_w0), 0)) {
++    if (__builtin_expect(!simde_mm256_testz_si256(stall_hit, lanes_w0), 0)) {
+         for (uint32_t k = 0; k < total; k++) {
+             out.stalls += (p0[W * k] & 0x07FFFFFFu) == kSpscStallZoneId ? 1u : 0u;
+         }
+@@ -638,49 +645,51 @@
+     constexpr bool kDelta = F.delta16;
+     static_assert(kDelta ? F.kind == Kind::Zone : (F.kind == Kind::Point && F.ts_lo == 1));
+     SpscBlockResult out{0, 0, 0, 0, 0};
+-    const __m256i type_mask = spsc_qw_type_mask();
+-    const __m256i ftype = spsc_qw_type(F.type);
+-    const __m256i z = _mm256_setzero_si256();
+-    const __m256i id_mask = _mm256_set1_epi64x(0x07FFFFFF);
+-    const __m256i dur_mask = _mm256_set1_epi64x(0xFFFF);
+-    const __m256i mv = c.mv, coords = c.coords_v;
+-    const __m128i tail = c.tail;
++    const simde__m256i type_mask = spsc_qw_type_mask();
++    const simde__m256i ftype = spsc_qw_type(F.type);
++    const simde__m256i z = simde_mm256_setzero_si256();
++    const simde__m256i id_mask = simde_mm256_set1_epi64x(0x07FFFFFF);
++    const simde__m256i dur_mask = simde_mm256_set1_epi64x(0xFFFF);
++    const simde__m256i mv = c.mv, coords = c.coords_v;
++    const simde__m128i tail = c.tail;
+     // The cursor rides as a broadcast vector: the next block's starts need it as one, and the block total is already
+     // a broadcast lane of the carry tree.
+-    __m256i cv = _mm256_set1_epi64x(static_cast<long long>(cursor));
+-    __m256i carry = z, back = z;
++    simde__m256i cv = simde_mm256_set1_epi64x(static_cast<long long>(cursor));
++    simde__m256i carry = z, back = z;
+     uint32_t total = 0;
+     while (max_recs != 0 && readable >= 2u) {
+-        __m256i v[4];
++        simde__m256i v[4];
+         if (readable >= 32u) {
+             for (int i = 0; i < 4; i++) {
+-                v[i] = _mm256_loadu_si256(reinterpret_cast<const __m256i*>(p + 8 * i));
++                v[i] = simde_mm256_loadu_si256(reinterpret_cast<const simde__m256i*>(p + 8 * i));
+             }
+         } else {
+             // Whole records only: a trailing odd word is never F, so its lane reads as zero and ends the scan.
+             const int recs = static_cast<int>(readable / 2u);
+             for (int i = 0; i < 4; i++) {
+-                const __m256i m = _mm256_cmpgt_epi64(_mm256_set1_epi64x(recs - 4 * i), _mm256_setr_epi64x(0, 1, 2, 3));
+-                v[i] = _mm256_maskload_epi64(reinterpret_cast<const long long*>(p + 8 * i), m);
++                const simde__m256i m =
++                    simde_mm256_cmpgt_epi64(simde_mm256_set1_epi64x(recs - 4 * i), simde_mm256_setr_epi64x(0, 1, 2, 3));
++                v[i] = simde_mm256_maskload_epi64(reinterpret_cast<const int64_t*>(p + 8 * i), m);
+             }
+         }
+         if constexpr (kDelta) {
+             // Both lines of the block four blocks ahead: the hardware prefetcher does not run far enough into
+             // DMA-landed memory (-6%); farther ahead evicts before use once the sink's output stream shares L1, and
+             // one line per block leaves every other line to the hardware.
+-            _mm_prefetch(reinterpret_cast<const char*>(p + 128), _MM_HINT_T0);
+-            _mm_prefetch(reinterpret_cast<const char*>(p + 144), _MM_HINT_T0);
++            simde_mm_prefetch(reinterpret_cast<const char*>(p + 128), SIMDE_MM_HINT_T0);
++            simde_mm_prefetch(reinterpret_cast<const char*>(p + 144), SIMDE_MM_HINT_T0);
+         }
+         uint32_t n = 0;
+-        for (int i = 0; i < 4; i++) {
+-            const __m256i cm = _mm256_cmpeq_epi64(_mm256_and_si256(v[i], type_mask), ftype);
++        for (const auto& value : v) {
++            const simde__m256i cm = simde_mm256_cmpeq_epi64(simde_mm256_and_si256(value, type_mask), ftype);
+             if constexpr (!kDelta) {
+                 // Timestamps as zero-extended qwords against the record before (`carry`: the previous load's
+                 // last); only F lanes count.
+-                const __m256i ts = _mm256_srli_epi64(v[i], 32);
+-                const __m256i before = _mm256_blend_epi32(_mm256_permute4x64_epi64(ts, 0x90), carry, 0x03);
+-                back = _mm256_or_si256(back, _mm256_and_si256(_mm256_cmpgt_epi64(before, ts), cm));
+-                carry = _mm256_permute4x64_epi64(ts, 0xFF);
++                const simde__m256i ts = simde_mm256_srli_epi64(value, 32);
++                const simde__m256i before =
++                    simde_mm256_blend_epi32(simde_mm256_permute4x64_epi64(ts, 0x90), carry, 0x03);
++                back = simde_mm256_or_si256(back, simde_mm256_and_si256(simde_mm256_cmpgt_epi64(before, ts), cm));
++                carry = simde_mm256_permute4x64_epi64(ts, 0xFF);
+             }
+             const uint32_t k = spsc_quad_count(cm);
+             n += k;
+@@ -688,37 +697,36 @@
+                 break;
+             }
+         }
+-        if (n > max_recs) {
+-            n = max_recs;
+-        }
++        n = std::min(n, max_recs);
+         if (n == 0) {
+             break;
+         }
+         // Inclusive prefix of the end deltas (each qword's top 16 bits) in record order: the four quads' in-lane
+         // prefixes are independent and their totals carry as a tree, so no dependency chain spans the block.
+-        __m256i pfx[4];
++        simde__m256i pfx[4];
+         if constexpr (kDelta) {
+             for (int i = 0; i < 4; i++) {
+-                __m256i d = _mm256_srli_epi64(v[i], 48);
+-                d = _mm256_add_epi64(d, _mm256_slli_si256(d, 8));
+-                pfx[i] = _mm256_add_epi64(d, _mm256_blend_epi32(_mm256_permute4x64_epi64(d, 0x55), z, 0x0F));
+-            }
+-            const __m256i c1 = _mm256_permute4x64_epi64(pfx[0], 0xFF);
+-            const __m256i c2 = _mm256_add_epi64(c1, _mm256_permute4x64_epi64(pfx[1], 0xFF));
+-            const __m256i c3 = _mm256_add_epi64(c2, _mm256_permute4x64_epi64(pfx[2], 0xFF));
+-            pfx[1] = _mm256_add_epi64(pfx[1], c1);
+-            pfx[2] = _mm256_add_epi64(pfx[2], c2);
+-            pfx[3] = _mm256_add_epi64(pfx[3], c3);
++                simde__m256i d = simde_mm256_srli_epi64(v[i], 48);
++                d = simde_mm256_add_epi64(d, simde_mm256_slli_si256(d, 8));
++                pfx[i] =
++                    simde_mm256_add_epi64(d, simde_mm256_blend_epi32(simde_mm256_permute4x64_epi64(d, 0x55), z, 0x0F));
++            }
++            const simde__m256i c1 = simde_mm256_permute4x64_epi64(pfx[0], 0xFF);
++            const simde__m256i c2 = simde_mm256_add_epi64(c1, simde_mm256_permute4x64_epi64(pfx[1], 0xFF));
++            const simde__m256i c3 = simde_mm256_add_epi64(c2, simde_mm256_permute4x64_epi64(pfx[2], 0xFF));
++            pfx[1] = simde_mm256_add_epi64(pfx[1], c1);
++            pfx[2] = simde_mm256_add_epi64(pfx[2], c2);
++            pfx[3] = simde_mm256_add_epi64(pfx[3], c3);
+         }
+         for (uint32_t i = 0; i < 4 && 4 * i < n; i++) {
+             if constexpr (kDelta) {
+-                const __m256i d64 = _mm256_and_si256(_mm256_srli_epi64(v[i], 32), dur_mask);
+-                const __m256i s64 = _mm256_sub_epi64(_mm256_add_epi64(cv, pfx[i]), d64);
+-                const __m256i m64 = _mm256_or_si256(_mm256_and_si256(v[i], id_mask), mv);
++                const simde__m256i d64 = simde_mm256_and_si256(simde_mm256_srli_epi64(v[i], 32), dur_mask);
++                const simde__m256i s64 = simde_mm256_sub_epi64(simde_mm256_add_epi64(cv, pfx[i]), d64);
++                const simde__m256i m64 = simde_mm256_or_si256(simde_mm256_and_si256(v[i], id_mask), mv);
+                 spsc_store_quad(dst + 4 * kSpscRecBytes * i, s64, d64, m64, coords, tail);
+             } else {
+-                const __m256i ts64 = _mm256_or_si256(_mm256_srli_epi64(v[i], 32), c.tv);
+-                const __m256i m64 = _mm256_or_si256(_mm256_and_si256(v[i], id_mask), mv);
++                const simde__m256i ts64 = simde_mm256_or_si256(simde_mm256_srli_epi64(v[i], 32), c.tv);
++                const simde__m256i m64 = simde_mm256_or_si256(simde_mm256_and_si256(v[i], id_mask), mv);
+                 spsc_store_quad(dst + 4 * kSpscRecBytes * i, ts64, z, m64, coords, tail);
+             }
+         }
+@@ -730,16 +738,17 @@
+                 // to hot stack.
+                 alignas(32) uint64_t arr[16];
+                 for (int i = 0; i < 4; i++) {
+-                    _mm256_store_si256(reinterpret_cast<__m256i*>(arr + 4 * i), pfx[i]);
++                    simde_mm256_store_si256(reinterpret_cast<simde__m256i*>(arr + 4 * i), pfx[i]);
+                 }
+-                out.ts_last = static_cast<uint64_t>(_mm_cvtsi128_si64(_mm256_castsi256_si128(cv))) + arr[n - 1];
++                out.ts_last =
++                    static_cast<uint64_t>(simde_mm_cvtsi128_si64(simde_mm256_castsi256_si128(cv))) + arr[n - 1];
+                 out.n = total;
+                 return out;  // the block ended on a non-F word or the emit budget
+             }
+-            cv = _mm256_add_epi64(cv, _mm256_permute4x64_epi64(pfx[3], 0xFF));
++            cv = simde_mm256_add_epi64(cv, simde_mm256_permute4x64_epi64(pfx[3], 0xFF));
+         } else {
+             // The carry for the next block is this block's last record, which the load loop may have run past.
+-            carry = _mm256_set1_epi64x(static_cast<long long>(p[2u * n - 1u]));
++            carry = simde_mm256_set1_epi64x(static_cast<long long>(p[2u * n - 1u]));
+             out.ts_last = c.th_hi | p[2u * n - 1u];
+             if (n < 16u) {
+                 break;
+@@ -752,10 +761,10 @@
+     out.n = total;
+     if constexpr (kDelta) {
+         if (total != 0) {
+-            out.ts_last = static_cast<uint64_t>(_mm_cvtsi128_si64(_mm256_castsi256_si128(cv)));
++            out.ts_last = static_cast<uint64_t>(simde_mm_cvtsi128_si64(simde_mm256_castsi256_si128(cv)));
+         }
+     } else {
+-        out.regress = _mm256_testz_si256(back, back) ? 0u : 1u;
++        out.regress = simde_mm256_testz_si256(back, back) ? 0u : 1u;
+     }
+     return out;
+ }
+@@ -783,37 +792,38 @@
+     constexpr int kPayload = kSpscDataFormat.words;
+     const uint32_t elems = (n + 1u) >> 1;
+     uint64_t* const pay = reinterpret_cast<uint64_t*>(dst + kSpscRecBytes);
+-    const __m256i lane_idx = spsc_lane_idx();
++    const simde__m256i lane_idx = spsc_lane_idx();
+     // The head and payload words 0-4 of the packet, the payload lanes zeroed past the count and past readable.
+     const uint32_t words = std::min(readable, static_cast<uint32_t>(kPayload) + n);
+-    const __m256i l = _mm256_maskload_epi32(
+-        reinterpret_cast<const int*>(p), _mm256_cmpgt_epi32(_mm256_set1_epi32(static_cast<int>(words)), lane_idx));
+-    const __m256i head = _mm256_blend_epi32(
+-        _mm256_blend_epi32(
+-            _mm256_permutevar8x32_epi32(
+-                _mm256_and_si256(l, _mm256_setr_epi32(0x07FFFFFF, -1, -1, -1, -1, -1, -1, -1)),
+-                _mm256_setr_epi32(kTs, 0, 0, 0, 0, 0, 0, 0)),
++    const simde__m256i l = simde_mm256_maskload_epi32(
++        reinterpret_cast<const int*>(p),
++        simde_mm256_cmpgt_epi32(simde_mm256_set1_epi32(static_cast<int>(words)), lane_idx));
++    const simde__m256i head = simde_mm256_blend_epi32(
++        simde_mm256_blend_epi32(
++            simde_mm256_permutevar8x32_epi32(
++                simde_mm256_and_si256(l, simde_mm256_setr_epi32(0x07FFFFFF, -1, -1, -1, -1, -1, -1, -1)),
++                simde_mm256_setr_epi32(kTs, 0, 0, 0, 0, 0, 0, 0)),
+             c.point_half,
+             0xEE),
+-        _mm256_set1_epi64x(static_cast<long long>(elems)),
++        simde_mm256_set1_epi64x(static_cast<long long>(elems)),
+         0x0C);
+-    _mm256_storeu_si256(reinterpret_cast<__m256i*>(dst), head);
+-    _mm_storeu_si128(reinterpret_cast<__m128i*>(dst + 32), c.tail);
++    simde_mm256_storeu_si256(reinterpret_cast<simde__m256i*>(dst), head);
++    simde_mm_storeu_si128(reinterpret_cast<simde__m128i*>(dst + 32), c.tail);
+     // Elements 0-1 from the packet's first four payload words, high word first.
+-    _mm256_storeu_si256(
+-        reinterpret_cast<__m256i*>(pay),
+-        _mm256_permutevar8x32_epi32(
+-            l, _mm256_setr_epi32(kPayload + 1, kPayload, kPayload + 3, kPayload + 2, 0, 0, 0, 0)));
++    simde_mm256_storeu_si256(
++        reinterpret_cast<simde__m256i*>(pay),
++        simde_mm256_permutevar8x32_epi32(
++            l, simde_mm256_setr_epi32(kPayload + 1, kPayload, kPayload + 3, kPayload + 2, 0, 0, 0, 0)));
+     if (__builtin_expect(n > 4u, 0)) {
+         const uint32_t pw = readable > static_cast<uint32_t>(kPayload) ? std::min(readable - kPayload, n) : 0u;
+         for (uint32_t k = 4; k < n; k += 8) {
+             const uint32_t left = std::min(n - k, pw > k ? pw - k : 0u);
+-            const __m256i pl = _mm256_maskload_epi32(
++            const simde__m256i pl = simde_mm256_maskload_epi32(
+                 reinterpret_cast<const int*>(p + kPayload + k),
+-                _mm256_cmpgt_epi32(_mm256_set1_epi32(static_cast<int>(left)), lane_idx));
+-            _mm256_storeu_si256(
+-                reinterpret_cast<__m256i*>(pay + k / 2),
+-                _mm256_permutevar8x32_epi32(pl, _mm256_setr_epi32(1, 0, 3, 2, 5, 4, 7, 6)));
++                simde_mm256_cmpgt_epi32(simde_mm256_set1_epi32(static_cast<int>(left)), lane_idx));
++            simde_mm256_storeu_si256(
++                reinterpret_cast<simde__m256i*>(pay + k / 2),
++                simde_mm256_permutevar8x32_epi32(pl, simde_mm256_setr_epi32(1, 0, 3, 2, 5, 4, 7, 6)));
+         }
+     }
+     return elems;
