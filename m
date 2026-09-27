From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waifu2x-ncnn-vulkan: init at 20250915
Date: Sun, 27 Sep 2026 12:17:29 +0000
Message-ID: <567466.patch.5e8239d624cd@nixpkgs.nixlore.dev>
In-Reply-To: <567466@nixpkgs.nixlore.dev>
References: <567466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567466/commits/5e8239d624cda78dd4ed04db2cbaa8f5231766b9
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/waifu2x-ncnn-vulkan/models_path.patch  | 22 +++++
 .../wa/waifu2x-ncnn-vulkan/package.nix        | 94 +++++++++++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/wa/waifu2x-ncnn-vulkan/models_path.patch
 create mode 100644 pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix

diff --git a/pkgs/by-name/wa/waifu2x-ncnn-vulkan/models_path.patch b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/models_path.patch
new file mode 100644
index 000000000000..db54c324819d
--- /dev/null
+++ b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/models_path.patch
@@ -0,0 +1,22 @@
+diff --git a/main.cpp b/main.cpp
+index ebe0e62..ef3a1ed 100644
+--- a/main.cpp
++++ b/main.cpp
+@@ -111,7 +111,7 @@ static void print_usage()
+     fprintf(stdout, "  -n noise-level       denoise level (-1/0/1/2/3, default=0)\n");
+     fprintf(stdout, "  -s scale             upscale ratio (1/2/4/8/16/32, default=2)\n");
+     fprintf(stdout, "  -t tile-size         tile size (>=32/0=auto, default=0) can be 0,0,0 for multi-gpu\n");
+-    fprintf(stdout, "  -m model-path        waifu2x model path (default=models-cunet)\n");
++    fprintf(stdout, "  -m model-path        waifu2x model path (default=REPLACE_MODELS)\n");
+     fprintf(stdout, "  -g gpu-id            gpu device to use (-1=cpu, default=auto) can be 0,1,2 for multi-gpu\n");
+     fprintf(stdout, "  -j load:proc:save    thread count for load/proc/save (default=1:2:2) can be 1:2,2,2:2 for multi-gpu\n");
+     fprintf(stdout, "  -x                   enable tta mode\n");
+@@ -473,7 +473,7 @@ int main(int argc, char** argv)
+     int noise = 0;
+     int scale = 2;
+     std::vector<int> tilesize;
+-    path_t model = PATHSTR("models-cunet");
++    path_t model = PATHSTR("REPLACE_MODELS");
+     std::vector<int> gpuid;
+     int jobs_load = 1;
+     std::vector<int> jobs_proc;
diff --git a/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
new file mode 100644
index 000000000000..308db910eec5
--- /dev/null
+++ b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+
+  # build-time
+  cmake,
+  vulkan-headers,
+
+  # run-time
+  glslang,
+  libjpeg_turbo,
+  libpng,
+  libwebp,
+  ncnn,
+  vulkan-loader,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waifu2x-ncnn-vulkan";
+  version = "20250915";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nihui";
+    repo = "waifu2x-ncnn-vulkan";
+    tag = "${finalAttrs.version}";
+    sha256 = "sha256-ZW4g9cdOZQMBo+L+1lt6szsge3fWKKnD1+W9SV14Byc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  patches = [
+    ./models_path.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace main.cpp \
+      --replace-fail "REPLACE_MODELS" "$out/opt/models-cunet"
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_NCNN" true)
+    (lib.cmakeBool "USE_SYSTEM_WEBP" true)
+    (lib.cmakeBool "USE_SYSTEM_JPEG" true)
+    (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
+    (lib.cmakeBool "USE_SYSTEM_PNG" true)
+    (lib.cmakeFeature "GLSLANG_TARGET_DIR" "${glslang}/lib/cmake")
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    vulkan-headers
+  ];
+
+  buildInputs = [
+    glslang
+    libjpeg_turbo
+    libpng
+    libwebp
+    ncnn
+    vulkan-loader
+    zlib
+  ];
+
+  postInstall = ''
+    mkdir -p $out/opt
+    cp -R $src/models/* $out/opt
+    mv $out/bin/waifu2x-ncnn-vulkan $out/opt
+    ln -s $out/opt/waifu2x-ncnn-vulkan $out/bin/waifu2x-ncnn-vulkan
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/waifu2x-ncnn-vulkan \
+      --add-needed ${vulkan-loader}/lib/libvulkan.so.1
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "NCNN implementation of the waifu2x image-upscaling tool, using the Vulkan API";
+    homepage = "https://github.com/nihui/waifu2x-ncnn-vulkan";
+    mainProgram = "waifu2x-ncnn-vulkan";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
