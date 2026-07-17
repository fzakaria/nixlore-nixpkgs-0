From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] voxtype: add OSD frontends, cohere, onnx-load-dynamic, ydotool, fix PATH
Date: Fri, 17 Jul 2026 09:38:05 +0000
Message-ID: <542882.patch.a2604aa3f344@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882/commits/a2604aa3f34405f4d427f85a183aa1150f905801
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase of #542882 onto 1.1.1. Keeps upstream pulseaudio, HIP,
structuredAttrs, openvino patch and man path fix.

Add osdGtk4Support (enabled on onnx/vulkan/hip wrappers) and
opt-in osdNativeSupport, enable cohere and onnx-load-dynamic for
onnxSupport, add ydotool to waylandRuntimePackages, and include
$out/bin in wrapper PATH so the daemon finds the on-screen
display frontends it spawns. Fixes #533080.
---
 pkgs/by-name/vo/voxtype-hip/package.nix    |  8 ++++-
 pkgs/by-name/vo/voxtype-onnx/package.nix   |  8 ++++-
 pkgs/by-name/vo/voxtype-vulkan/package.nix |  8 ++++-
 pkgs/by-name/vo/voxtype/package.nix        | 41 ++++++++++++++++++++++
 4 files changed, 62 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voxtype-hip/package.nix b/pkgs/by-name/vo/voxtype-hip/package.nix
index 79056e1c8769..e10199ced7ff 100644
--- a/pkgs/by-name/vo/voxtype-hip/package.nix
+++ b/pkgs/by-name/vo/voxtype-hip/package.nix
@@ -3,4 +3,10 @@
   ...
 }@args:
 
-voxtype.override ({ hipSupport = true; } // removeAttrs args [ "voxtype" ])
+voxtype.override (
+  {
+    hipSupport = true;
+    osdGtk4Support = true;
+  }
+  // removeAttrs args [ "voxtype" ]
+)
diff --git a/pkgs/by-name/vo/voxtype-onnx/package.nix b/pkgs/by-name/vo/voxtype-onnx/package.nix
index 5cf6ffa685bb..d793525b6f10 100644
--- a/pkgs/by-name/vo/voxtype-onnx/package.nix
+++ b/pkgs/by-name/vo/voxtype-onnx/package.nix
@@ -3,4 +3,10 @@
   ...
 }@args:
 
-voxtype.override ({ onnxSupport = true; } // removeAttrs args [ "voxtype" ])
+voxtype.override (
+  {
+    onnxSupport = true;
+    osdGtk4Support = true;
+  }
+  // removeAttrs args [ "voxtype" ]
+)
diff --git a/pkgs/by-name/vo/voxtype-vulkan/package.nix b/pkgs/by-name/vo/voxtype-vulkan/package.nix
index 64ab2ff286bf..f20c19b84010 100644
--- a/pkgs/by-name/vo/voxtype-vulkan/package.nix
+++ b/pkgs/by-name/vo/voxtype-vulkan/package.nix
@@ -3,4 +3,10 @@
   ...
 }@args:
 
-voxtype.override ({ vulkanSupport = true; } // removeAttrs args [ "voxtype" ])
+voxtype.override (
+  {
+    vulkanSupport = true;
+    osdGtk4Support = true;
+  }
+  // removeAttrs args [ "voxtype" ]
+)
diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index eb062659facc..8c7067b0b184 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -17,11 +17,13 @@
   alsa-lib,
   dotool,
   libnotify,
+  libxkbcommon,
   openssl,
   pciutils,
   pulseaudio,
   wl-clipboard,
   wtype,
+  ydotool,
   which,
   xclip,
   xdotool,
@@ -33,10 +35,17 @@
   shaderc,
   vulkan-headers,
   vulkan-loader,
+  wayland,
 
   onnxSupport ? false,
   onnxruntime,
 
+  osdGtk4Support ? false,
+  osdNativeSupport ? false,
+
+  wrapGAppsHook4,
+  gtk4-layer-shell,
+
   hipSupport ? false,
   rocmPackages,
   rocmGpuTargets ? builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets,
@@ -46,6 +55,7 @@
     dotool
     wl-clipboard
     wtype
+    ydotool
   ],
 
   x11Support ? stdenv.hostPlatform.isLinux,
@@ -87,6 +97,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "paraformer"
       "dolphin"
       "omnilingual"
+      "cohere"
+      "onnx-load-dynamic"
+    ]
+    ++ lib.optionals osdGtk4Support [
+      "osd-gtk4"
+    ]
+    ++ lib.optionals osdNativeSupport [
+      "osd-native"
     ];
 
   nativeBuildInputs = [
@@ -104,6 +122,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     shaderc
     vulkan-headers
     vulkan-loader
+  ]
+  ++ lib.optionals osdGtk4Support [
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -124,6 +145,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals onnxSupport [
     onnxruntime
+  ]
+  ++ lib.optionals osdGtk4Support [
+    gtk4-layer-shell
+  ]
+  ++ lib.optionals osdNativeSupport [
+    libxkbcommon
   ];
 
   env = {
@@ -156,7 +183,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 config/default.toml \
       $out/share/voxtype/default-config.toml
 
+    # NOTE: include $out/bin so the daemon finds the on-screen display (OSD) frontends it spawns.
     wrapProgram $out/bin/voxtype \
+      --prefix PATH : "$out/bin" \
       --prefix PATH : ${
         (lib.makeBinPath (
           [
@@ -177,6 +206,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --prefix LD_LIBRARY_PATH : "${lib.getLib onnxruntime}/lib"
       ''}
   ''
+  # Wrap the native on-screen display binary so it finds Wayland, Vulkan, and xkb at runtime.
+  # osdNativeSupport stays opt-in (no wrapper enables it by default); enable via override when needed.
+  + lib.optionalString osdNativeSupport ''
+    wrapProgram $out/bin/voxtype-osd-native \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libxkbcommon
+          vulkan-loader
+          wayland
+        ]
+      }"
+  ''
   + lib.optionalString installManPages ''
     installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType/build/voxtype-*/out/man/*
   ''
