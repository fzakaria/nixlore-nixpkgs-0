From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudatoolkit-legacy-runfile: drop
Date: Sat, 23 Aug 2025 10:13:35 +0000
Message-ID: <436150.patch.e71eace6bc32@nixpkgs.nixlore.dev>
In-Reply-To: <436150@nixpkgs.nixlore.dev>
References: <436150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436150/commits/e71eace6bc32b804f51d1b7e6f6331ca41147262
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |   2 +
 pkgs/development/cuda-modules/aliases.nix     |   6 +
 .../cuda-modules/cudatoolkit/default.nix      | 349 ------------------
 .../cuda-modules/cudatoolkit/releases.nix     |  72 ----
 pkgs/top-level/cuda-packages.nix              |   3 +-
 5 files changed, 9 insertions(+), 423 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cudatoolkit/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cudatoolkit/releases.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index e248ee6ec705..4d1065a1e84c 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -33,6 +33,8 @@
 
 - `kbd` package's `outputs` now include a `man` and `scripts` outputs. The `unicode_start` and `unicode_stop` Bash scripts are now part of the `scripts` output, allowing most usages of the `kbd` package to not pull in `bash`.
 
+- `cudaPackages.cudatoolkit-legacy-runfile` has been removed.
+
 - `conduwuit` was removed due to upstream ceasing development and deleting their repository. For existing data, a migration to `matrix-conduit`, `matrix-continuwuity` or `matrix-tuwunel` may be possible.
 
 - `gnome-keyring` no longer ships with an SSH agent anymore because it has been deprecated upstream. You should use `gcr_4` instead, which provides the same features. More information on why this was done can be found on [the relevant GCR upstream PR](https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/67).
diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
index 1c8e9c1d5fab..9f73d75d8d2d 100644
--- a/pkgs/development/cuda-modules/aliases.nix
+++ b/pkgs/development/cuda-modules/aliases.nix
@@ -19,4 +19,10 @@ builtins.mapAttrs mkRenamed {
     path = "cudaPackages.cudaMajorMinorVersion";
     package = final.cudaMajorMinorVersion;
   };
+
+  cudatoolkit-legacy-runfile = {
+    path = "cudaPackages.cudatoolkit";
+    package = final.cudatoolkit;
+  };
+
 }
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
deleted file mode 100644
index ddb34fb0459a..000000000000
--- a/pkgs/development/cuda-modules/cudatoolkit/default.nix
+++ /dev/null
@@ -1,349 +0,0 @@
-{
-  cudaMajorMinorVersion,
-  cudaAtLeast,
-  runPatches ? [ ],
-  autoPatchelfHook,
-  autoAddDriverRunpath,
-  addDriverRunpath,
-  alsa-lib,
-  curlMinimal,
-  expat,
-  fetchurl,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  glibc,
-  gst_all_1,
-  gtk2,
-  lib,
-  libxcrypt-legacy,
-  libxkbcommon,
-  libkrb5,
-  libxml2_13,
-  krb5,
-  makeWrapper,
-  markForCudatoolkitRootHook,
-  ncurses5,
-  ncurses6,
-  numactl,
-  nss,
-  patchelf,
-  perl,
-  python3, # FIXME: CUDAToolkit 10 may still need python27
-  python310,
-  python311,
-  python312,
-  pulseaudio,
-  setupCudaHook,
-  stdenv,
-  backendStdenv, # E.g. gcc11Stdenv, set in extension.nix
-  unixODBC,
-  wayland,
-  xorg,
-  zlib,
-  libtiff,
-  qt6Packages,
-  qt6,
-  rdma-core,
-  ucx,
-  rsync,
-  libglvnd,
-}:
-
-let
-  # Version info for the classic cudatoolkit packages that contain everything that is in redist.
-  releases = builtins.import ./releases.nix;
-  release = releases.${cudaMajorMinorVersion};
-in
-
-backendStdenv.mkDerivation {
-  pname = "cudatoolkit";
-  inherit (release) version;
-  inherit runPatches;
-
-  dontPatchELF = true;
-  dontStrip = true;
-
-  src = fetchurl { inherit (release) url sha256; };
-
-  outputs = [
-    "out"
-    "lib"
-    "doc"
-  ];
-
-  nativeBuildInputs = [
-    perl
-    makeWrapper
-    rsync
-    addDriverRunpath
-    autoPatchelfHook
-    autoAddDriverRunpath
-    markForCudatoolkitRootHook
-    qt6Packages.wrapQtAppsHook
-  ];
-  propagatedBuildInputs = [ setupCudaHook ];
-  buildInputs = [
-    # To get $GDK_PIXBUF_MODULE_FILE via setup-hook
-    gdk-pixbuf
-
-    # For autoPatchelf
-    ncurses5
-    expat
-    python3
-    zlib
-    glibc
-    xorg.libX11
-    xorg.libXext
-    xorg.libXrender
-    xorg.libXt
-    xorg.libXtst
-    xorg.libXi
-    xorg.libXext
-    xorg.libXdamage
-    xorg.libxcb
-    xorg.xcbutilimage
-    xorg.xcbutilrenderutil
-    xorg.xcbutilwm
-    xorg.xcbutilkeysyms
-    pulseaudio
-    libxkbcommon
-    libkrb5
-    krb5
-    gtk2
-    glib
-    fontconfig
-    freetype
-    numactl
-    nss
-    unixODBC
-    alsa-lib
-    wayland
-    libglvnd
-    (lib.getLib libtiff)
-    qt6Packages.qtwayland
-    rdma-core
-    (ucx.override { enableCuda = false; }) # Avoid infinite recursion
-    xorg.libxshmfence
-    xorg.libxkbfile
-  ]
-  ++ map lib.getLib (
-    [
-      # Used by `/target-linux-x64/CollectX/clx` and `/target-linux-x64/CollectX/libclx_api.so` for:
-      # - `libcurl.so.4`
-      curlMinimal
-
-      # Used by `/host-linux-x64/Scripts/WebRTCContainer/setup/neko/server/bin/neko`
-      gst_all_1.gstreamer
-      gst_all_1.gst-plugins-base
-    ]
-    ++ (with qt6; [
-      qtmultimedia
-      qttools
-      qtpositioning
-      qtscxml
-      qtsvg
-      qtwebchannel
-      qtwebengine
-    ])
-  )
-  ++ [
-    # libcrypt.so.1
-    libxcrypt-legacy
-    ncurses6
-    python310
-    python311
-  ]
-  ++ lib.optionals (cudaAtLeast "12.9") [
-    libxml2_13
-    python312
-  ];
-
-  # Prepended to runpaths by autoPatchelf.
-  # The order inherited from older rpath preFixup code
-  runtimeDependencies = [
-    (placeholder "lib")
-    (placeholder "out")
-    "${placeholder "out"}/nvvm"
-    # NOTE: use the same libstdc++ as the rest of nixpkgs, not from backendStdenv
-    "${lib.getLib stdenv.cc.cc}/lib64"
-    "${placeholder "out"}/jre/lib/amd64/jli"
-    "${placeholder "out"}/lib64"
-    "${placeholder "out"}/nvvm/lib64"
-  ];
-
-  autoPatchelfIgnoreMissingDeps = [
-    # This is the hardware-dependent userspace driver that comes from
-    # nvidia_x11 package. It must be deployed at runtime in
-    # /run/opengl-driver/lib or pointed at by LD_LIBRARY_PATH variable, rather
-    # than pinned in runpath
-    "libcuda.so.1"
-
-    # Similar to libcuda.so.1, this is part of the driver package.
-    "libnvidia-ml.so.1"
-
-    # The krb5 expression ships libcom_err.so.3 but cudatoolkit asks for the
-    # older
-    # This dependency is asked for by target-linux-x64/CollectX/RedHat/x86_64/libssl.so.10
-    # - do we even want to use nvidia-shipped libssl?
-    "libcom_err.so.2"
-  ];
-
-  preFixup = ''
-    ${lib.getExe' patchelf "patchelf"} $out/lib64/libnvrtc.so --add-needed libnvrtc-builtins.so
-  '';
-
-  unpackPhase = ''
-    sh $src --keep --noexec
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir $out
-    mkdir -p $out/bin $out/lib64 $out/include $doc
-    for dir in pkg/builds/* pkg/builds/cuda_nvcc/nvvm pkg/builds/cuda_cupti/extras/CUPTI; do
-      if [ -d $dir/bin ]; then
-        mv $dir/bin/* $out/bin
-      fi
-      if [ -d $dir/doc ]; then
-        (cd $dir/doc && find . -type d -exec mkdir -p $doc/\{} \;)
-        (cd $dir/doc && find . \( -type f -o -type l \) -exec mv \{} $doc/\{} \;)
-      fi
-      if [ -L $dir/include ] || [ -d $dir/include ]; then
-        (cd $dir/include && find . -type d -exec mkdir -p $out/include/\{} \;)
-        (cd $dir/include && find . \( -type f -o -type l \) -exec mv \{} $out/include/\{} \;)
-      fi
-      if [ -L $dir/lib64 ] || [ -d $dir/lib64 ]; then
-        (cd $dir/lib64 && find . -type d -exec mkdir -p $out/lib64/\{} \;)
-        (cd $dir/lib64 && find . \( -type f -o -type l \) -exec mv \{} $out/lib64/\{} \;)
-      fi
-    done
-    mv pkg/builds/cuda_nvcc/nvvm $out/nvvm
-
-    mv pkg/builds/cuda_sanitizer_api $out/cuda_sanitizer_api
-    ln -s $out/cuda_sanitizer_api/compute-sanitizer/compute-sanitizer $out/bin/compute-sanitizer
-
-    mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
-    mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
-    rm $out/host-linux-x64/libstdc++.so*
-  ''
-  # Use Qt plugins built by Nix.
-  + ''
-    for qtlib in $out/host-linux-x64/Plugins/*/libq*.so; do
-      qtdir=$(basename $(dirname $qtlib))
-      filename=$(basename $qtlib)
-      for qtpkgdir in ${
-        lib.concatMapStringsSep " " (x: qt6Packages.${x}) [
-          "qtbase"
-          "qtimageformats"
-          "qtsvg"
-          "qtwayland"
-        ]
-      }; do
-        if [ -e $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename ]; then
-          ln -snf $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename $qtlib
-        fi
-      done
-    done
-
-    rm -f $out/tools/CUDA_Occupancy_Calculator.xls # FIXME: why?
-
-    rm $out/host-linux-x64/libQt6*
-
-    # Fixup path to samples (needed for cuda 6.5 or else nsight will not find them)
-    if [ -d "$out"/cuda-samples ]; then
-        mv "$out"/cuda-samples "$out"/samples
-    fi
-
-    # Change the #error on GCC > 4.9 to a #warning.
-    sed -i $out/include/host_config.h -e 's/#error\(.*unsupported GNU version\)/#warning\1/'
-
-    # Fix builds with newer glibc version
-    sed -i "1 i#define _BITS_FLOATN_H" "$out/include/host_defines.h"
-  ''
-  +
-    # Point NVCC at a compatible compiler
-    # CUDA_TOOLKIT_ROOT_DIR is legacy,
-    # Cf. https://cmake.org/cmake/help/latest/module/FindCUDA.html#input-variables
-    ''
-      mkdir -p $out/nix-support
-      cat <<EOF >> $out/nix-support/setup-hook
-      cmakeFlags+=' -DCUDA_TOOLKIT_ROOT_DIR=$out'
-      EOF
-
-      # Move some libraries to the lib output so that programs that
-      # depend on them don't pull in this entire monstrosity.
-      mkdir -p $lib/lib
-      mv -v $out/lib64/libcudart* $lib/lib/
-
-      # Remove OpenCL libraries as they are provided by ocl-icd and driver.
-      rm -f $out/lib64/libOpenCL*
-
-      # nvprof do not find any program to profile if LD_LIBRARY_PATH is not set
-      wrapProgram $out/bin/nvprof \
-        --prefix LD_LIBRARY_PATH : $out/lib
-    ''
-  # 12.9 includes a broken symlink, include/include, pointing to targets/x86_64-linux/include
-  # and another, lib64/lib64, pointing to lib/targets/x86_64-linux/lib
-  + lib.optionalString (cudaMajorMinorVersion == "12.9") ''
-    rm $out/include/include
-    rm $out/lib64/lib64
-  ''
-  # Python 3.8 and 3.9 are not in nixpkgs anymore, delete Python 3.{8,9} cuda-gdb support
-  # to avoid autopatchelf failing to find libpython3.{8,9}.so.
-  + ''
-    find $out -name '*python3.8*' -delete
-    find $out -name '*python3.9*' -delete
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    for b in nvvp; do
-      wrapProgram "$out/bin/$b" \
-        --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
-    done
-  ''
-  # Check we don't have any lurking vendored qt libraries that weren't
-  # replaced during installPhase
-  + ''
-    qtlibfiles=$(find $out -name "libq*.so" -type f)
-    if [ ! -z "$qtlibfiles" ]; then
-      echo "Found unexpected vendored Qt library files in $out" >&2
-      echo $qtlibfiles >&2
-      echo "These should be replaced with symlinks in installPhase" >&2
-      exit 1
-    fi
-  '';
-
-  # cuda-gdb doesn't run correctly when not using sandboxing, so
-  # temporarily disabling the install check.  This should be set to true
-  # when we figure out how to get `cuda-gdb --version` to run correctly
-  # when not using sandboxing.
-  doInstallCheck = false;
-  postInstallCheck = ''
-    # Smoke test binaries
-    pushd $out/bin
-    for f in *; do
-      case $f in
-        crt)                           continue;;
-        nvcc.profile)                  continue;;
-        nsight_ee_plugins_manage.sh)   continue;;
-        uninstall_cuda_toolkit_6.5.pl) continue;;
-        computeprof|nvvp|nsight)       continue;; # GUIs don't feature "--version"
-        *)                             echo "Executing '$f --version':"; ./$f --version;;
-      esac
-    done
-    popd
-  '';
-
-  meta = with lib; {
-    description = "Deprecated runfile-based CUDAToolkit installation (a compiler for NVIDIA GPUs, math libraries, and tools)";
-    homepage = "https://developer.nvidia.com/cuda-toolkit";
-    platforms = [ "x86_64-linux" ];
-    license = licenses.nvidiaCuda;
-    teams = [ teams.cuda ];
-  };
-}
diff --git a/pkgs/development/cuda-modules/cudatoolkit/releases.nix b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
deleted file mode 100644
index e0358d82acb7..000000000000
--- a/pkgs/development/cuda-modules/cudatoolkit/releases.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-# Type Aliases
-# CudaVersion = String (two-component version, e.g. "10.0")
-# Release = {
-#   version: String
-#     - The version of CUDA.
-#   url: String
-#     - The URL to download the CUDA installer from.
-#   sha256: String
-#     - The SHA256 checksum of the CUDA installer.
-# }
-# Releases = AttrSet CudaVersion Release
-{
-  "11.8" = {
-    version = "11.8.0";
-    url = "https://developer.download.nvidia.com/compute/cuda/11.8.0/local_installers/cuda_11.8.0_520.61.05_linux.run";
-    sha256 = "sha256-kiPErzrr5Ke77Zq9mxY7A6GzS4VfvCtKDRtwasCaWhY=";
-  };
-
-  "12.0" = {
-    version = "12.0.1";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.0.1/local_installers/cuda_12.0.1_525.85.12_linux.run";
-    sha256 = "sha256-GyBaBicvFGP0dydv2rkD8/ZmkXwGjlIHOAAeacehh1s=";
-  };
-
-  "12.1" = {
-    version = "12.1.1";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.1.1/local_installers/cuda_12.1.1_530.30.02_linux.run";
-    sha256 = "sha256-10Ai1B2AEFMZ36Ib7qObd6W5kZU5wEh6BcqvJEbWpw4=";
-  };
-
-  "12.2" = {
-    version = "12.2.2";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.2.2/local_installers/cuda_12.2.2_535.104.05_linux.run";
-    sha256 = "sha256-Kzmq4+dhjZ9Zo8j6HxvGHynAsODfdfsFB2uts1KVLvI=";
-  };
-
-  "12.3" = {
-    version = "12.3.2";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.3.2/local_installers/cuda_12.3.2_545.23.08_linux.run";
-    sha256 = "sha256-JLKvyfdw2M9D1vp63C6/1HxAhNsBvdoc484KTUk7pls=";
-  };
-
-  "12.4" = {
-    version = "12.4.1";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.4.1/local_installers/cuda_12.4.1_550.54.15_linux.run";
-    sha256 = "sha256-Nn0imbOkWIq0h6bScnbKXZ6tbjlJBPGLzLnhJDO5xPs=";
-  };
-
-  "12.5" = {
-    version = "12.5.1";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.5.1/local_installers/cuda_12.5.1_555.42.06_linux.run";
-    sha256 = "sha256-teCneeCJyGYQBRFBxM9Ji+70MYWOxjOYEHORcn7L2wQ=";
-  };
-
-  "12.6" = {
-    version = "12.6.3";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.6.3/local_installers/cuda_12.6.3_560.35.05_linux.run";
-    sha256 = "sha256-gdYOSARHlteIOqigSa/mUBuEPyxFY5s3A7I3jeMNVdM=";
-  };
-
-  "12.8" = {
-    version = "12.8.1";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.8.1/local_installers/cuda_12.8.1_570.124.06_linux.run";
-    sha256 = "sha256-Io9ryvW3YY0DKTn0MZFPyS0OXtOevjcJiiRQLyahl5c=";
-  };
-
-  "12.9" = {
-    version = "12.9.1";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.9.1/local_installers/cuda_12.9.1_575.57.08_linux.run";
-    sha256 = "sha256-D22Abd2HIw0q2+imAGqdIBRP29qd4tasxnfapdA2QXo=";
-  };
-}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index b9fd4eff19ff..cc92f7ae3491 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -117,13 +117,12 @@ let
       };
 
     # Loose packages
-    # Barring packages which share a home (e.g., cudatoolkit and cudatoolkit-legacy-runfile), new packages
+    # Barring packages which share a home (e.g., cudatoolkit), new packages
     # should be added to ../development/cuda-modules/packages in "by-name" style, where they will be automatically
     # discovered and added to the package set.
 
     # TODO: Move to aliases.nix once all Nixpkgs has migrated to the splayed CUDA packages
     cudatoolkit = final.callPackage ../development/cuda-modules/cudatoolkit/redist-wrapper.nix { };
-    cudatoolkit-legacy-runfile = final.callPackage ../development/cuda-modules/cudatoolkit { };
 
     tests =
       let
