From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hail: build hail_config and hail_editor
Date: Thu, 29 Oct 2026 23:20:26 +0000
Message-ID: <580720.patch.b7bc853d0170@nixpkgs.nixlore.dev>
In-Reply-To: <580720@nixpkgs.nixlore.dev>
References: <580720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580720/commits/b7bc853d017039e9fbfe3c13d07498640bc148da
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/hail/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/ha/hail/package.nix b/pkgs/by-name/ha/hail/package.nix
index 80a19d41ed60..6e6f1f075071 100644
--- a/pkgs/by-name/ha/hail/package.nix
+++ b/pkgs/by-name/ha/hail/package.nix
@@ -5,7 +5,12 @@
   pkg-config,
   fontconfig,
   freetype,
+  libGL,
+  libx11,
+  libxcb,
+  libxi,
   libxkbcommon,
+  vulkan-loader,
   wayland,
   SDL2,
   SDL2_image,
@@ -26,6 +31,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-4nHOyQ2hEhwf4iSDuHjRawYDfv3b0a508IFcq6JUN8M=";
 
+  # Configurator and split editor, which hail starts from its keybinds
+  cargoBuildFlags = [
+    "--package=hail"
+    "--package=hail_config"
+    "--package=hail_editor"
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -38,6 +50,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     SDL2_gfx
   ];
 
+  # Windowing and graphics libraries the configurator and split editor load at runtime
+  postFixup = ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        libx11
+        libxcb
+        libxi
+        libxkbcommon
+        vulkan-loader
+        wayland
+      ]
+    } $out/bin/hail_config $out/bin/hail_editor
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
