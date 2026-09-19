From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixinsight: simplify cuda support
Date: Sat, 19 Sep 2026 01:08:35 +0000
Message-ID: <564758.patch.32609b9bf5d0@nixpkgs.nixlore.dev>
In-Reply-To: <564758@nixpkgs.nixlore.dev>
References: <564758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564758/commits/32609b9bf5d0b59aa6826eca48cb037c2d9a07b3
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PixInsight now ships with libcudnn and no longer uses libtensorflow

Drop libtensorflow-gpu
---
 pkgs/by-name/pi/pixinsight/default.nix        |  8 +--
 .../pi/pixinsight/libtensorflow-gpu.nix       | 56 -------------------
 pkgs/by-name/pi/pixinsight/package.nix        | 28 ++--------
 3 files changed, 5 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index e996851a7904..b2d5864e454a 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -5,7 +5,6 @@
   bubblewrap,
   fakeroot,
   unixtools,
-  cudaSupport,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,12 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
         --install-mime-dir=$out/share/mime \
         --install-icons-dir=$out/share/icons/hicolor \
         --no-bin-launcher"
-  ''
-  + lib.optionalString cudaSupport ''
-    # Remove bundled libtensorflow-cpu files
-    rm -f $out/opt/PixInsight/bin/lib/libtensorflow*
-  ''
-  + ''
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix b/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix
deleted file mode 100644
index 50c9505fe19e..000000000000
--- a/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  cudaPackages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libtensorflow-gpu";
-  version = "2.18.1";
-
-  src = fetchurl {
-    url = "https://storage.googleapis.com/tensorflow/versions/${finalAttrs.version}/${finalAttrs.pname}-linux-x86_64.tar.gz";
-    hash = "sha256-9k7DA53E/hh9zzMhX0D6BZOZWwOoiNEi/tdYHONIFeU=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = with cudaPackages; [
-    cudatoolkit
-    cudnn
-  ];
-
-  sourceRoot = ".";
-
-  # Unpack tarball to subdir, preventing copying `env-vars` to $out in `installPhase`
-  preUnpack = ''
-    mkdir source
-    cd source
-  '';
-
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -pr --reflink=auto -- . $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Computation using data flow graphs for scalable machine learning";
-    homepage = "http://tensorflow.org";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kulczwoj ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 1b589aaf1188..038ba4831bf4 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -2,7 +2,6 @@
   lib,
   callPackage,
   buildFHSEnv,
-  cudaPackages,
   config,
   cudaSupport ? config.cudaSupport,
 
@@ -28,16 +27,7 @@
 }:
 
 let
-  pixinsight = callPackage ./. { inherit cudaSupport; };
-
-  # For CUDA support (PixInsight ships with `libtensorflow-cpu`)
-  #
-  # PixInsight uses C API `libtensorflow`, which differs from library shipped
-  # with `tensorflow-bin`: in particular it contains `VERS_1.0` embedded.
-  # Variants from `tensorflow-bin` don't embed it and are rejected as
-  # incompatible, when PixInsight installs plugins to its internal runtime
-  # environment and loads their dependencies.
-  libtensorflow-gpu = callPackage ./libtensorflow-gpu.nix { };
+  pixinsight = callPackage ./. { };
 
   deployPath = "$HOME/.local/share/pixinsight";
   storePathFile = "${deployPath}/opt/PixInsight/.store-path";
@@ -103,13 +93,10 @@ buildFHSEnv {
       # libxcb-cursor # Bundled by PixInsight
     ])
     ++ lib.optionals cudaSupport (
+      with pkgs.cudaPackages;
       [
-        libtensorflow-gpu
-      ]
-      ++ (with pkgs.cudaPackages; [
         cudatoolkit
-        cudnn
-      ])
+      ]
     );
 
   extraInstallCommands = ''
@@ -152,16 +139,9 @@ buildFHSEnv {
       ''--ro-bind "${pixinsight}"/opt /opt''
     ];
 
-  profile = lib.optionalString cudaSupport ''
-    export XLA_FLAGS=--xla_gpu_cuda_data_dir=${cudaPackages.cudatoolkit}
-  '';
-
   runScript = "/opt/PixInsight/bin/PixInsight.sh";
 
-  passthru = {
-    inherit libtensorflow-gpu;
-    unwrapped = pixinsight;
-  };
+  passthru.unwrapped = pixinsight;
 
   meta = {
     inherit (pixinsight.meta)
