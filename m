From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vkbasalt: migrate to by-name
Date: Wed, 27 May 2026 23:21:46 +0000
Message-ID: <525061.patch.5fb8102c19ad@nixpkgs.nixlore.dev>
In-Reply-To: <525061@nixpkgs.nixlore.dev>
References: <525061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525061/commits/5fb8102c19ad35cb905e9a39c08873dbfc234fe6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkbasalt/package.nix     | 64 ++++++++++++++++++++++++
 pkgs/tools/graphics/vkbasalt/default.nix | 64 ------------------------
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 64 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/vk/vkbasalt/package.nix
 delete mode 100644 pkgs/tools/graphics/vkbasalt/default.nix

diff --git a/pkgs/by-name/vk/vkbasalt/package.nix b/pkgs/by-name/vk/vkbasalt/package.nix
new file mode 100644
index 000000000000..d64dfd679949
--- /dev/null
+++ b/pkgs/by-name/vk/vkbasalt/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  glslang,
+  meson,
+  ninja,
+  pkg-config,
+  libx11,
+  spirv-headers,
+  vulkan-headers,
+  pkgsi686Linux,
+}:
+
+let
+  vkbasalt32 = pkgsi686Linux.vkbasalt;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vkbasalt";
+  version = "0.3.2.10";
+
+  src = fetchFromGitHub {
+    owner = "DadSchoorse";
+    repo = "vkBasalt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GC6JKYnsfcUBg+CX6v7MyE4FeLmjadFwighaiyureDg=";
+  };
+
+  nativeBuildInputs = [
+    glslang
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    libx11
+    spirv-headers
+    vulkan-headers
+  ];
+  mesonFlags = [ "-Dappend_libdir_vkbasalt=true" ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
+    install -Dm 644 $src/config/vkBasalt.conf $out/share/vkBasalt/vkBasalt.conf
+    # Include 32bit layer in 64bit build
+    ln -s ${vkbasalt32}/share/vulkan/implicit_layer.d/vkBasalt.json \
+      "$out/share/vulkan/implicit_layer.d/vkBasalt32.json"
+  '';
+
+  # We need to give the different layers separate names or else the loader
+  # might try the 32-bit one first, fail and not attempt to load the 64-bit
+  # layer under the same name.
+  postFixup = ''
+    substituteInPlace "$out/share/vulkan/implicit_layer.d/vkBasalt.json" \
+      --replace "VK_LAYER_VKBASALT_post_processing" "VK_LAYER_VKBASALT_post_processing_${toString stdenv.hostPlatform.parsed.cpu.bits}"
+  '';
+
+  meta = {
+    description = "Vulkan post processing layer for Linux";
+    homepage = "https://github.com/DadSchoorse/vkBasalt";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/graphics/vkbasalt/default.nix b/pkgs/tools/graphics/vkbasalt/default.nix
deleted file mode 100644
index d64dfd679949..000000000000
--- a/pkgs/tools/graphics/vkbasalt/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  glslang,
-  meson,
-  ninja,
-  pkg-config,
-  libx11,
-  spirv-headers,
-  vulkan-headers,
-  pkgsi686Linux,
-}:
-
-let
-  vkbasalt32 = pkgsi686Linux.vkbasalt;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vkbasalt";
-  version = "0.3.2.10";
-
-  src = fetchFromGitHub {
-    owner = "DadSchoorse";
-    repo = "vkBasalt";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GC6JKYnsfcUBg+CX6v7MyE4FeLmjadFwighaiyureDg=";
-  };
-
-  nativeBuildInputs = [
-    glslang
-    meson
-    ninja
-    pkg-config
-  ];
-  buildInputs = [
-    libx11
-    spirv-headers
-    vulkan-headers
-  ];
-  mesonFlags = [ "-Dappend_libdir_vkbasalt=true" ];
-
-  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
-    install -Dm 644 $src/config/vkBasalt.conf $out/share/vkBasalt/vkBasalt.conf
-    # Include 32bit layer in 64bit build
-    ln -s ${vkbasalt32}/share/vulkan/implicit_layer.d/vkBasalt.json \
-      "$out/share/vulkan/implicit_layer.d/vkBasalt32.json"
-  '';
-
-  # We need to give the different layers separate names or else the loader
-  # might try the 32-bit one first, fail and not attempt to load the 64-bit
-  # layer under the same name.
-  postFixup = ''
-    substituteInPlace "$out/share/vulkan/implicit_layer.d/vkBasalt.json" \
-      --replace "VK_LAYER_VKBASALT_post_processing" "VK_LAYER_VKBASALT_post_processing_${toString stdenv.hostPlatform.parsed.cpu.bits}"
-  '';
-
-  meta = {
-    description = "Vulkan post processing layer for Linux";
-    homepage = "https://github.com/DadSchoorse/vkBasalt";
-    license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f2b40617728..4e8460e2ca69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3351,10 +3351,6 @@ with pkgs;
 
   vimwiki-markdown = python3Packages.callPackage ../tools/misc/vimwiki-markdown { };
 
-  vkbasalt = callPackage ../tools/graphics/vkbasalt {
-    vkbasalt32 = pkgsi686Linux.vkbasalt;
-  };
-
   voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
   voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix { onnxSupport = true; };
 
