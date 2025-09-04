From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop
Date: Thu, 04 Sep 2025 23:19:17 +0000
Message-ID: <440272.patch.9dbc1ae3715e@nixpkgs.nixlore.dev>
In-Reply-To: <440272@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272/commits/9dbc1ae3715eb148c4cb7177df92ad2f0085a2dd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [the upstream issue], Intel only added support for LLVM 16 this
January, and had not even moved their production builds to LLVM 15 at
that point. LLVM 20 was out by then, LLVM 16 was almost 2 years old,
and LLVM 15 was almost 3½ years old. That’s not a sustainable pace
of development given LLVM’s support windows; even the latest Debian
stable release only ships LLVM ≥ 17.

[the upstream issue]: <https://github.com/intel/intel-graphics-compiler/issues/289>

A comment from July 2024 says:

> We are committed to bringing IGC to latest LLVM versions, and we are
> implementing a much more robust LLVM upgrade processes to accelerate
> new versions integration. Until new processes are in place, we are
> also working on LLVM 16 build compatibility in parallel.
> We are expecting IGC to be LLVM 16 compatible mid-August, according
> to experience from previous versions. Also as in previous efforts,
> we will follow this with fixes to functional/performance quality
> of the compiler which should happen much faster given new processes.

Sadly, the quoted deadline for LLVM 16 ended up slipping by half a
year, and they only switched their production builds to LLVM 15 in
April. Their claimed LLVM 16 support also depends on [reverting an
upstream commit] relating to the opaque pointers transition.

[reverting an upstream commit]: <https://github.com/intel/intel-graphics-compiler/blob/c1d34755f1864409fa1f985aee6a741f9053e152/external/llvm/releases/16.0.0/patches_external/Reapply_hasSetOpaquePointersValue.patch>

Hopefully, their stated commitment means this will improve at some
point and they’ll keep up with the LLVMs we ship. For now, I think
dropping is more friendly to users than marking the packages broken,
as it means we can point them to Mesa’s Rusticl implementation as
an alternative. The legacy version will presumably never get LLVM
updates, anyway.
---
 .../intel-compute-runtime-legacy1/package.nix |  91 ---------------
 .../in/intel-compute-runtime/package.nix      |  87 --------------
 pkgs/by-name/in/intel-gmmlib/package.nix      |   3 +-
 .../in/intel-graphics-compiler/package.nix    | 110 ------------------
 pkgs/by-name/le/level-zero/package.nix        |   3 +-
 pkgs/development/libraries/libva/default.nix  |   2 -
 pkgs/top-level/aliases.nix                    |   3 +
 7 files changed, 5 insertions(+), 294 deletions(-)
 delete mode 100644 pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
 delete mode 100644 pkgs/by-name/in/intel-compute-runtime/package.nix
 delete mode 100644 pkgs/by-name/in/intel-graphics-compiler/package.nix

diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
deleted file mode 100644
index 0b9069dd744e..000000000000
--- a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  intel-gmmlib,
-  intel-graphics-compiler,
-  level-zero,
-  libva,
-  gitUpdater,
-}:
-
-let
-  inherit (lib) cmakeBool;
-in
-stdenv.mkDerivation rec {
-  # https://github.com/intel/compute-runtime/blob/master/LEGACY_PLATFORMS.md
-  pname = "intel-compute-runtime-legacy1";
-  version = "24.35.30872.32"; # 24.35.30872.x is the last series to support Gen8, Gen9 and Gen11 GPU support
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "compute-runtime";
-    rev = version;
-    hash = "sha256-POImMopbrhVXuSx2MQ9mwPNKQx7BljyikKhu6M4hZME=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    intel-gmmlib
-    intel-graphics-compiler
-    libva
-    level-zero
-  ];
-
-  cmakeFlags = [
-    "-DSKIP_UNIT_TESTS=1"
-    "-DIGC_DIR=${intel-graphics-compiler}"
-    "-DOCL_ICD_VENDORDIR=${placeholder "out"}/etc/OpenCL/vendors"
-    # The install script assumes this path is relative to CMAKE_INSTALL_PREFIX
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    (cmakeBool "NEO_LEGACY_PLATFORMS_SUPPORT" true)
-  ];
-
-  outputs = [
-    "out"
-    "drivers"
-  ];
-
-  # causes redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
-
-  postInstall = ''
-    # Avoid clash with intel-ocl
-    mv $out/etc/OpenCL/vendors/intel.icd $out/etc/OpenCL/vendors/intel-neo.icd
-
-    mkdir -p $drivers/lib
-    mv -t $drivers/lib $out/lib/libze_intel*
-  '';
-
-  postFixup = ''
-    patchelf --set-rpath ${
-      lib.makeLibraryPath [
-        intel-gmmlib
-        intel-graphics-compiler
-        libva
-        stdenv.cc.cc
-      ]
-    } \
-      $out/lib/intel-opencl/libigdrcl.so
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "24.35.30872.";
-  };
-
-  meta = {
-    description = "Intel Graphics Compute Runtime oneAPI Level Zero and OpenCL with support for Gen8, Gen9 and Gen11 GPUs";
-    mainProgram = "ocloc";
-    homepage = "https://github.com/intel/compute-runtime";
-    changelog = "https://github.com/intel/compute-runtime/releases/tag/${version}";
-    license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ fleaz ];
-  };
-}
diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
deleted file mode 100644
index d2522b3fc585..000000000000
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  intel-gmmlib,
-  intel-graphics-compiler,
-  level-zero,
-  libva,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "intel-compute-runtime";
-  version = "25.31.34666.3";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "compute-runtime";
-    tag = version;
-    hash = "sha256-eijW4VYKUbiC7izaocadIxFvdZ3neaM3dewPnQDCLYc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    intel-gmmlib
-    intel-graphics-compiler
-    libva
-    level-zero
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "SKIP_UNIT_TESTS" true)
-    (lib.cmakeFeature "IGC_DIR" (builtins.toString intel-graphics-compiler))
-    (lib.cmakeFeature "OCL_ICD_VENDORDIR" "${placeholder "out"}/etc/OpenCL/vendors")
-    # The install script assumes this path is relative to CMAKE_INSTALL_PREFIX
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-    # disable spectre mitigations (already mitigated in the kernel)
-    # https://bugs.launchpad.net/ubuntu/+source/intel-compute-runtime/+bug/2110131
-    (lib.cmakeBool "NEO_DISABLE_MITIGATIONS" true)
-  ];
-
-  outputs = [
-    "out"
-    "drivers"
-  ];
-
-  # causes redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
-
-  postInstall = ''
-    # Avoid clash with intel-ocl
-    mv $out/etc/OpenCL/vendors/intel.icd $out/etc/OpenCL/vendors/intel-neo.icd
-
-    mkdir -p $drivers/lib
-    mv -t $drivers/lib $out/lib/libze_intel*
-  '';
-
-  postFixup = ''
-    patchelf --set-rpath ${
-      lib.makeLibraryPath [
-        intel-gmmlib
-        intel-graphics-compiler
-        libva
-        stdenv.cc.cc
-      ]
-    } \
-      $out/lib/intel-opencl/libigdrcl.so
-  '';
-
-  meta = {
-    description = "Intel Graphics Compute Runtime oneAPI Level Zero and OpenCL, supporting 12th Gen and newer";
-    mainProgram = "ocloc";
-    homepage = "https://github.com/intel/compute-runtime";
-    changelog = "https://github.com/intel/compute-runtime/releases/tag/${version}";
-    license = lib.licenses.mit;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/by-name/in/intel-gmmlib/package.nix b/pkgs/by-name/in/intel-gmmlib/package.nix
index 62006fbb8687..f84ff0748611 100644
--- a/pkgs/by-name/in/intel-gmmlib/package.nix
+++ b/pkgs/by-name/in/intel-gmmlib/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cmake,
   # for passthru.tests
-  intel-compute-runtime,
   intel-media-driver,
 }:
 
@@ -22,7 +21,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   passthru.tests = {
-    inherit intel-compute-runtime intel-media-driver;
+    inherit intel-media-driver;
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
deleted file mode 100644
index 00ff791d94ec..000000000000
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bash,
-  cmake,
-  runCommandLocal,
-  bison,
-  flex,
-  intel-compute-runtime,
-  llvmPackages_15,
-  opencl-clang,
-  python3,
-  spirv-tools,
-  spirv-headers,
-  spirv-llvm-translator,
-
-  buildWithPatches ? true,
-}:
-
-let
-  vc_intrinsics_src = fetchFromGitHub {
-    owner = "intel";
-    repo = "vc-intrinsics";
-    rev = "v0.23.1";
-    hash = "sha256-7coQegLcgIKiqnonZmgrKlw6FCB3ltSh6oMMvdopeQc=";
-  };
-
-  inherit (llvmPackages_15) lld llvm;
-  inherit (if buildWithPatches then opencl-clang else llvmPackages_15) clang libclang;
-  spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
-
-  # Handholding the braindead build script
-  # cmake requires an absolute path
-  prebuilds = runCommandLocal "igc-cclang-prebuilds" { } ''
-    mkdir $out
-    ln -s ${clang}/bin/clang $out/
-    ln -s ${opencl-clang}/lib/* $out/
-    ln -s ${lib.getLib libclang}/lib/clang/${lib.getVersion clang}/include/opencl-c.h $out/
-    ln -s ${lib.getLib libclang}/lib/clang/${lib.getVersion clang}/include/opencl-c-base.h $out/
-  '';
-in
-stdenv.mkDerivation rec {
-  pname = "intel-graphics-compiler";
-  version = "2.16.0";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "intel-graphics-compiler";
-    tag = "v${version}";
-    hash = "sha256-vtVktc77OT7OANVXnLvEQx+NEQBPrTE5FFynXhpsK7o=";
-  };
-
-  postPatch = ''
-    substituteInPlace IGC/AdaptorOCL/igc-opencl.pc.in \
-      --replace-fail '/@CMAKE_INSTALL_INCLUDEDIR@' "/include" \
-      --replace-fail '/@CMAKE_INSTALL_LIBDIR@' "/lib"
-
-    chmod +x IGC/Scripts/igc_create_linker_script.sh
-    patchShebangs --build IGC/Scripts/igc_create_linker_script.sh
-  '';
-
-  nativeBuildInputs = [
-    bash
-    bison
-    cmake
-    flex
-    (python3.withPackages (
-      ps: with ps; [
-        mako
-        pyyaml
-      ]
-    ))
-  ];
-
-  buildInputs = [
-    lld
-    llvm
-    spirv-headers
-    spirv-llvm-translator'
-    spirv-tools
-  ];
-
-  strictDeps = true;
-
-  # testing is done via intel-compute-runtime
-  doCheck = false;
-
-  cmakeFlags = [
-    "-DVC_INTRINSICS_SRC=${vc_intrinsics_src}"
-    "-DCCLANG_BUILD_PREBUILDS=ON"
-    "-DCCLANG_BUILD_PREBUILDS_DIR=${prebuilds}"
-    "-DIGC_OPTION__SPIRV_TOOLS_MODE=Prebuilds"
-    "-DIGC_OPTION__VC_INTRINSICS_MODE=Source"
-    "-Wno-dev"
-  ];
-
-  passthru.tests = {
-    inherit intel-compute-runtime;
-  };
-
-  meta = with lib; {
-    description = "LLVM-based compiler for OpenCL targeting Intel Gen graphics hardware";
-    homepage = "https://github.com/intel/intel-graphics-compiler";
-    changelog = "https://github.com/intel/intel-graphics-compiler/releases/tag/${src.rev}";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index 1637b1bd1d68..047f229b06be 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -3,7 +3,6 @@
   addDriverRunpath,
   cmake,
   fetchFromGitHub,
-  intel-compute-runtime,
   openvino,
   stdenv,
   nix-update-script,
@@ -31,7 +30,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     tests = {
-      inherit intel-compute-runtime openvino;
+      inherit openvino;
     };
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 38782260ed0a..88eeadf5c801 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -17,7 +17,6 @@
   libGL,
   mesa,
   # for passthru.tests
-  intel-compute-runtime,
   intel-media-driver,
   mpv,
   intel-vaapi-driver,
@@ -81,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     # other drivers depending on libva and selected application users.
     # Please get a confirmation from the maintainer before adding more applications.
     inherit
-      intel-compute-runtime
       intel-media-driver
       intel-vaapi-driver
       mpv
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 55181b688952..45a1d6d24f42 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1185,6 +1185,9 @@ mapAliases {
   inotifyTools = inotify-tools;
   insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
   inter-ui = throw "'inter-ui' has been renamed to/replaced by 'inter'"; # Converted to throw 2024-10-17
+  intel-compute-runtime = throw "intel-graphics-compiler has been removed, as it does not build with supported LLVM versions; consider using Mesa’s Rusticl implementation of OpenCL"; # Added 2025-08-22
+  intel-compute-runtime-legacy1 = throw "intel-graphics-compiler has been removed, as it does not build with supported LLVM versions; consider using Mesa’s Rusticl implementation of OpenCL"; # Added 2025-08-22
+  intel-graphics-compiler = throw "intel-graphics-compiler has been removed, as it does not build with supported LLVM versions; consider using Mesa’s Rusticl implementation of OpenCL"; # Added 2025-08-22
   ioccheck = throw "ioccheck was dropped since it was unmaintained."; # Added 2025-07-06
   ipfs = kubo; # Added 2022-09-27
   ipfs-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2022-09-27
