From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.16.1 -> 0.17.2
Date: Mon, 16 Nov 2026 21:21:37 +0000
Message-ID: <589178.patch.26b03fb86c8b@nixpkgs.nixlore.dev>
In-Reply-To: <589178@nixpkgs.nixlore.dev>
References: <589178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589178/commits/26b03fb86c8b60e4740e87788994113a0d733004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgaiser/moonshine/compare/v0.16.1...v0.17.2

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.17.2
---
 pkgs/by-name/mo/moonshine/package.nix | 100 +++++++++++++++++++++-----
 1 file changed, 81 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index fb725c41a852..c50d9f0a6ed1 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -1,4 +1,5 @@
 {
+  _experimental-update-script-combinators,
   cmake,
   fetchFromGitHub,
   pkg-config,
@@ -12,9 +13,10 @@
   libxres,
   nix-update-script,
   rustPlatform,
+  shaderc,
+  stdenv,
   versionCheckHook,
   vulkan-loader,
-  wayland,
   aws-lc,
   sqlite,
 }:
@@ -28,66 +30,120 @@ let
     rev = "d28ec79eb63324e68d73a7de22bcb5ff0a6f6bf8";
     hash = "sha256-xzDsJggQVX5e1twwNvqw5hDXei6OMYA4s5zU4zfp/H0=";
   };
+
+  wsiArch = stdenv.hostPlatform.uname.processor;
+
+  ferriscope-wsi = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "ferriscope-wsi";
+    version = "0.1.0";
+
+    src = fetchFromGitHub {
+      owner = "hgaiser";
+      repo = "ferriscope";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-JvJgK9Gh9Poq201M5cGST+W8CNuWayynBBtd6b31TXE=";
+    };
+
+    __structuredAttrs = true;
+
+    cargoHash = "sha256-gRBSukYIqCxwX8VVLLciHILctbQg7Og8Tw4PZYveT2Q=";
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    buildInputs = [
+      libgbm
+      libxkbcommon
+      shaderc
+    ];
+
+    cargoBuildFlags = [
+      "-p"
+      "ferriscope-wsi"
+    ];
+
+    checkFlags = [
+      # /dev/dri/renderD128 is not accessible in the sandbox
+      "--skip=shell::render::elements::gpu_tests::picked_formats_allocate_above_1440p"
+    ];
+
+    postInstall = ''
+      if [[ ! -f "$out/lib/libferriscope_wsi.so" ]]; then
+        echo "libferriscope_wsi.so does not exist at the expected location "
+        exit 1
+      fi
+
+      mkdir -p "$out/share/vulkan/implicit_layer.d"
+      sed -e "s|@ARCH@|${wsiArch}|g" \
+        -e "s|@LIBRARY_PATH@|$out/lib/libferriscope_wsi.so|g" \
+        tools/wsi/VkLayer_FERRISCOPE_wsi.json.in \
+        > "$out/share/vulkan/implicit_layer.d/VkLayer_FERRISCOPE_wsi.${wsiArch}.json"
+    '';
+
+    meta = {
+      description = "Rust implementation of gamescope";
+      homepage = "https://github.com/hgaiser/ferriscope";
+      license = lib.licenses.bsd2;
+      platforms = lib.platforms.linux;
+    };
+  });
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.16.1";
+  version = "0.17.2";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CmSOU263HD4qDFwGRxyozo2u2BlM+bT8AE7EwFPEhnA=";
+    hash = "sha256-Qxq+Xcq5It5NWwtmluUd0EiHqp5uuMndEc/UnBbWm0E=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-g9X9tiO+mUW4eTYi16nvesHIvWsQgAft7ZLEK1/CQHg=";
+  cargoHash = "sha256-bAgFVFBtSuoUk7hImOUCUZc05sCb4J3oUxKCFjHwYX4=";
 
-  # Build Moonshine binary and Vulkan layer
   cargoBuildFlags = [
     "-p"
     "moonshine"
-    "-p"
-    "moonshine-wsi"
   ];
 
   nativeBuildInputs = [
-    pkg-config
     cmake
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
+    aws-lc
     libevdev
     libgbm
     libopus
     libxkbcommon
-    wayland
-    aws-lc
+    shaderc
     sqlite
   ];
 
-  # Patch build.rs from inputtino-sys with the C++ inputtino sources.
-  # Also drop the unneeded libc++ dependency.
   postPatch = ''
     grep -q 'inputtino#${inputtino-src.rev}' Cargo.lock || {
       echo "ERROR: inputtino revision needs update (must match Cargo.lock)"
       exit 1
     }
 
+    grep -q 'hgaiser/ferriscope/${ferriscope-wsi.src.tag}' flake.nix || {
+      echo "ERROR: ferriscope-wsi tag needs update (must match flake.lock)"
+      exit 1
+    }
+
     substituteInPlace $cargoDepsCopy/*/inputtino-sys-*/build.rs \
       --replace-fail 'PathBuf::from("../../../")' 'PathBuf::from("${inputtino-src}")' \
       --replace-fail 'println!("cargo:rustc-link-lib=c++");' ""
   '';
 
   postInstall = ''
-    # Setup implicit Vulkan layer manifest as required by Moonshine
-    install -d "$out/share/vulkan/implicit_layer.d"
-    substitute dist/VkLayer_moonshine_wsi.json \
-      "$out/share/vulkan/implicit_layer.d/VkLayer_moonshine_wsi.json" \
-      --replace-fail /usr/lib/moonshine/vulkan-layers/libmoonshine_wsi.so \
-        "$out/lib/libmoonshine_wsi.so"
+    install -Dm644 -t "$out/share/vulkan/implicit_layer.d" \
+      "${ferriscope-wsi}/share/vulkan/implicit_layer.d/VkLayer_FERRISCOPE_wsi.${wsiArch}.json"
 
     # udev rules for input
     install -Dm644 dist/60-moonshine.rules "$out/lib/udev/rules.d/60-moonshine.rules"
@@ -113,7 +169,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   # NOTE: If upstream bumps inputtino, this must be manually updated above
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit ferriscope-wsi;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      (nix-update-script { attrPath = "moonshine.ferriscope-wsi"; })
+    ];
+  };
 
   meta = {
     description = "Headless streaming server for Moonlight clients";
