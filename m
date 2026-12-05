From: "rezadoz" <rezadoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] photocraft: format
Date: Sat, 05 Dec 2026 01:28:25 +0000
Message-ID: <597750.patch.82b8ba56f90a@nixpkgs.nixlore.dev>
In-Reply-To: <597750@nixpkgs.nixlore.dev>
References: <597750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597750/commits/82b8ba56f90afecdcf0cb6fb2a2b3824ab869485
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 33 +++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index 1c87353e73b8..d7dc6ba9a391 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -35,10 +35,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sed -i '/^egui_demo_lib = /d; /^egui_inspection = /d; /^egui_system_font_provider = /d' Cargo.toml
   '';
 
-  cargoBuildFlags = [ "-p" "photocraft" "-p" "photocraft-cli" ];
+  cargoBuildFlags = [
+    "-p"
+    "photocraft"
+    "-p"
+    "photocraft-cli"
+  ];
   doCheck = false; # tests want external corpora
 
-  nativeBuildInputs = [ pkg-config installShellFiles ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   env.PHOTOCRAFT_BUILD_SHA = "v${finalAttrs.version}";
 
@@ -52,9 +60,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # winit/wgpu dlopen these at runtime
   postFixup = ''
-    patchelf --add-rpath ${lib.makeLibraryPath [
-      libxkbcommon wayland vulkan-loader libGL libx11 libxcb libxcursor libxi libxrandr
-    ]} $out/bin/photocraft
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libxkbcommon
+        wayland
+        vulkan-loader
+        libGL
+        libx11
+        libxcb
+        libxcursor
+        libxi
+        libxrandr
+      ]
+    } $out/bin/photocraft
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -62,7 +80,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Open-source, native image editor with PSD support";
     homepage = "https://github.com/storytold/photocraft";
-    license = with lib.licenses; [ mit asl20 ];
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
     mainProgram = "photocraft";
     maintainers = with lib.maintainers; [ rezadoz ];
     platforms = lib.platforms.linux;
