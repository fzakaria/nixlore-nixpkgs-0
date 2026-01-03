From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencolorio_1: drop
Date: Sat, 03 Jan 2026 18:14:36 +0000
Message-ID: <476667.patch.7e4ffa81b3c8@nixpkgs.nixlore.dev>
In-Reply-To: <476667@nixpkgs.nixlore.dev>
References: <476667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476667/commits/7e4ffa81b3c8cb7276560f67c5dcde0a9989c49e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/opencolorio/1.x.nix | 83 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 1 insertion(+), 84 deletions(-)
 delete mode 100644 pkgs/development/libraries/opencolorio/1.x.nix

diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
deleted file mode 100644
index 4dc42994f6b7..000000000000
--- a/pkgs/development/libraries/opencolorio/1.x.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  gitMinimal,
-  pkg-config,
-  lcms2,
-  tinyxml,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAtts: {
-  pname = "opencolorio";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "imageworks";
-    repo = "OpenColorIO";
-    tag = "v${finalAtts.version}";
-    hash = "sha256-S6N0WK0CQ1wOL77viA6vBNkkW7xLPUClu5+FoljfWYs=";
-  };
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-  ];
-
-  # TODO: Investigate whether git can be dropped: It's only used to apply patches
-  nativeBuildInputs = [
-    cmake
-    gitMinimal
-    pkg-config
-  ];
-
-  buildInputs = [
-    lcms2
-    tinyxml
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin boost;
-
-  postPatch = ''
-    substituteInPlace src/core/CMakeLists.txt --replace "-Werror" ""
-    substituteInPlace src/pyglue/CMakeLists.txt --replace "-Werror" ""
-  '';
-
-  cmakeFlags = [
-    "-DUSE_EXTERNAL_LCMS=ON"
-    "-DUSE_EXTERNAL_TINYXML=ON"
-    # External yaml-cpp 0.6.* not compatible: https://github.com/imageworks/OpenColorIO/issues/517
-    "-DUSE_EXTERNAL_YAML=OFF"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DOCIO_USE_BOOST_PTR=ON"
-  ++ lib.optional (!stdenv.hostPlatform.isx86) "-DOCIO_USE_SSE=OFF"
-  ++ lib.optional (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "-DCMAKE_OSX_ARCHITECTURES=arm64";
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    # yaml-cpp uses std::auto_ptr and std::binary_function which has
-    # been disabled in clang with libcxx. These flags re-enables these
-    # features
-    NIX_CXXSTDLIB_COMPILE = "-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR=1 -D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY_FUNCTION=1";
-  };
-
-  postInstall = ''
-    moveToOutput bin "$bin"
-    moveToOutput cmake "$dev"
-    mv $out/OpenColorIOConfig.cmake $dev/cmake/
-
-    substituteInPlace "$dev/cmake/OpenColorIO-release.cmake" \
-      --replace "$out/bin" "$bin/bin"
-  '';
-
-  meta = {
-    homepage = "https://opencolorio.org";
-    description = "Color management framework for visual effects and animation";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ yzx9 ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 274d6d29b018..5942875ddb87 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1241,6 +1241,7 @@ mapAliases {
   openbabel3 = openbabel; # Added 2025-09-17
   openbsdCross = throw "'openbsdCross' has been renamed to/replaced by 'openbsd'"; # Converted to throw 2025-10-27
   opencl-clang = throw "opencl-clang has been integrated into intel-graphics-compiler"; # Added 2025-09-10
+  opencolorio_1 = throw "'opencolorio_1' has been removed. Use opencolorio instead"; # Added 2026-01-03
   openconnect_gnutls = throw "'openconnect_gnutls' has been renamed to/replaced by 'openconnect'"; # Converted to throw 2025-10-27
   openexr_3 = throw "'openexr_3' has been renamed to/replaced by 'openexr'"; # Converted to throw 2025-10-27
   openhmd = throw "'openhmd' has been removed due to being unmaintained upstream"; # Added 2025-11-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e641a167e423..0ca6b53f2d61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7884,7 +7884,6 @@ with pkgs;
   openexr_2 = callPackage ../development/libraries/openexr/2.nix { };
 
   opencolorio = callPackage ../development/libraries/opencolorio { };
-  opencolorio_1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
 
   openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
