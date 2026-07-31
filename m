From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia-nsight-compute: init at 2026.2.1.6
Date: Fri, 31 Jul 2026 13:10:19 +0000
Message-ID: <547752.patch.38c077445fcd@nixpkgs.nixlore.dev>
In-Reply-To: <547752@nixpkgs.nixlore.dev>
References: <547752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547752/commits/38c077445fcdd870b7cedab874dab89d133dcf0b
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nv/nvidia-nsight-compute/builder.nix      | 146 ++++++++++++++++++
 .../nv/nvidia-nsight-compute/ncu-ui.patch     |  14 ++
 .../nv/nvidia-nsight-compute/package.nix      |  82 ++++++++++
 3 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvidia-nsight-compute/builder.nix
 create mode 100644 pkgs/by-name/nv/nvidia-nsight-compute/ncu-ui.patch
 create mode 100644 pkgs/by-name/nv/nvidia-nsight-compute/package.nix

diff --git a/pkgs/by-name/nv/nvidia-nsight-compute/builder.nix b/pkgs/by-name/nv/nvidia-nsight-compute/builder.nix
new file mode 100644
index 000000000000..3a4dcec381a5
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-nsight-compute/builder.nix
@@ -0,0 +1,146 @@
+{
+  stdenv,
+  autoPatchelfHook,
+  autoAddDriverRunpath,
+  e2fsprogs,
+  fontconfig,
+  freetype,
+  gnutar,
+  gst_all_1,
+  gzip,
+  libGL,
+  libkrb5,
+  libtiff,
+  libxkbcommon,
+  nss,
+  numactl,
+  perl,
+  pulseaudio,
+  qt6,
+  qt6Packages,
+  rdma-core,
+  ucx,
+  wayland,
+  wrapGAppsHook3,
+  libice,
+  libsm,
+  libxcursor,
+  libxdamage,
+  libxrandr,
+  libxtst,
+  libxcb,
+  libxkbfile,
+  libxshmfence,
+  libxcb-image,
+  libxcb-keysyms,
+  libxcb-render-util,
+  libxcb-wm,
+  fetchurl,
+  lib,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "url"
+    "hash"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      hash,
+      url,
+      buildInputs ? [ ],
+      ...
+    }:
+    {
+      src = fetchurl {
+        inherit url hash;
+      };
+
+      preUnpack = ''
+        cp $src ./installer.run
+        # Stop the installer doing some stuff that prevents us seeing errors
+        sed -i \
+          -e '1,300s!> */dev/tty!>\&2!g' \
+          -e '1,300s!kill -15 \$\$!exit 1!g' \
+          installer.run
+      '';
+
+      strictDeps = true;
+
+      __structuredAttrs = true;
+
+      dontBuild = true;
+
+      dontPatchELF = true;
+
+      nativeBuildInputs = [
+        autoPatchelfHook
+        gnutar
+        gzip
+        perl
+        qt6.wrapQtAppsHook
+        wrapGAppsHook3
+        autoAddDriverRunpath
+      ];
+
+      buildInputs = buildInputs ++ [
+        e2fsprogs
+        fontconfig
+        freetype
+        gst_all_1.gst-plugins-base
+        gst_all_1.gstreamer
+        libGL
+        libkrb5
+        libtiff
+        libxkbcommon
+        nss
+        numactl
+        pulseaudio
+        qt6Packages.qtbase
+        qt6Packages.qtscxml
+        qt6Packages.qtsvg
+        qt6Packages.qttools
+        qt6Packages.qtwayland
+        qt6Packages.qtwebengine
+        rdma-core
+        ucx
+        wayland
+        libice
+        libsm
+        libxcursor
+        libxdamage
+        libxrandr
+        libxtst
+        libxcb
+        libxkbfile
+        libxshmfence
+        libxcb-image
+        libxcb-keysyms
+        libxcb-render-util
+        libxcb-wm
+      ];
+
+      autoPatchelfIgnoreMissingDeps = [
+        # libcuda needs to be resolved during runtime
+        "libcuda.so"
+        "libcuda.so.*"
+        "libnvidia-ml.so.*"
+
+        "libQt6WaylandEglClientHwIntegration.so.6"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+        "libglapi.so.0"
+      ];
+
+      installPhase = ''
+        runHook preInstall
+
+        patchShebangs ./install-linux.pl
+        mkdir -p $out/opt
+        ./install-linux.pl -targetpath $out/opt -noprompt
+
+        runHook postInstall
+      '';
+    };
+}
diff --git a/pkgs/by-name/nv/nvidia-nsight-compute/ncu-ui.patch b/pkgs/by-name/nv/nvidia-nsight-compute/ncu-ui.patch
new file mode 100644
index 000000000000..a88997b52394
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-nsight-compute/ncu-ui.patch
@@ -0,0 +1,14 @@
+--- ncu-ui.old	2024-04-26 11:25:01.194847519 -0400
++++ ncu-ui	2024-04-26 11:25:22.498934270 -0400
+@@ -4,11 +4,6 @@
+ export NV_AGORA_PATH
+ export LD_LIBRARY_PATH="$NV_AGORA_PATH:$LD_LIBRARY_PATH"
+ 
+-if nm -D /lib64/libk5crypto.so.3 2>/dev/null | grep 'U\s\+EVP_KDF_ctrl' >/dev/null; then
+-  echo "libk5crypto.so.3 requires EVP_KDF_ctrl. Switching to system OpenSSL libraries" >&2
+-  export LD_PRELOAD=/lib64/libcrypto.so.1.1:/lib64/libssl.so.1.1
+-fi
+-
+ AGORA_USE_MESA_FALLBACK=false
+ if ! "$NV_AGORA_PATH/OpenGLVersionChecker" "--minGLVersion=2.0.0"; then
+     AGORA_USE_MESA_FALLBACK=true
diff --git a/pkgs/by-name/nv/nvidia-nsight-compute/package.nix b/pkgs/by-name/nv/nvidia-nsight-compute/package.nix
new file mode 100644
index 000000000000..155b95384ce9
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-nsight-compute/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  callPackage,
+  curl,
+  qt6Packages,
+  stdenv,
+}:
+
+let
+  baseVersion = "2026.2.1";
+  build = "6";
+  hashes = {
+    x86_64-linux = "sha256-C51NrvavtJ3TUFIeUxynqgWZaTXf7tIRBj1r6mNkq5A=";
+    aarch64-linux = "sha256-IvJhhW9Z6gqXwAPVwFnfs5YtEKp+SlZeQlMABzzVJ6k=";
+  };
+  version = "${baseVersion}.${build}";
+  platform =
+    {
+      x86_64-linux = "linux-x86_64";
+      aarch64-linux = "linux-sbsa";
+    }
+    .${stdenv.hostPlatform.system};
+  hash = hashes.${stdenv.hostPlatform.system};
+  arch =
+    {
+      x86_64-linux = "x64";
+      aarch64-linux = "a64";
+    }
+    .${stdenv.hostPlatform.system};
+  nsightBuilder = callPackage ./builder.nix { };
+in
+(nsightBuilder {
+  pname = "nvidia-nsight-compute";
+
+  inherit version hash;
+
+  url = "https://developer.nvidia.com/downloads/assets/tools/secure/nsight-compute/${
+    lib.strings.replaceString "." "_" baseVersion
+  }/nsight_compute-${platform}-${version}.run";
+
+  buildInputs = [
+    curl
+    qt6Packages.qtcharts
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    sh ./installer.run --target . --noexec
+    runHook postUnpack
+  '';
+
+  postInstall = ''
+    # Remove platforms other than the host platform
+    find $out/opt/target ! -name "target" ! -name "*-${arch}" -type d -exec rm -rf {} +
+
+    # Patch ncu-ui so it doesn't LD_PRELOAD things from /lib64
+    (cd $out/opt/host/linux-desktop-* && patch < ${./ncu-ui.patch})
+
+    # Collides with other things
+    mkdir -p $out/opt/shared/nvidia-nsight-compute-standalone
+    mv $out/opt/EULA.txt $out/opt/shared/nvidia-nsight-compute-standalone/
+
+    # Symlink the binaries under bin
+    mkdir $out/bin
+    ln -s $out/opt/ncu $out/bin/ncu
+    ln -s $out/opt/ncu-ui $out/bin/ncu-ui
+  '';
+
+  passthru = {
+    inherit nsightBuilder;
+  };
+
+  meta = {
+    description = "Nvidia Nsight Compute (standalone version)";
+    homepage = "https://developer.nvidia.com/nsight-compute";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
