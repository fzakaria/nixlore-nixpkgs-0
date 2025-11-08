From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] openshadinglanguage: rename from osl, migrate to pkgs/by-name
Date: Sat, 08 Nov 2025 15:33:23 +0000
Message-ID: <459786.patch.b6bab6e76443@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/b6bab6e76443e50ccd497635451ac0c416cb741a
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation’s `name` attr is already openshadinglanguage, and that is
what it is referred to as upstream.

Remove unneeded `libsForQt5`—not clear why this was here, this drv does
not use Qt.
---
 .../op/openshadinglanguage/package.nix        | 94 +++++++++++++++++++
 pkgs/development/compilers/osl/default.nix    | 94 -------------------
 .../python-modules/openusd/default.nix        |  6 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               | 12 +--
 5 files changed, 104 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/op/openshadinglanguage/package.nix
 delete mode 100644 pkgs/development/compilers/osl/default.nix

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
new file mode 100644
index 000000000000..5d1450f00102
--- /dev/null
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  clang,
+  libclang,
+  libxml2,
+  zlib,
+  openexr,
+  openimageio,
+  llvm,
+  boost,
+  flex,
+  bison,
+  partio,
+  pugixml,
+  robin-map,
+  util-linux,
+  python3,
+}:
+
+let
+  boost_static = boost.override { enableStatic = true; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openshadinglanguage";
+  version = "1.15.1.0";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenShadingLanguage";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+PNh4xFdH8onxK0OTnQHbdupTaB2hTgDumY0krJiWUE=";
+  };
+
+  cmakeFlags = [
+    "-DBoost_ROOT=${boost}"
+    "-DUSE_BOOST_WAVE=ON"
+    "-DENABLE_RTTI=ON"
+
+    # Build system implies llvm-config and llvm-as are in the same directory.
+    # Override defaults.
+    "-DLLVM_DIRECTORY=${llvm}"
+    "-DLLVM_CONFIG=${llvm.dev}/bin/llvm-config"
+    "-DLLVM_BC_GENERATOR=${clang}/bin/clang++"
+  ];
+
+  prePatch = ''
+    substituteInPlace src/cmake/modules/FindLLVM.cmake \
+      --replace-fail "NO_DEFAULT_PATH" ""
+  '';
+
+  preConfigure = ''
+    patchShebangs src/liboslexec/serialize-bc.bash
+  '';
+
+  nativeBuildInputs = [
+    bison
+    clang
+    cmake
+    flex
+  ];
+
+  buildInputs = [
+    boost_static
+    libclang
+    llvm
+    openexr
+    openimageio
+    partio
+    pugixml
+    python3.pkgs.pybind11
+    robin-map
+    util-linux # needed just for hexdump
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libxml2
+  ];
+
+  postFixup = ''
+    substituteInPlace "$out"/lib/pkgconfig/*.pc \
+      --replace '=''${exec_prefix}//' '=/'
+  '';
+
+  meta = {
+    description = "Advanced shading language for production GI renderers";
+    homepage = "https://opensource.imageworks.com/osl.html";
+    maintainers = with lib.maintainers; [ hodapp ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
deleted file mode 100644
index 5d1450f00102..000000000000
--- a/pkgs/development/compilers/osl/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  clang,
-  libclang,
-  libxml2,
-  zlib,
-  openexr,
-  openimageio,
-  llvm,
-  boost,
-  flex,
-  bison,
-  partio,
-  pugixml,
-  robin-map,
-  util-linux,
-  python3,
-}:
-
-let
-  boost_static = boost.override { enableStatic = true; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openshadinglanguage";
-  version = "1.15.1.0";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "OpenShadingLanguage";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-+PNh4xFdH8onxK0OTnQHbdupTaB2hTgDumY0krJiWUE=";
-  };
-
-  cmakeFlags = [
-    "-DBoost_ROOT=${boost}"
-    "-DUSE_BOOST_WAVE=ON"
-    "-DENABLE_RTTI=ON"
-
-    # Build system implies llvm-config and llvm-as are in the same directory.
-    # Override defaults.
-    "-DLLVM_DIRECTORY=${llvm}"
-    "-DLLVM_CONFIG=${llvm.dev}/bin/llvm-config"
-    "-DLLVM_BC_GENERATOR=${clang}/bin/clang++"
-  ];
-
-  prePatch = ''
-    substituteInPlace src/cmake/modules/FindLLVM.cmake \
-      --replace-fail "NO_DEFAULT_PATH" ""
-  '';
-
-  preConfigure = ''
-    patchShebangs src/liboslexec/serialize-bc.bash
-  '';
-
-  nativeBuildInputs = [
-    bison
-    clang
-    cmake
-    flex
-  ];
-
-  buildInputs = [
-    boost_static
-    libclang
-    llvm
-    openexr
-    openimageio
-    partio
-    pugixml
-    python3.pkgs.pybind11
-    robin-map
-    util-linux # needed just for hexdump
-    zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libxml2
-  ];
-
-  postFixup = ''
-    substituteInPlace "$out"/lib/pkgconfig/*.pc \
-      --replace '=''${exec_prefix}//' '=/'
-  '';
-
-  meta = {
-    description = "Advanced shading language for production GI renderers";
-    homepage = "https://opensource.imageworks.com/osl.html";
-    maintainers = with lib.maintainers; [ hodapp ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 301ad84fa7d2..f7021bb56f1c 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -24,8 +24,8 @@
   numpy,
   opencolorio,
   openimageio,
+  openshadinglanguage,
   opensubdiv,
-  osl,
   ptex,
   pyopengl,
   pyqt6,
@@ -79,7 +79,7 @@ buildPythonPackage rec {
     })
   ];
 
-  env.OSL_LOCATION = "${osl}";
+  env.OSL_LOCATION = "${openshadinglanguage}";
 
   cmakeFlags = [
     "-DPXR_BUILD_ALEMBIC_PLUGIN=ON"
@@ -131,7 +131,7 @@ buildPythonPackage rec {
     libx11
     libxt
   ]
-  ++ lib.optionals withOsl [ osl ]
+  ++ lib.optionals withOsl [ openshadinglanguage ]
   ++ lib.optionals withUsdView [ qt6.qtbase ]
   ++ lib.optionals (withUsdView && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..d82a56fce331 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1425,6 +1425,7 @@ mapAliases {
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
   OSCAR = throw "'OSCAR' has been renamed to/replaced by 'oscar'"; # Converted to throw 2025-10-27
+  osl = openshadinglanguage; # Added 2026-01-04
   osm2xmap = throw "osm2xmap has been removed, as it is unmaintained upstream and depended on old dependencies with broken builds"; # Added 2025-09-16
   ossec-agent = throw "'ossec-agent' has been removed due to lack of maintenance"; # Added 2025-11-08
   ossec-server = throw "'ossec-server' has been removed due to lack of maintenance"; # Added 2025-11-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c84933191769..c70dabeab4db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3216,6 +3216,12 @@ with pkgs;
 
   update-systemd-resolved = callPackage ../tools/networking/openvpn/update-systemd-resolved.nix { };
 
+  openshadinglanguage = callPackage ../by-name/op/openshadinglanguage/package.nix {
+    libclang = llvmPackages_19.libclang;
+    clang = clang_19;
+    llvm = llvm_19;
+  };
+
   opentelemetry-collector = opentelemetry-collector-releases.otelcol;
   opentelemetry-collector-builder = callPackage ../tools/misc/opentelemetry-collector/builder.nix { };
   opentelemetry-collector-contrib = opentelemetry-collector-releases.otelcol-contrib;
@@ -3232,12 +3238,6 @@ with pkgs;
   opl3bankeditor = libsForQt5.callPackage ../tools/audio/opl3bankeditor { };
   opn2bankeditor = libsForQt5.callPackage ../tools/audio/opl3bankeditor/opn2bankeditor.nix { };
 
-  osl = libsForQt5.callPackage ../development/compilers/osl {
-    libclang = llvmPackages_19.libclang;
-    clang = clang_19;
-    llvm = llvm_19;
-  };
-
   p4c = callPackage ../development/compilers/p4c {
     protobuf = protobuf_21;
   };
