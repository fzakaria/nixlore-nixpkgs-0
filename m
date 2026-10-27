From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyperscan: deprecate and remove in favor of vectorscan
Date: Tue, 27 Oct 2026 12:10:17 +0000
Message-ID: <579636.patch.cd15df337365@nixpkgs.nixlore.dev>
In-Reply-To: <579636@nixpkgs.nixlore.dev>
References: <579636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579636/commits/cd15df337365ff3d28ae391c21c14b1b2ab592c0
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only python3Packages.hyperscan depend on it, and its broken due pcre2
migration. Hyperscan itself is not more opensource, and everyone should
use vectorscan instead.

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/hy/hyperscan/package.nix | 143 --------------------------
 1 file changed, 143 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyperscan/package.nix

diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
deleted file mode 100644
index 9d37e27254bf..000000000000
--- a/pkgs/by-name/hy/hyperscan/package.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ragel,
-  python3,
-  util-linux,
-  pkg-config,
-  boost,
-  pcre2,
-  withStatic ? false, # build only shared libs by default, build static+shared if true
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hyperscan";
-  version = "5.4.2";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "hyperscan";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-tzmVc6kJPzkFQLUM1MttQRLpgs0uckbV6rCxEZwk1yk=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  postPatch = ''
-    sed -i '/examples/d' CMakeLists.txt
-    substituteInPlace libhs.pc.in \
-      --replace-fail "libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@" "libdir=@CMAKE_INSTALL_LIBDIR@" \
-      --replace-fail "includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@" "includedir=@CMAKE_INSTALL_INCLUDEDIR@"
-
-    substituteInPlace cmake/pcre.cmake --replace-fail 'CHECK_C_SOURCE_COMPILES("#include <pcre.h.generic>
-        #if PCRE_MAJOR != ''${PCRE_REQUIRED_MAJOR_VERSION} || PCRE_MINOR < ''${PCRE_REQUIRED_MINOR_VERSION}
-        #error Incorrect pcre version
-        #endif
-        main() {}" CORRECT_PCRE_VERSION)' 'set(CORRECT_PCRE_VERSION TRUE)'
-  ''
-  # CMake 4 dropped support of versions lower than 3.5,
-  # versions lower than 3.10 are deprecated.
-  # https://github.com/NixOS/nixpkgs/issues/445447
-  + ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        "cmake_minimum_required (VERSION 2.8.11)" \
-        "cmake_minimum_required (VERSION 3.10)"
-  '';
-
-  buildInputs = [ boost ];
-  nativeBuildInputs = [
-    cmake
-    ragel
-    python3
-    util-linux
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_AVX512" true)
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    (lib.cmakeBool "FAT_RUNTIME" true)
-  ]
-  ++ lib.optionals withStatic [
-    (lib.cmakeBool "BUILD_STATIC_AND_SHARED" true)
-  ]
-  ++ lib.optionals (!withStatic) [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-  ];
-
-  # hyperscan CMake is completely broken for chimera builds when pcre is compiled
-  # the only option to make it build - building from source
-  # In case pcre is built from source, chimera build is turned on by default
-  # NOTE: chimera requires PCRE1 (>= 8.41), it is not compatible with pcre2.
-  preConfigure = lib.optionalString withStatic (
-    ''
-      mkdir -p pcre
-      tar xvf ${pcre2.src} --strip-components 1 -C pcre
-    ''
-    # - CMake 4 dropped support of versions lower than 3.5, versions lower than 3.10 are deprecated.
-    #   https://github.com/NixOS/nixpkgs/issues/445447
-    # - CMake Error at pcre/CMakeLists.txt:843 (GET_TARGET_PROPERTY):
-    #   The LOCATION property may not be read from target "pcretest".  Use the
-    #   target name directly with add_custom_command, or use the generator
-    #   expression $<TARGET_FILE>, as appropriate.
-    + ''
-      substituteInPlace pcre/CMakeLists.txt \
-        --replace-fail \
-          "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.5)" \
-          "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)" \
-        --replace-fail \
-          "CMAKE_POLICY(SET CMP0026 OLD)" \
-          "CMAKE_POLICY(SET CMP0026 NEW)" \
-        --replace-fail \
-          "GET_TARGET_PROPERTY(PCRETEST_EXE pcretest DEBUG_LOCATION)" \
-          "set(PCRETEST_EXE $<TARGET_FILE:pcretest>)"
-    ''
-  );
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
-    bin/unit-hyperscan
-    ${lib.optionalString withStatic "bin/unit-chimera"}
-
-    runHook postCheck
-  '';
-
-  meta = {
-    broken =
-      withStatic
-      # broken due to pcre v1 removal
-      || stdenv.hostPlatform.isStatic; # A minimum of SSSE3 compiler support is required
-    description = "High-performance multiple regex matching library";
-    longDescription = ''
-      Hyperscan is a high-performance multiple regex matching library.
-      It follows the regular expression syntax of the commonly-used
-      libpcre library, but is a standalone library with its own C API.
-
-      Hyperscan uses hybrid automata techniques to allow simultaneous
-      matching of large numbers (up to tens of thousands) of regular
-      expressions and for the matching of regular expressions across
-      streams of data.
-
-      Hyperscan is typically used in a DPI library stack.
-    '';
-
-    homepage = "https://www.hyperscan.io/";
-    maintainers = with lib.maintainers; [ avnik ];
-    platforms = [
-      "x86_64-linux"
-    ];
-    license = lib.licenses.bsd3;
-  };
-})
